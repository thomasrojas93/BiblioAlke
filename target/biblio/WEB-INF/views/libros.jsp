<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

        <!DOCTYPE html>
          <html lang="es">

        <head>

            <meta charset="UTF-8">
            <title>Listado de Libros</title>

            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

        </head>

        <body class="bg-light">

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

            <div class="container mt-5">

                <div class="card shadow">

                    <div class="card-header bg-dark text-white">
                        <h3 class="mb-0">Listado de Libros</h3>
                    </div>

                    <div class="card-body">

                        <a href="libros?accion=nuevo" class="btn btn-success mb-3">
                            Nuevo Libro
                        </a>

                        <table class="table table-striped table-hover align-middle">

                            <thead class="table-dark">

                                <tr>
                                    <th>ID</th>
                                    <th>Titulo</th>
                                    <th>Autor</th>
                                    <th>Disponible</th>
                                    <th>Acciones</th>
                                    <th>Prestamo</th>
                                </tr>

                            </thead>

                            <tbody>

                                <c:forEach var="l" items="${libros}">
                                        <tr>

                                            <td>
                                                <c:out value="${l.id}"/>
                                            </td>

                                            <td>
                                                <c:out value="${l.titulo}"/>
                                            </td>

                                            <td>
                                                <c:out value="${l.autor}"/>
                                            </td>

                                            <td>

                                                <c:if test="${l.disponible}">
                                                    <span class="badge bg-success">Disponible</span>
                                                </c:if>
                                                <c:if test="${!l.disponible}">
                                                    <span class="badge bg-danger">Prestado</span>
                                                </c:if>

                                            </td>

                                            <td>

                                                <a href="libros?accion=editar&id=<c:out value="${l.id}"/>"
                                                    class="btn btn-warning btn-sm">
                                                    Editar
                                                </a>

                                                <a href="libros?accion=eliminar&id=<c:out value="${l.id}"/>"
                                                    class="btn btn-danger btn-sm"
                                                    onclick="return confirm('¿Eliminar libro?')">
                                                    Eliminar
                                                </a>

                                            </td>

                                            <td>
                                                <c:if test="${l.disponible}">
                                                    <form action="prestamos" method="post" style="display:inline;">
                                                        <input type="hidden" name="accion" value="prestar">
                                                        <input type="hidden" name="libroId" value="<c:out value="${l.id}"/>">
                                                        <input type="hidden" name="usuarioId" value="<c:out value="${sessionScope.usuario.id}"/>">
                                                        <button type="submit" class="btn btn-primary btn-sm">Prestar</button>
                                                    </form>
                                                </c:if>
                                                <c:if test="${!l.disponible}">
                                                    <form action="prestamos" method="post" style="display:inline;">
                                                        <input type="hidden" name="accion" value="devolver">
                                                        <input type="hidden" name="libroId" value="<c:out value="${l.id}"/>">
                                                        <button type="submit" class="btn btn-secondary btn-sm">Devolver</button>
                                                    </form>
                                                </c:if>
                                            </td>

                                        </tr>
                                </c:forEach>

                                <c:if test="${empty libros}">
                                            <tr>
                                                <td colspan="6" class="text-center">
                                                    No hay libros registrados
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