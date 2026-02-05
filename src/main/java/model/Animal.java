package model;

import java.sql.Date;

public class Animal {
    private int idAnimal;
    private String nTransponder;
    private String nome;
    private String estadoReprodutivo;
    private Date dataNascimento;
    private String sexo;
    private String fotografia;
    private float peso;
    private String raca;
    private String especie;
    private String nifCliente;
    private String nomeTutor; // Para autocomplete

    public Animal() {
    }

    public Animal(int idAnimal, String nTransponder, String nome, String estadoReprodutivo,
                  Date dataNascimento, String sexo, String fotografia, float peso,
                  String raca, String especie, String nifCliente) {
        this.idAnimal = idAnimal;
        this.nTransponder = nTransponder;
        this.nome = nome;
        this.estadoReprodutivo = estadoReprodutivo;
        this.dataNascimento = dataNascimento;
        this.sexo = sexo;
        this.fotografia = fotografia;
        this.peso = peso;
        this.raca = raca;
        this.especie = especie;
        this.nifCliente = nifCliente;
    }

    // Getters e Setters
    public int getIdAnimal() {
        return idAnimal;
    }

    public void setIdAnimal(int idAnimal) {
        this.idAnimal = idAnimal;
    }

    public String getnTransponder() {
        return nTransponder;
    }

    public void setnTransponder(String nTransponder) {
        this.nTransponder = nTransponder;
    }

    public String getNome() {
        return nome;
    }

    public void setNome(String nome) {
        this.nome = nome;
    }

    public String getEstadoReprodutivo() {
        return estadoReprodutivo;
    }

    public void setEstadoReprodutivo(String estadoReprodutivo) {
        this.estadoReprodutivo = estadoReprodutivo;
    }

    public Date getDataNascimento() {
        return dataNascimento;
    }

    public void setDataNascimento(Date dataNascimento) {
        this.dataNascimento = dataNascimento;
    }

    public String getSexo() {
        return sexo;
    }

    public void setSexo(String sexo) {
        this.sexo = sexo;
    }

    public String getFotografia() {
        return fotografia;
    }

    public void setFotografia(String fotografia) {
        this.fotografia = fotografia;
    }

    public float getPeso() {
        return peso;
    }

    public void setPeso(float peso) {
        this.peso = peso;
    }

    public String getRaca() {
        return raca;
    }

    public void setRaca(String raca) {
        this.raca = raca;
    }

    public String getEspecie() {
        return especie;
    }

    public void setEspecie(String especie) {
        this.especie = especie;
    }

    public String getNifCliente() {
        return nifCliente;
    }

    public void setNifCliente(String nifCliente) {
        this.nifCliente = nifCliente;
    }

    public String getNomeTutor() {
        return nomeTutor;
    }

    public void setNomeTutor(String nomeTutor) {
        this.nomeTutor = nomeTutor;
    }
}
