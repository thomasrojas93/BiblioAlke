<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

        <!DOCTYPE html>
        <html lang="es">

        <head>

            <meta charset="UTF-8">
            <title>Listado de Prestamos</title>

            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

        </head>
        <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
            <div class="container">
                <a class="navbar-brand" href="#">Biblioteca UNTEC</a>
                <img src="${pageContext.request.contextPath}/assets/pngwing.com.png" alt="Logo" style="height: 40px;">
                <div class="navbar-nav ms-auto">
                    <a class="nav-link" href="libros">Libros</a>
                    <a class="nav-link" href="usuarios">Usuarios</a>
                    <a class="nav-link" href="logout">Logout</a>
                </div>
            </div>
        </nav>

        <body class="bg-light">

            <div class="container mt-5">

                <div class="card shadow">

                    <div class="card-header bg-primary text-white">
                        <h3 class="mb-0"> Listado de Prestamos</h3>
                    </div>

                    <div class="card-body">

                        <a href="libros" class="btn btn-success mb-3">
                            Nuevo Prestamo
                        </a>

                        <table class="table table-striped table-hover align-middle">

                            <thead class="table-dark">

                                <tr>
                                    <th>ID</th>
                                    <th>Usuario</th>
                                    <th>Libro</th>
                                    <th>Fecha Prestamo</th>
                                    <th>Fecha Devolucion</th>
                                </tr>

                            </thead>

                            <tbody>

                                <c:forEach var="p" items="${prestamos}">
                                        <tr>

                                            <td>
                                                <c:out value="${p.id}"/>
                                            </td>

                                            <td>
                                                <span class="badge bg-info">
                                                    Usuario <c:out value="${p.usuarioId}"/>
                                                </span>
                                            </td>

                                            <td>
                                                <span class="badge bg-secondary">
                                                    Libro <c:out value="${p.libroId}"/>
                                                </span>
                                            </td>

                                            <td>
                                                <c:out value="${p.fechaPrestamo}"/>
                                            </td>

                                            <td>

                                                <c:if test="${p.fechaDevolucion == null}">
                                                    <span class="badge bg-warning text-dark">
                                                        Pendiente
                                                    </span>
                                                </c:if>

                                                <c:if test="${p.fechaDevolucion != null}">
                                                    <span class="badge bg-success">
                                                        <c:out value="${p.fechaDevolucion}"/>
                                                    </span>
                                                </c:if>

                                            </td>

                                        </tr>
                                </c:forEach>

                                <c:if test="${empty prestamos}">
                                            <tr>
                                                <td colspan="5" class="text-center">
                                                    No hay préstamos registrados
                                                </td>
                                            </tr>
                                </c:if>

                            </tbody>

                        </table>

                    </div>

                </div>

            </div>

        </body>

        </html>