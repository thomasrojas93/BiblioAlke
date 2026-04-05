# Sistema de Biblioteca UNTEC

Este proyecto es una aplicación web de gestión de biblioteca desarrollada con Java Servlets, JSP y MySQL, siguiendo el patrón MVC.

## Características

- **Patrón MVC**: Separación clara entre Modelo, Vista y Controlador.
- **Gestión de Usuarios**: Login, registro y gestión de usuarios.
- **Gestión de Libros**: CRUD completo de libros.
- **Préstamos y Devoluciones**: Sistema de préstamos online con control de disponibilidad.
- **Sesiones**: Uso de HttpSession para mantener el estado del usuario.
- **Base de Datos**: Conexión JDBC con patrón Singleton.

## Tecnologías

- Java 21
- Jakarta Servlet API 6.0.0
- MySQL 8.3.0
- Maven
- Bootstrap 5.3.2

## Estructura del Proyecto

- `src/main/java/com/mvc/controller/`: Servlets (Controladores)
- `src/main/java/com/mvc/model/`: Clases de modelo
- `src/main/java/com/mvc/dao/`: Data Access Objects
- `src/main/java/com/mvc/service/`: Lógica de negocio
- `src/main/webapp/WEB-INF/views/`: Vistas JSP

## Instalación y Despliegue

1. Clonar el repositorio.
2. Configurar base de datos MySQL con las tablas necesarias.
3. Actualizar credenciales en `Conexion.java`.
4. Ejecutar `mvn clean package`.
5. Desplegar el WAR en Tomcat.

## Base de Datos

Crear base de datos `biblioteca` con tablas:

```sql
CREATE TABLE usuario (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    email VARCHAR(100) ,
    password VARCHAR(100)
);

CREATE TABLE libro (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(200),
    autor VARCHAR(100),
    disponible BOOLEAN DEFAULT TRUE
);

CREATE TABLE prestamo (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT,
    libro_id INT,
    fecha_prestamo DATE,
    fecha_devolucion DATE NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuario(id),
    FOREIGN KEY (libro_id) REFERENCES libro(id)
);
```

## Uso

1. Acceder a la aplicación.
2. Iniciar sesión con credenciales válidas (EMAIL:holi@gmail.com CLAVE:hola).
3. Gestionar libros, usuarios y préstamos desde el menú de navegación.