package model;

public class User {
    private final int id;
    private final String username;
    private final String tipoUser; // 'Veterinario', 'Rececionista', 'Cliente', 'Gerente'

    public User(int id, String username, String tipoUser) {
        this.id = id;
        this.username = username;
        this.tipoUser = tipoUser;
    }

    public int getId() {
        return id;
    }

    public String getUsername() {
        return username;
    }

    public String getTipoUser() {
        return tipoUser;
    }
}