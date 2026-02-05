package model;

public class AnimalNode {
    private final int idAnimal;
    private String nome;
    private AnimalNode pai;
    private AnimalNode mae;

    public AnimalNode(int idAnimal, String nome) {
        this.idAnimal = idAnimal;
        this.nome = nome;
    }

    public int getIdAnimal() {
        return idAnimal;
    }

    public String getNome() {
        return nome != null ? nome : "Desconhecido";
    }

    public void setNome(String nome) {
        this.nome = nome;
    }

    public AnimalNode getPai() {
        return pai;
    }

    public void setPai(AnimalNode pai) {
        this.pai = pai;
    }

    public AnimalNode getMae() {
        return mae;
    }

    public void setMae(AnimalNode mae) {
        this.mae = mae;
    }

    public boolean temPais() {
        return pai != null || mae != null;
    }

    // Método auxiliar para gerar HTML recursivamente
    public String toHtmlTree() {
        StringBuilder html = new StringBuilder();
        html.append("<div class='animal-node'>");
        html.append("<div class='animal-info'>").append(getNome()).append("</div>");

        if (temPais()) {
            html.append("<div class='pais'>");
            if (pai != null) {
                html.append("<div class='pai-branch'>")
                        .append("<span class='label'>Pai</span>")
                        .append(pai.toHtmlTree())
                        .append("</div>");
            }
            if (mae != null) {
                html.append("<div class='mae-branch'>")
                        .append("<span class='label'>Mãe</span>")
                        .append(mae.toHtmlTree())
                        .append("</div>");
            }
            html.append("</div>");
        }
        html.append("</div>");
        return html.toString();
    }
}
