package com.glowbeauty.model;

public class Category {
    private int id;
    private String name;
    private String description;
    private boolean active;

    // 1. Boş Constructor (IntelliJ'in "found 0" hatasını bu çözer)
    public Category() {
    }

    // 2. Eğer projede daha önceden kalan 2 parametreli constructor varsa o da burada durabilir:
    public Category(int id, String name) {
        this.id = id;
        this.name = name;
    }

    // 3. Getter ve Setter Metotları (IntelliJ'in "Cannot resolve method" hatalarını bunlar çözer)
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public boolean isActive() {
        return active;
    }

    public void setActive(boolean active) {
        this.active = active;
    }
}