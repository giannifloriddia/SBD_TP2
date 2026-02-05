package dao;

import model.User;
import util.DbConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class UserDAO {

    public User authenticate(String username, String password) {
        String sql = "SELECT idUtilizador, username, tipoUser FROM utilizador WHERE username = ? AND password = ?";

        try (Connection conn = DbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, username);
            ps.setString(2, password);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new User(
                            rs.getInt("idUtilizador"),
                            rs.getString("username"),
                            rs.getString("tipoUser")
                    );
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            System.err.println("Erro ao autenticar: " + e.getMessage());
        }
        return null;
    }

    public int getUserIdByUsername(String username) {
        String sql = "SELECT idUtilizador FROM utilizador WHERE username = ?";
        try (Connection conn = DbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("idUtilizador");
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            System.err.println("Erro ao obter ID do utilizador: " + e.getMessage());
        }
        return -1;
    }

    public boolean saveUser(User user, String password) {
        String sql = "INSERT INTO utilizador (username, password, tipoUser) VALUES (?, ?, ?)";
        try (Connection conn = DbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, user.getUsername());
            ps.setString(2, password);
            ps.setString(3, user.getTipoUser());
            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            System.err.println("Erro ao salvar utilizador: " + e.getMessage());
            return false;
        }
    }

}
