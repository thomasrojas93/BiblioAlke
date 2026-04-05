package com.mvc.controller;

import java.io.IOException;

import com.mvc.model.Usuario;
import com.mvc.service.UsuarioService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

/**
 * Servlet para manejar el login de usuarios.
 * Recibe credenciales del formulario y autentica al usuario.
 */
@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private UsuarioService service = new UsuarioService();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        Usuario usuario = service.autenticar(email, password);

        if (usuario != null) {
            HttpSession session = request.getSession();
            session.setAttribute("usuario", usuario);
            response.sendRedirect(request.getContextPath() + "/libros");
        } else {
            request.setAttribute("error", "Credenciales incorrectas");
            request.getRequestDispatcher("index.jsp")
                   .forward(request, response);
        }
    }
}