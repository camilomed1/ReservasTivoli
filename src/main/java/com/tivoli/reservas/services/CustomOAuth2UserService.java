package com.tivoli.reservas.services;

import com.tivoli.reservas.model.Role;
import com.tivoli.reservas.model.User;
import com.tivoli.reservas.services.RoleService;
import com.tivoli.reservas.services.UserService;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.oauth2.client.userinfo.DefaultOAuth2UserService;
import org.springframework.security.oauth2.client.userinfo.OAuth2UserRequest;
import org.springframework.security.oauth2.core.OAuth2AuthenticationException;
import org.springframework.security.oauth2.core.OAuth2Error;
import org.springframework.security.oauth2.core.user.DefaultOAuth2User;
import org.springframework.security.oauth2.core.user.OAuth2User;
import org.springframework.stereotype.Service;

import java.util.Collections;
import java.util.Map;

@Service
@RequiredArgsConstructor
public class CustomOAuth2UserService extends DefaultOAuth2UserService{

    private final UserService userService;

    @Override
    public OAuth2User loadUser(OAuth2UserRequest userRequest) throws OAuth2AuthenticationException {
        // Cargar el usuario OAuth2 de Google
        OAuth2User oauth2User = super.loadUser(userRequest);

        // Obtener email
        String email = oauth2User.getAttribute("email");
        System.out.println("✅ OAuth2 - Intentando login con: " + email);

        // Solo buscar, NO crear
        User user = userService.findByEmail(email)
                .orElseThrow(() -> {
                    System.out.println("❌ OAuth2 - Usuario NO encontrado: " + email);
                    return new OAuth2AuthenticationException(
                            new OAuth2Error("user_not_found"),
                            "El email " + email + " no está registrado en el sistema. " +
                                    "Contacte al administrador para crear su cuenta."
                    );
                });

        // Verificar que el usuario esté activo
        if (!user.getActive()) {
            System.out.println("❌ OAuth2 - Usuario inactivo: " + email);
            throw new OAuth2AuthenticationException(
                    new OAuth2Error("user_disabled"),
                    "Su cuenta está deshabilitada. Contacte al administrador."
            );
        }

        System.out.println("✅ OAuth2 - Usuario encontrado: " + user.getEmail() +
                " | Rol: " + user.getRole().getName() +
                " | Apartamento: " + user.getApartment());

        // Crear autoridad con el rol del usuario
        String authority = "ROLE_" + user.getRole().getName();
        SimpleGrantedAuthority grantedAuthority = new SimpleGrantedAuthority(authority);

        System.out.println("✅ OAuth2 - Autoridad asignada: " + authority);

        // Retornar OAuth2User con los atributos y el ROL correcto
        return new DefaultOAuth2User(
                Collections.singleton(grantedAuthority),
                oauth2User.getAttributes(),
                "email"
        );
    }
}
