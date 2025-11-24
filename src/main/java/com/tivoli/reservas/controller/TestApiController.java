package com.tivoli.reservas.controller;


import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/api")
@RequiredArgsConstructor
public class TestApiController {

    @GetMapping("/test")
    public ResponseEntity<?> test(Authentication authentication) {
        Map<String, Object> response = new HashMap<>();
        response.put("message", "API funcionando correctamente");
        response.put("user", authentication.getName());
        response.put("authorities", authentication.getAuthorities());
        return ResponseEntity.ok(response);
    }

    @GetMapping("/admin/test")
    public ResponseEntity<?> adminTest(Authentication authentication) {
        return ResponseEntity.ok(Map.of(
                "message", "Endpoint solo para ADMIN",
                "user", authentication.getName()
        ));
    }

    @GetMapping("/resident/test")
    public ResponseEntity<?> residentTest(Authentication authentication) {
        return ResponseEntity.ok(Map.of(
                "message", "Endpoint solo para RESIDENT",
                "user", authentication.getName()
        ));
    }
}
