package dao;

import model.Veterinario;
import util.DbConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class VeterinarioDAO {

    public Veterinario getVeterinarioByLicenca(int nlicenca) {
        String sql = "SELECT * FROM veterinario WHERE nlicenca = ?";
        try (Connection conn = DbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, nlicenca);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new Veterinario(rs.getInt("nlicenca"), rs.getString("nome"));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public int getVeterinarioLicencaByUserID(int id) {
        String sql = "SELECT nlicenca FROM veterinario WHERE idUtilizador = ?";
        int nlicenca = -1;
        try (Connection conn = DbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    nlicenca = rs.getInt("nlicenca");
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return nlicenca;
    }

    public List<Veterinario> getAllVeterinarios() {
        List<Veterinario> vets = new ArrayList<>();
        String sql = "SELECT nlicenca, nome FROM veterinario ORDER BY nome";
        try (Connection conn = DbConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                vets.add(new Veterinario(rs.getInt("nlicenca"), rs.getString("nome")));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return vets;
    }

    public boolean insertVeterinario(Veterinario vet) {
        String sql = "INSERT INTO veterinario (nlicenca, nome) VALUES (?, ?)";
        try (Connection conn = DbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, vet.getNlicenca());
            ps.setString(2, vet.getNome());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean updateVeterinario(Veterinario vet) {
        String sql = "UPDATE veterinario SET nome = ? WHERE nlicenca = ?";
        try (Connection conn = DbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, vet.getNome());
            ps.setInt(2, vet.getNlicenca());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}
