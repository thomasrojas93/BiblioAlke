package com.mvc.dao;

import java.sql.*;
import java.util.*;
import com.mvc.model.Libro;

public class LibroDAO {

    private Connection conn = Conexion.getInstancia().getConexion();

    public List<Libro> listar() {
        List<Libro> lista = new ArrayList<>();
        try {
            PreparedStatement ps = conn.prepareStatement("SELECT * FROM libro");
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                lista.add(new Libro(
                        rs.getInt("id"),
                        rs.getString("titulo"),
                        rs.getString("autor"),
                        rs.getBoolean("disponible")
                ));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return lista;
    }

    public Libro obtenerPorId(int id) {
        try {
            PreparedStatement ps = conn.prepareStatement("SELECT * FROM libro WHERE id=?");
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return new Libro(
                        rs.getInt("id"),
                        rs.getString("titulo"),
                        rs.getString("autor"),
                        rs.getBoolean("disponible")
                );
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public void insertar(Libro libro) {
        try {
            PreparedStatement ps = conn.prepareStatement(
                    "INSERT INTO libro(titulo, autor, disponible) VALUES(?,?,?)");
            ps.setString(1, libro.getTitulo());
            ps.setString(2, libro.getAutor());
            ps.setBoolean(3, libro.isDisponible());
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void actualizar(Libro libro) {
        try {
            PreparedStatement ps = conn.prepareStatement(
                    "UPDATE libro SET titulo=?, autor=?, disponible=? WHERE id=?");
            ps.setString(1, libro.getTitulo());
            ps.setString(2, libro.getAutor());
            ps.setBoolean(3, libro.isDisponible());
            ps.setInt(4, libro.getId());
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void eliminar(int id) {
        try {
            PreparedStatement ps = conn.prepareStatement(
                    "DELETE FROM libro WHERE id=?");
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}