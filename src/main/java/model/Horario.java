package model;

import java.sql.Date;
import java.sql.Time;
import java.time.DayOfWeek;
import java.time.format.TextStyle;
import java.util.Locale;

public class Horario {
    private String localidadeClinica;
    private Date dataVigor;
    private Time horaInicio;
    private Time horaFim;

    public Horario() {
    }

    public Horario(String localidadeClinica, Date dataVigor, Time horaInicio, Time horaFim) {
        this.localidadeClinica = localidadeClinica;
        this.dataVigor = dataVigor;
        this.horaInicio = horaInicio;
        this.horaFim = horaFim;
    }

    // Getters e Setters
    public String getLocalidadeClinica() {
        return localidadeClinica;
    }

    public void setLocalidadeClinica(String localidadeClinica) {
        this.localidadeClinica = localidadeClinica;
    }

    public Date getDataVigor() {
        return dataVigor;
    }

    public void setDataVigor(Date dataVigor) {
        this.dataVigor = dataVigor;
    }

    public Time getHoraInicio() {
        return horaInicio;
    }

    public void setHoraInicio(Time horaInicio) {
        this.horaInicio = horaInicio;
    }

    public Time getHoraFim() {
        return horaFim;
    }

    public void setHoraFim(Time horaFim) {
        this.horaFim = horaFim;
    }

    public String getNomeDiaSemana() {
        Date data = getDataVigor();
        if (data == null) {
            return "";
        }
        DayOfWeek dia = data.toLocalDate().getDayOfWeek();
        return dia.getDisplayName(TextStyle.FULL, new Locale("pt", "PT"));
    }

    public int getDiaSemana() {
        Date data = getDataVigor();
        if (data == null) {
            return -1;
        }
        return data.toLocalDate().getDayOfWeek().getValue();
    }
}