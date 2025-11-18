-- Script SQL para crear la base de datos biblioteca_db
-- Ejecutar en MySQL: mysql -u root -p < create_database.sql
-- O copiar y pegar en MySQL Workbench

-- Crear la base de datos
CREATE DATABASE IF NOT EXISTS biblioteca_db 
  CHARACTER SET utf8mb4 
  COLLATE utf8mb4_unicode_ci;

USE biblioteca_db;

-- Tabla de géneros
CREATE TABLE IF NOT EXISTS genero (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  estado INT NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla de autores
CREATE TABLE IF NOT EXISTS autor (
  id INT AUTO_INCREMENT PRIMARY KEY,
  autor VARCHAR(150) NOT NULL,
  imagen VARCHAR(100) NOT NULL,
  estado INT NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla de editoriales
CREATE TABLE IF NOT EXISTS editorial (
  id INT AUTO_INCREMENT PRIMARY KEY,
  editorial VARCHAR(150) NOT NULL,
  estado INT NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla de libros
CREATE TABLE IF NOT EXISTS libro (
  id INT AUTO_INCREMENT PRIMARY KEY,
  titulo TEXT NOT NULL,
  cantidad INT NOT NULL,
  id_autor INT NOT NULL,
  id_editorial INT NOT NULL,
  anio_edicion INT NOT NULL,
  id_genero INT NOT NULL,
  num_pagina INT NOT NULL,
  descripcion TEXT NOT NULL,
  imagen VARCHAR(100) NOT NULL,
  estado INT NOT NULL DEFAULT 1,
  FOREIGN KEY (id_autor) REFERENCES autor(id),
  FOREIGN KEY (id_editorial) REFERENCES editorial(id),
  FOREIGN KEY (id_genero) REFERENCES genero(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla de roles
CREATE TABLE IF NOT EXISTS roles (
  id INT AUTO_INCREMENT PRIMARY KEY,
  rol VARCHAR(150) NOT NULL,
  estado INT NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla de usuarios
CREATE TABLE IF NOT EXISTS usuarios (
  id INT AUTO_INCREMENT PRIMARY KEY,
  usuario VARCHAR(50) NOT NULL UNIQUE,
  nombre VARCHAR(150) NOT NULL,
  clave VARCHAR(255) NOT NULL,
  estado INT NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla de relación usuarios-roles (ManyToMany)
CREATE TABLE IF NOT EXISTS usuario_roles (
  id_usuario INT NOT NULL,
  id_rol INT NOT NULL,
  PRIMARY KEY (id_usuario, id_rol),
  FOREIGN KEY (id_usuario) REFERENCES usuarios(id) ON DELETE CASCADE,
  FOREIGN KEY (id_rol) REFERENCES roles(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla de estudiantes
CREATE TABLE IF NOT EXISTS estudiante (
  id INT AUTO_INCREMENT PRIMARY KEY,
  codigo VARCHAR(20) NOT NULL UNIQUE,
  dni VARCHAR(20) NOT NULL UNIQUE,
  nombre VARCHAR(150) NOT NULL,
  carrera VARCHAR(255) NOT NULL,
  direccion TEXT NOT NULL,
  telefono VARCHAR(15) NOT NULL,
  estado INT NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla de roles asignados a estudiantes
CREATE TABLE IF NOT EXISTS estudiante_roles (
  id_estudiante INT NOT NULL,
  id_rol INT NOT NULL,
  PRIMARY KEY (id_estudiante, id_rol),
  FOREIGN KEY (id_estudiante) REFERENCES estudiante(id) ON DELETE CASCADE,
  FOREIGN KEY (id_rol) REFERENCES roles(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla de préstamos
CREATE TABLE IF NOT EXISTS prestamo (
  id INT AUTO_INCREMENT PRIMARY KEY,
  id_estudiante INT NOT NULL,
  id_libro INT NOT NULL,
  fecha_prestamo DATE NOT NULL,
  fecha_devolucion DATE NOT NULL,
  cantidad INT NOT NULL,
  observacion TEXT NOT NULL,
  estado INT NOT NULL DEFAULT 1,
  id_usuario INT NOT NULL,
  FOREIGN KEY (id_estudiante) REFERENCES estudiante(id),
  FOREIGN KEY (id_libro) REFERENCES libro(id),
  FOREIGN KEY (id_usuario) REFERENCES usuarios(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla de permisos
CREATE TABLE IF NOT EXISTS permisos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(50) NOT NULL,
  tipo TEXT NOT NULL,
  id_usuario INT NOT NULL,
  FOREIGN KEY (id_usuario) REFERENCES usuarios(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla para asignar permisos a roles
CREATE TABLE IF NOT EXISTS permisos_roles (
  id_permiso INT NOT NULL,
  id_rol INT NOT NULL,
  PRIMARY KEY (id_permiso, id_rol),
  FOREIGN KEY (id_permiso) REFERENCES permisos(id) ON DELETE CASCADE,
  FOREIGN KEY (id_rol) REFERENCES roles(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Crear índices para mejorar rendimiento
CREATE INDEX idx_libro_autor ON libro(id_autor);
CREATE INDEX idx_libro_editorial ON libro(id_editorial);
CREATE INDEX idx_libro_genero ON libro(id_genero);
CREATE INDEX idx_prestamo_estudiante ON prestamo(id_estudiante);
CREATE INDEX idx_prestamo_libro ON prestamo(id_libro);
CREATE INDEX idx_prestamo_usuario ON prestamo(id_usuario);
CREATE INDEX idx_permisos_usuario ON permisos(id_usuario);

-- Insertar datos de ejemplo (opcional)

-- Géneros
INSERT INTO genero (nombre, estado) VALUES ('Ficción', 1);
INSERT INTO genero (nombre, estado) VALUES ('No Ficción', 1);
INSERT INTO genero (nombre, estado) VALUES ('Aventura', 1);
INSERT INTO genero (nombre, estado) VALUES ('Ciencia Ficción', 1);
INSERT INTO genero (nombre, estado) VALUES ('Fantasía', 1);

-- Autores
INSERT INTO autor (autor, imagen, estado) VALUES ('Gabriel García Márquez', 'garcia_marquez.jpg', 1);
INSERT INTO autor (autor, imagen, estado) VALUES ('Juan Pablo Duarte', 'duarte.jpg', 1);
INSERT INTO autor (autor, imagen, estado) VALUES ('Julio Verne', 'verne.jpg', 1);

-- Editoriales
INSERT INTO editorial (editorial, estado) VALUES ('Planeta', 1);
INSERT INTO editorial (editorial, estado) VALUES ('Alfaguara', 1);
INSERT INTO editorial (editorial, estado) VALUES ('Santillana', 1);

-- Roles
INSERT INTO roles (rol, estado) VALUES ('Administrador', 1);
INSERT INTO roles (rol, estado) VALUES ('Bibliotecario', 1);
INSERT INTO roles (rol, estado) VALUES ('Usuario', 1);

-- Usuarios (nota: las contraseñas deberían estar hasheadas en producción)
INSERT INTO usuarios (usuario, nombre, clave, estado) VALUES ('admin', 'Administrador', 'admin123', 1);
INSERT INTO usuarios (usuario, nombre, clave, estado) VALUES ('bibliotecario', 'Juan Pérez', 'biblioteca123', 1);

-- Asignar roles a usuarios
INSERT INTO usuario_roles (id_usuario, id_rol) VALUES (1, 1);  -- admin es Administrador
INSERT INTO usuario_roles (id_usuario, id_rol) VALUES (2, 2);  -- bibliotecario es Bibliotecario

-- Libros
INSERT INTO libro (titulo, cantidad, id_autor, id_editorial, anio_edicion, id_genero, num_pagina, descripcion, imagen, estado)
VALUES ('Cien años de soledad', 5, 1, 1, 1967, 1, 417, 'Una novela maestra de la literatura latinoamericana', 'cien_anios.jpg', 1);

INSERT INTO libro (titulo, cantidad, id_autor, id_editorial, anio_edicion, id_genero, num_pagina, descripcion, imagen, estado)
VALUES ('Viaje al centro de la tierra', 3, 3, 2, 1864, 4, 367, 'Una aventura al misterioso centro del planeta', 'viaje_tierra.jpg', 1);

-- Estudiantes
INSERT INTO estudiante (codigo, dni, nombre, carrera, direccion, telefono, estado)
VALUES ('EST001', '12345678', 'Carlos García', 'Ingeniería Informática', 'Calle 1, # 123', '555-0001', 1);

INSERT INTO estudiante (codigo, dni, nombre, carrera, direccion, telefono, estado)
VALUES ('EST002', '87654321', 'María López', 'Administración', 'Calle 2, # 456', '555-0002', 1);

-- Consultas útiles para verificar la creación
SELECT 'Tablas creadas correctamente' as Mensaje;
SELECT TABLE_NAME FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = 'biblioteca_db' ORDER BY TABLE_NAME;
