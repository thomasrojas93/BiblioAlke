package com.mvc.controller;

import java.io.IOException;
import java.util.List;

import com.mvc.model.Usuario;
import com.mvc.service.UsuarioService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/usuarios")
public class UsuarioServlet extends HttpServlet {

    private UsuarioService service = new UsuarioService();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        if (accion == null) {
            List<Usuario> lista = service.listar();
            request.setAttribute("usuarios", lista);
            request.getRequestDispatcher("/WEB-INF/views/usuarios.jsp")
                   .forward(request, response);
            return;
        }

        switch (accion) {

            case "nuevo":
                request.getRequestDispatcher("/WEB-INF/views/formUsuario.jsp")
                       .forward(request, response);
                break;

            case "editar":
                int id = Integer.parseInt(request.getParameter("id"));
                Usuario u = service.obtenerPorId(id);
                request.setAttribute("usuario", u);
                request.getRequestDispatcher("/WEB-INF/views/formUsuario.jsp")
                       .forward(request, response);
                break;

            case "eliminar":
                int idEliminar = Integer.parseInt(request.getParameter("id"));
                service.eliminar(idEliminar);
                response.sendRedirect("usuarios");
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String idStr = request.getParameter("id");
        String nombre = request.getParameter("nombre");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (idStr == null || idStr.isEmpty()) {
            service.crear(new Usuario(0, nombre, email, password));
        } else {
            int id = Integer.parseInt(idStr);
            service.actualizar(new Usuario(id, nombre, email, password));
        }

        response.sendRedirect("usuarios");
    }
}