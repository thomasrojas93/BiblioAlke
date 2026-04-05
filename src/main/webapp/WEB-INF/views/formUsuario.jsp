<%@ page import="com.mvc.model.Usuario" %>

       <% Usuario usuario=(Usuario) request.getAttribute("usuario"); boolean esNuevo=(usuario==null); %>

              <!DOCTYPE html>
              <html lang="es">

              <head>

                     <meta charset="UTF-8">
                     <title>Gestion de Usuario</title>

                     <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
                            rel="stylesheet">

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
                                                               <%= esNuevo ? " Nuevo Usuario" : "  Editar Usuario" %>
                                                        </h4>
                                                 </div>

                                                 <div class="card-body">

                                                        <form action="usuarios" method="post">

                                                               <input type="hidden" name="id"
                                                                      value="<%= esNuevo ? "" : usuario.getId() %>" />

                                                               <div class="mb-3">
                                                                      <label class="form-label">Nombre</label>
                                                                      <input type="text" class="form-control"
                                                                             name="nombre"
                                                                             value="<%= esNuevo ? "" : usuario.getNombre() %>"
                                                                             required>
                                                               </div>

                                                               <div class="mb-3">
                                                                      <label class="form-label">Email</label>
                                                                      <input type="email" class="form-control"
                                                                             name="email"
                                                                             value="<%= esNuevo ? "" : usuario.getEmail() %>"
                                                                             required>
                                                               </div>

                                                               <div class="mb-3">
                                                                      <label class="form-label">Password</label>
                                                                      <input type="password" class="form-control"
                                                                             name="password"
                                                                             value="<%= esNuevo ? "" : usuario.getPassword() %>"
                                                                             required>
                                                               </div>

                                                               <div class="d-flex justify-content-between">

                                                                      <button type="submit" class="btn btn-success">
                                                                             Guardar
                                                                      </button>

                                                                      <a href="usuarios" class="btn btn-secondary">
                                                                             Volver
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