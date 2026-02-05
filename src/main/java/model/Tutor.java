package model;

public class Tutor {
    private String nif;
    private String nomeCompleto;
    private String prefLinguCult;
    private String distrito;
    private String freguesia;
    private String concelho;
    private String moradaCompleta;
    private boolean empresa;
    private Double capitalSocial;

    public Tutor() {
    }

    public Tutor(String nif, String nomeCompleto, String prefLinguCult,
                 String distrito, String freguesia, String concelho, String moradaCompleta) {
        this.nif = nif;
        this.nomeCompleto = nomeCompleto;
        this.prefLinguCult = prefLinguCult;
        this.distrito = distrito;
        this.freguesia = freguesia;
        this.concelho = concelho;
        this.moradaCompleta = moradaCompleta;
    }

    public String getNif() {
        return nif;
    }

    public void setNif(String nif) {
        this.nif = nif;
    }

    public String getNomeCompleto() {
        return nomeCompleto;
    }

    public void setNomeCompleto(String nomeCompleto) {
        this.nomeCompleto = nomeCompleto;
    }

    public String getPrefLinguCult() {
        return prefLinguCult;
    }

    public void setPrefLinguCult(String prefLinguCult) {
        this.prefLinguCult = prefLinguCult;
    }

    public String getDistrito() {
        return distrito;
    }

    public void setDistrito(String distrito) {
        this.distrito = distrito;
    }

    public String getFreguesia() {
        return freguesia;
    }

    public void setFreguesia(String freguesia) {
        this.freguesia = freguesia;
    }

    public String getConcelho() {
        return concelho;
    }

    public void setConcelho(String concelho) {
        this.concelho = concelho;
    }

    public String getMoradaCompleta() {
        return moradaCompleta;
    }

    public void setMoradaCompleta(String moradaCompleta) {
        this.moradaCompleta = moradaCompleta;
    }

    public boolean isEmpresa() {
        return empresa;
    }

    public void setEmpresa(boolean empresa) {
        this.empresa = empresa;
    }

    public Double getCapitalSocial() {
        return capitalSocial;
    }

    public void setCapitalSocial(Double capitalSocial) {
        this.capitalSocial = capitalSocial;
    }
}
