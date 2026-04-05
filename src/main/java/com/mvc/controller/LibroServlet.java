package com.mvc.controller;

import java.io.IOException;
import java.util.List;

import com.mvc.dao.LibroDAO;
import com.mvc.model.Libro;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/libros")
public class LibroServlet extends HttpServlet {

    private LibroDAO dao = new LibroDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        if (accion == null) {
            List<Libro> lista = dao.listar();
            request.setAttribute("libros", lista);
            request.getRequestDispatcher("/WEB-INF/views/libros.jsp")
                   .forward(request, response);
            return;
        }

        switch (accion) {
            case "nuevo":
                request.getRequestDispatcher("/WEB-INF/views/formLibro.jsp")
                       .forward(request, response);
                break;

            case "editar":
                int id = Integer.parseInt(request.getParameter("id"));
                Libro libro = dao.obtenerPorId(id);
                request.setAttribute("libro", libro);
                request.getRequestDispatcher("/WEB-INF/views/formLibro.jsp")
                       .forward(request, response);
                break;

            case "eliminar":
                int idEliminar = Integer.parseInt(request.getParameter("id"));
                dao.eliminar(idEliminar);
                response.sendRedirect("libros");
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String idStr = request.getParameter("id");
        String titulo = request.getParameter("titulo");
        String autor = request.getParameter("autor");
        boolean disponible = request.getParameter("disponible") != null;

        if (idStr == null || idStr.isEmpty()) {
            dao.insertar(new Libro(0, titulo, autor, disponible));
        } else {
            int id = Integer.parseInt(idStr);
            dao.actualizar(new Libro(id, titulo, autor, disponible));
        }

        response.sendRedirect("libros");
    }
}