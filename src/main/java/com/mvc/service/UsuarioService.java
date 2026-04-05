package com.mvc.service;

import java.util.List;

import com.mvc.dao.UsuarioDAO;
import com.mvc.model.Usuario;

public class UsuarioService {

    private UsuarioDAO dao = new UsuarioDAO();

    // LOGIN
    public Usuario autenticar(String email, String password) {
        List<Usuario> usuarios = dao.listar();

        for (Usuario u : usuarios) {
            if (u.getEmail().equals(email) &&
                u.getPassword().equals(password)) {
                return u;
            }
        }
        return null;
    }

    // LISTAR
    public List<Usuario> listar() {
        return dao.listar();
    }

    // OBTENER POR ID
    public Usuario obtenerPorId(int id) {
        return dao.obtenerPorId(id);
    }

    // CREAR
    public void crear(Usuario usuario) {
        dao.insertar(usuario);
    }

    // ACTUALIZAR
    public void actualizar(Usuario usuario) {
        dao.actualizar(usuario);
    }

    // ELIMINAR
    public void eliminar(int id) {
        dao.eliminar(id);
    }
}