package dao;

import model.Animal;
import util.DbConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class AnimalDAO {

    public Animal getAnimalById(int idAnimal) {
        String sql = "SELECT * FROM ficha WHERE idAnimal = ?";
        try (Connection conn = DbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, idAnimal);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToAnimal(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Animal> getAnimalsByTutor(int nifCliente) {
        List<Animal> animais = new ArrayList<>();
        String sql = "SELECT * FROM ficha WHERE nifCliente = ?";
        try (Connection conn = DbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, nifCliente);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    animais.add(mapResultSetToAnimal(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return animais;
    }

    public List<Animal> getAnimalsByTutorName(String nomeTutor) {
        List<Animal> animais = new ArrayList<>();
        String sql = "SELECT f.*, c.nomeCompleto as nomeTutor FROM ficha f " +
                "JOIN cliente c ON f.nifCliente = c.nif " +
                "WHERE c.nomeCompleto LIKE ?";
        try (Connection conn = DbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, "%" + nomeTutor + "%");
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Animal animal = mapResultSetToAnimal(rs);
                    animal.setNomeTutor(rs.getString("nomeTutor"));
                    animais.add(animal);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return animais;
    }

    public boolean insertAnimal(Animal animal) {
        String sql = "INSERT INTO ficha (nTransponder, nome, estadoReprodutivo, dataNascimento, " +
                "sexo, fotografia, peso, raca, especie, nifCliente) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, animal.getnTransponder());
            ps.setString(2, animal.getNome());
            ps.setString(3, animal.getEstadoReprodutivo());
            ps.setDate(4, animal.getDataNascimento());
            ps.setString(5, animal.getSexo());
            ps.setString(6, animal.getFotografia());
            ps.setFloat(7, animal.getPeso());
            ps.setString(8, animal.getRaca());
            ps.setString(9, animal.getEspecie());
            ps.setString(10, animal.getNifCliente());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean updateAnimal(Animal animal) {
        String sql = "UPDATE ficha SET nTransponder = ?, nome = ?, estadoReprodutivo = ?, " +
                "dataNascimento = ?, sexo = ?, fotografia = ?, peso = ?, raca = ?, " +
                "especie = ?, nifCliente = ? WHERE idAnimal = ?";
        try (Connection conn = DbConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, animal.getnTransponder());
            ps.setString(2, animal.getNome());
            ps.setString(3, animal.getEstadoReprodutivo());
            ps.setDate(4, animal.getDataNascimento());
            ps.setString(5, animal.getSexo());
            ps.setString(6, animal.getFotografia());
            ps.setFloat(7, animal.getPeso());
            ps.setString(8, animal.getRaca());
            ps.setString(9, animal.getEspecie());
            ps.setString(10, animal.getNifCliente());
            ps.setInt(11, animal.getIdAnimal());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    private Animal mapResultSetToAnimal(ResultSet rs) throws SQLException {
        Animal animal = new Animal();
        animal.setIdAnimal(rs.getInt("idAnimal"));
        animal.setnTransponder(rs.getString("nTransponder"));
        animal.setNome(rs.getString("nome"));
        animal.setEstadoReprodutivo(rs.getString("estadoReprodutivo"));
        animal.setDataNascimento(rs.getDate("dataNascimento"));
        animal.setSexo(rs.getString("sexo"));
        animal.setFotografia(rs.getString("fotografia"));
        animal.setPeso(rs.getFloat("peso"));
        animal.setRaca(rs.getString("raca"));
        animal.setEspecie(rs.getString("especie"));
        animal.setNifCliente(rs.getString("nifCliente"));
        return animal;
    }

    public List<String[]> getAllRacas() {
        List<String[]> racas = new ArrayList<>();
        String sql = "SELECT nomeRaca, nomeCientificoEspecie FROM raca ORDER BY nomeRaca";
        try (Connection conn = DbConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                racas.add(new String[]{rs.getString("nomeRaca"), rs.getString("nomeCientificoEspecie")});
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return racas;
    }

    public List<Animal> getAllAnimaisComTutor() {
        List<Animal> animais = new ArrayList<>();
        // Join com a tabela cliente para mostrar o nome do dono no dropdown
        String sql = "SELECT f.idAnimal, f.nome, f.especie, f.raca, c.nomeCompleto " +
                "FROM ficha f JOIN cliente c ON f.nifCliente = c.nif " +
                "ORDER BY f.nome";
        try (Connection conn = DbConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Animal a = new Animal();
                a.setIdAnimal(rs.getInt("idAnimal"));
                a.setNome(rs.getString("nome") + " (Tutor: " + rs.getString("nomeCompleto") + ")");
                a.setEspecie(rs.getString("especie"));
                a.setRaca(rs.getString("raca"));
                animais.add(a);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return animais;
    }

    public List<Animal> getAllAnimais() {
        List<Animal> animais = new ArrayList<>();
        String sql = "SELECT * FROM ficha ORDER BY nome";
        try (Connection conn = DbConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                animais.add(mapResultSetToAnimal(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return animais;
    }
}
