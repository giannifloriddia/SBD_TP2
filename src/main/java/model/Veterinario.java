package model;

public class Veterinario {
    private int nlicenca;
    private String nome;

    public Veterinario() {
    }

    public Veterinario(int nlicenca, String nome) {
        this.nlicenca = nlicenca;
        this.nome = nome;
    }

    public int getNlicenca() {
        return nlicenca;
    }

    public void setNlicenca(int nlicenca) {
        this.nlicenca = nlicenca;
    }

    public String getNome() {
        return nome;
    }

    public void setNome(String nome) {
        this.nome = nome;
    }
}
