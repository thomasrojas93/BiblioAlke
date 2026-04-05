package com.mvc.dao;

import java.sql.Connection;
import java.sql.DriverManager;

/**
 * Clase para gestionar la conexión a la base de datos MySQL usando patrón Singleton.
 * Asegura una única instancia de conexión para toda la aplicación.
 */
public class Conexion {

    private static Conexion instancia;
    private Connection conexion;

    // Configuración de la base de datos
    private String url = "jdbc:mysql://localhost:3306/biblioteca?useSSL=false&serverTimezone=UTC";
    private String user = "root";
    private String password = "Gundam06.";

    private Conexion() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conexion = DriverManager.getConnection(url, user, password);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /**
     * Obtiene la instancia única de la conexión.
     * @return Instancia de Conexion
     */
    public static Conexion getInstancia() {
        if (instancia == null) {
            instancia = new Conexion();
        }
        return instancia;
    }

    /**
     * Obtiene la conexión a la base de datos.
     * @return Connection
     */
    public Connection getConexion() {
        return conexion;
    }
}