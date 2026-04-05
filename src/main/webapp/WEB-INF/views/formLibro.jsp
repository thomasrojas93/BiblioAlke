<%@ page import="com.mvc.model.Libro" %>

    <% Libro libro=(Libro) request.getAttribute("libro"); boolean esNuevo=(libro==null); %>

        <!DOCTYPE html>
        <html lang="es">

        <head>

            <meta charset="UTF-8">
            <title>
                <%= esNuevo ? "Nuevo Libro" : "Editar Libro" %>
            </title>

            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

        </head>
        <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
            <div class="container">
                <a class="navbar-brand" href="#">Biblioteca UNTEC</a>
                <img src="${pageContext.request.contextPath}/assets/pngwing.com.png" alt="Logo" style="height: 40px;">
                <div class="navbar-nav ms-auto">
                    <a class="nav-link" href="libros">Libros</a>
                    <a class="nav-link" href="usuarios">Usuarios</a>
                    <a class="nav-link" href="prestamos">Prestamos</a>
                    <a class="nav-link" href="logout">Logout</a>
                </div>
            </div>
        </nav>

        <body class="bg-light">

            <div class="container mt-5">

                <div class="row justify-content-center">

                    <div class="col-md-6">

                        <div class="card shadow">

                            <div class="card-header bg-primary text-white">
                                <h4 class="mb-0">
                                    <%= esNuevo ? " Nuevo Libro" : "Editar Libro" %>
                                </h4>
                            </div>

                            <div class="card-body">

                                <form action="libros" method="post">

                                    <input type="hidden" name="id" value="<%= esNuevo ? "" : libro.getId() %>" />

                                    <div class="mb-3">
                                        <label class="form-label">Titulo</label>
                                        <input type="text" name="titulo" class="form-control"
                                            value="<%= esNuevo ? "" : libro.getTitulo() %>" required>
                                    </div>

                                    <div class="mb-3">
                                        <label class="form-label">Autor</label>
                                        <input type="text" name="autor" class="form-control"
                                            value="<%= esNuevo ? "" : libro.getAutor() %>" required>
                                    </div>

                                    <div class="form-check mb-3">

                                        <input class="form-check-input" type="checkbox" name="disponible"
                                            id="disponible" <%=(!esNuevo && libro.isDisponible()) ? "checked" : "" %>>

                                        <label class="form-check-label" for="disponible">
                                            Disponible
                                        </label>

                                    </div>

                                    <div class="d-flex justify-content-between">

                                        <a href="libros" class="btn btn-secondary">
                                            Volver
                                        </a>

                                        <button type="submit" class="btn btn-success">
                                            Guardar
                                        </button>

                                    </div>

                                </form>

                            </div>

                        </div>

                    </div>

                </div>

            </div>

        </body>

        </html>