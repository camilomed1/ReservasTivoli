package com.tivoli.reservas.model;

public enum SpaceType {

    CANCHA("Cancha deportiva"),
    PISCINA("Piscina"),
    SALON_SOCIAL("Salón social"),
    BBQ("Zona BBQ"),
    GIMNASIO("Gimnasio"),
    PARQUE_INFANTIL("Parque infantil"),
    COWORKING("Zona coworking"),
    OTRO("Otro");

    private final String displayName;

    SpaceType(String displayName) {
        this.displayName = displayName;
    }

    public String getDisplayName() {
        return displayName;
    }
}
