package com.mvc.dao;

import java.sql.*;
import java.util.*;
import com.mvc.model.Usuario;

public class UsuarioDAO {

    private Connection conn = Conexion.getInstancia().getConexion();

    public List<Usuario> listar() {
        List<Usuario> lista = new ArrayList<>();
        try {
            PreparedStatement ps = conn.prepareStatement("SELECT * FROM usuario");
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                lista.add(new Usuario(
                        rs.getInt("id"),
                        rs.getString("nombre"),
                        rs.getString("email"),
                        rs.getString("password")
                ));
            }
        } catch (Exception e) { e.printStackTrace(); }

        return lista;
    }

    public Usuario obtenerPorId(int id) {
        try {
            PreparedStatement ps = conn.prepareStatement("SELECT * FROM usuario WHERE id=?");
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return new Usuario(
                        rs.getInt("id"),
                        rs.getString("nombre"),
                        rs.getString("email"),
                        rs.getString("password")
                );
            }
        } catch (Exception e) { e.printStackTrace(); }

        return null;
    }

    public void insertar(Usuario u) {
        try {
            PreparedStatement ps = conn.prepareStatement(
                    "INSERT INTO usuario(nombre,email,password) VALUES(?,?,?)");
            ps.setString(1, u.getNombre());
            ps.setString(2, u.getEmail());
            ps.setString(3, u.getPassword());
            ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }

    public void actualizar(Usuario u) {
        try {
            PreparedStatement ps = conn.prepareStatement(
                    "UPDATE usuario SET nombre=?, email=?, password=? WHERE id=?");
            ps.setString(1, u.getNombre());
            ps.setString(2, u.getEmail());
            ps.setString(3, u.getPassword());
            ps.setInt(4, u.getId());
            ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }

    public void eliminar(int id) {
        try {
            PreparedStatement ps = conn.prepareStatement("DELETE FROM usuario WHERE id=?");
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }
}