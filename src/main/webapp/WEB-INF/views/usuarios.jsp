<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

        <!DOCTYPE html>
        <html lang="es">

        <head>

            <meta charset="UTF-8">
            <title>Listado de Usuarios</title>

            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

        </head>
        <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
            <div class="container">
                <a class="navbar-brand" href="#">Biblioteca UNTEC</a>
                <img src="${pageContext.request.contextPath}/assets/pngwing.com.png" alt="Logo" style="height: 40px;">
                <div class="navbar-nav ms-auto">
                    <a class="nav-link" href="libros">Libros</a>
                    <a class="nav-link" href="prestamos">Prestamos</a>
                    <a class="nav-link" href="logout">Logout</a>
                </div>
            </div>
        </nav>

        <body class="bg-light">

            <div class="container mt-5">

                <div class="card shadow">

                    <div class="card-header bg-primary text-white">
                        <h3 class="mb-0">Listado de Usuarios</h3>
                    </div>

                    <div class="card-body">

                        <a href="usuarios?accion=nuevo" class="btn btn-success mb-3">
                            Nuevo Usuario
                        </a>

                        <table class="table table-striped table-hover align-middle">

                            <thead class="table-dark">

                                <tr>
                                    <th>ID</th>
                                    <th>Nombre</th>
                                    <th>Email</th>
                                    <th>Acciones</th>
                                </tr>

                            </thead>

                            <tbody>

                                <c:forEach var="u" items="${usuarios}">
                                        <tr>

                                            <td>
                                                <c:out value="${u.id}"/>
                                            </td>

                                            <td>
                                                <span class="fw-semibold">
                                                    <c:out value="${u.nombre}"/>
                                                </span>
                                            </td>

                                            <td>
                                                <c:out value="${u.email}"/>
                                            </td>

                                            <td>

                                                <a href="usuarios?accion=editar&id=<c:out value="${u.id}"/>"
                                                    class="btn btn-warning btn-sm">
                                                    Editar
                                                </a>

                                                <a href="usuarios?accion=eliminar&id=<c:out value="${u.id}"/>"
                                                    class="btn btn-danger btn-sm"
                                                    onclick="return confirm('¿Eliminar usuario?')">
                                                    Eliminar
                                                </a>

                                            </td>

                                        </tr>
                                </c:forEach>

                                <c:if test="${empty usuarios}">
                                            <tr>
                                                <td colspan="4" class="text-center">
                                                    No hay usuarios registrados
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