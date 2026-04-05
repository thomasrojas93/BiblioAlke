<!DOCTYPE html>
<html lang="es">

<head>

    <meta charset="UTF-8">
    <title>Registrar Préstamo</title>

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
                        <h4 class="mb-0">Registrar Préstamo</h4>
                    </div>

                    <div class="card-body">

                        <form action="prestamos" method="post">

                            <div class="mb-3">
                                <label class="form-label">Usuario ID</label>
                                <input type="number" class="form-control" name="usuarioId" required>
                            </div>

                            <div class="mb-3">
                                <label class="form-label">Libro ID</label>
                                <input type="number" class="form-control" name="libroId" required>
                            </div>

                            <div class="mb-3">
                                <label class="form-label">Fecha Préstamo</label>
                                <input type="date" class="form-control" name="fechaPrestamo" required>
                            </div>

                            <div class="mb-3">
                                <label class="form-label">Fecha Devolución</label>
                                <input type="date" class="form-control" name="fechaDevolucion">
                            </div>

                            <div class="d-flex justify-content-between">

                                <button type="submit" class="btn btn-success">
                                    Guardar
                                </button>

                                <a href="prestamos" class="btn btn-secondary">
                                    ⬅ Volver
                                </a>

                            </div>

                        </form>

                    </div>

                </div>

            </div>

        </div>

    </div>

</body>

</html>