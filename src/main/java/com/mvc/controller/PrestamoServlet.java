package com.mvc.controller;

import java.io.IOException;
import java.util.List;

import com.mvc.model.Prestamo;
import com.mvc.service.PrestamoService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/prestamos")
public class PrestamoServlet extends HttpServlet {

    private PrestamoService service = new PrestamoService();


    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        List<Prestamo> lista = service.listar();

        request.setAttribute("prestamos", lista);

        request.getRequestDispatcher("/WEB-INF/views/prestamos.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        if ("prestar".equals(accion)) {

            int usuarioId =
                Integer.parseInt(request.getParameter("usuarioId"));

            int libroId =
                Integer.parseInt(request.getParameter("libroId"));

            service.prestarLibro(usuarioId, libroId);
        }

        if ("devolver".equals(accion)) {

            int libroId =
                Integer.parseInt(request.getParameter("libroId"));

            service.devolverLibro(libroId);
        }

        response.sendRedirect("prestamos");
    }
}