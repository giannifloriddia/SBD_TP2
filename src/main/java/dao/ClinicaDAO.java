package dao;

import util.DbConnection;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class ClinicaDAO {
    public List<String> getAllLocalidades() {
        List<String> localidades = new ArrayList<>();
        String sql = "SELECT localidade FROM clinica ORDER BY localidade";
        try (Connection conn = DbConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                localidades.add(rs.getString("localidade"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return localidades;
    }
}
