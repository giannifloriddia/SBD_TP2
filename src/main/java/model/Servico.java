package model;

import java.sql.Timestamp;

public class Servico {
    private Timestamp dataHora;
    private String localidadeClinica;
    private String estado; // Agendado, Re-agendado, Cancelado, Realizado
    private String descricao;
    private float custo;
    private int veterinarioEscalado;
    private java.sql.Date diaServico;
    private String avaliacao; // adorei, gostei, não vou voltar
    private int idAnimal;

    public Servico() {
    }

    public Servico(Timestamp dataHora, String localidadeClinica, String estado,
                   String descricao, float custo, int veterinarioEscalado,
                   java.sql.Date diaServico, String avaliacao, int idAnimal) {
        this.dataHora = dataHora;
        this.localidadeClinica = localidadeClinica;
        this.estado = estado;
        this.descricao = descricao;
        this.custo = custo;
        this.veterinarioEscalado = veterinarioEscalado;
        this.diaServico = diaServico;
        this.avaliacao = avaliacao;
        this.idAnimal = idAnimal;
    }

    // Getters e Setters
    public Timestamp getDataHora() {
        return dataHora;
    }

    public void setDataHora(Timestamp dataHora) {
        this.dataHora = dataHora;
    }

    public String getLocalidadeClinica() {
        return localidadeClinica;
    }

    public void setLocalidadeClinica(String localidadeClinica) {
        this.localidadeClinica = localidadeClinica;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    public String getDescricao() {
        return descricao;
    }

    public void setDescricao(String descricao) {
        this.descricao = descricao;
    }

    public float getCusto() {
        return custo;
    }

    public void setCusto(float custo) {
        this.custo = custo;
    }

    public int getVeterinarioEscalado() {
        return veterinarioEscalado;
    }

    public void setVeterinarioEscalado(int veterinarioEscalado) {
        this.veterinarioEscalado = veterinarioEscalado;
    }

    public java.sql.Date getDiaServico() {
        return diaServico;
    }

    public void setDiaServico(java.sql.Date diaServico) {
        this.diaServico = diaServico;
    }

    public String getAvaliacao() {
        return avaliacao;
    }

    public void setAvaliacao(String avaliacao) {
        this.avaliacao = avaliacao;
    }

    public int getIdAnimal() {
        return idAnimal;
    }

    public void setIdAnimal(int idAnimal) {
        this.idAnimal = idAnimal;
    }
}
