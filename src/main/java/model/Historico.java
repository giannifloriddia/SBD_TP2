package model;

public class Historico {

    private int idAnimal;
    private String dataHora;
    private String descricao;
    private String estado;
    private Double custo;
    private String avaliacao;
    private String localidadeClinica;

    public Historico() {
    }

    public Historico(int idAnimal, String localidadeClinica, String dataHora, String descricao, String estado, Double custo, String avaliacao) {
        this.idAnimal = idAnimal;
        this.localidadeClinica = localidadeClinica;
        this.dataHora = dataHora;
        this.descricao = descricao;
        this.estado = estado;
        this.custo = custo;
        this.avaliacao = avaliacao;
    }

    public int getIdAnimal() {
        return idAnimal;
    }

    public void setIdAnimal(int idAnimal) {
        this.idAnimal = idAnimal;
    }

    public String getDescricao() {
        return descricao;
    }

    public void setDescricao(String descricao) {
        this.descricao = descricao;
    }

    public String getDataHora() {
        return dataHora;
    }

    public void setDataHora(String dataHora) {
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

    public Double getCusto() {
        return custo;
    }

    public void setCusto(Double custo) {
        this.custo = custo;
    }

    public String getAvaliacao() {
        return avaliacao;
    }

    public void setAvaliacao(String avaliacao) {
        this.avaliacao = avaliacao;
    }
}
