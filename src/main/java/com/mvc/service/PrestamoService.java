package com.mvc.service;

import java.util.List;
import com.mvc.dao.PrestamoDAO;
import com.mvc.model.Prestamo;

public class PrestamoService {

    private PrestamoDAO dao = new PrestamoDAO();

    public List<Prestamo> listar() {
        return dao.listar();
    }

    public void prestarLibro(int usuarioId, int libroId) {
        dao.registrarPrestamo(usuarioId, libroId);
    }

    public void devolverLibro(int libroId) {
        dao.devolverLibro(libroId);
    }
}