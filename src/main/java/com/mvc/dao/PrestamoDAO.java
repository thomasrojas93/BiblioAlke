package com.mvc.dao;

import java.sql.*;
import java.util.*;
import com.mvc.model.Prestamo;

public class PrestamoDAO {

    private Connection conn = Conexion.getInstancia().getConexion();

    public List<Prestamo> listar() {
        List<Prestamo> lista = new ArrayList<>();
        try {
            PreparedStatement ps = conn.prepareStatement(
                "SELECT * FROM prestamo ORDER BY fecha_prestamo DESC"
            );
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                lista.add(new Prestamo(
                    rs.getInt("id"),
                    rs.getInt("usuario_id"),
                    rs.getInt("libro_id"),
                    rs.getDate("fecha_prestamo"),
                    rs.getDate("fecha_devolucion")
                ));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return lista;
    }

    public void registrarPrestamo(int usuarioId, int libroId) {

        try {
            conn.setAutoCommit(false);

            // Insertar préstamo
            PreparedStatement ps = conn.prepareStatement(
                "INSERT INTO prestamo(usuario_id, libro_id, fecha_prestamo) VALUES(?,?,CURDATE())"
            );
            ps.setInt(1, usuarioId);
            ps.setInt(2, libroId);
            ps.executeUpdate();

            // Marcar libro como no disponible
            PreparedStatement ps2 = conn.prepareStatement(
                "UPDATE libro SET disponible=false WHERE id=?"
            );
            ps2.setInt(1, libroId);
            ps2.executeUpdate();

            conn.commit();

        } catch (Exception e) {
            e.printStackTrace();
            try { conn.rollback(); } catch (Exception ex) {}
        }
    }

    public void devolverLibro(int libroId) {

        try {
            conn.setAutoCommit(false);

            // Marcar devolución
            PreparedStatement ps = conn.prepareStatement(
                "UPDATE prestamo SET fecha_devolucion=CURDATE() WHERE libro_id=? AND fecha_devolucion IS NULL"
            );
            ps.setInt(1, libroId);
            ps.executeUpdate();

            // Libro disponible nuevamente
            PreparedStatement ps2 = conn.prepareStatement(
                "UPDATE libro SET disponible=true WHERE id=?"
            );
            ps2.setInt(1, libroId);
            ps2.executeUpdate();

            conn.commit();

        } catch (Exception e) {
            e.printStackTrace();
            try { conn.rollback(); } catch (Exception ex) {}
        }
    }
}