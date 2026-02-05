package dao;

import model.Horario;
import util.DbConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.List;

public class HorarioDAO {

    public boolean createHorario(Horario h) {
        if (isFimDeSemana(h.getDataVigor())) {
            return false;
        }

        String sql = "INSERT INTO horario (dataVigor, horaInicial, horaFinal, localidadeClinica) VALUES (?, ?, ?, ?)";

        try (Connection conn = DbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setDate(1, h.getDataVigor());
            ps.setTime(2, h.getHoraInicio());
            ps.setTime(3, h.getHoraFim());
            ps.setString(4, h.getLocalidadeClinica());

            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    private boolean isFimDeSemana(Date data) {
        Calendar cal = Calendar.getInstance();
        cal.setTime(data);
        int dia = cal.get(Calendar.DAY_OF_WEEK);
        // Calendar.SUNDAY = 1, Calendar.SATURDAY = 7
        return (dia == Calendar.SATURDAY || dia == Calendar.SUNDAY);
    }

    public List<String> getAllClinicas() {
        List<String> clinicas = new ArrayList<>();
        String sql = "SELECT localidade FROM clinica ORDER BY localidade";
        try (Connection conn = DbConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                clinicas.add(rs.getString("localidade"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return clinicas;
    }

    public Horario getHorarioByClinicaEData(String localidade, Date data) {
        String sql = "SELECT * FROM horario WHERE localidadeClinica = ? AND dataVigor = ?";
        try (Connection conn = DbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, localidade);
            ps.setDate(2, data);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new Horario(
                            rs.getString("localidadeClinica"),
                            rs.getDate("dataVigor"),
                            rs.getTime("horaInicial"),
                            rs.getTime("horaFinal")
                    );
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Horario> getAllHorarios() {
        List<Horario> horarios = new ArrayList<>();
        try (Connection conn = DbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement("SELECT * FROM horario ORDER BY dataVigor, localidadeClinica ");
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Horario h = new Horario(
                        rs.getString("localidadeClinica"),
                        rs.getDate("dataVigor"),
                        rs.getTime("horaInicial"),
                        rs.getTime("horaFinal")
                );
                horarios.add(h);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return horarios;
    }
}