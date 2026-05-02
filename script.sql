CREATE DATABASE IF NOT EXISTS laboratorio_crud CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE laboratorio_crud;

CREATE TABLE IF NOT EXISTS administradores (
  id INT AUTO_INCREMENT PRIMARY KEY,
  usuario VARCHAR(50) NOT NULL UNIQUE,
  contraseña_hash VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO administradores (usuario, contraseña_hash) VALUES
('admin', 'scrypt:32768:8:1$jxKKxpXQnEZy9DnI$39a642ddaf34c5c995307ef1fd3a784a6f7c0488e79560a5a09a05ec02050991cdb76264253b34d62d81c39fd708c136e5a919f9af8fbd3b4be9641be49d6f5f')
ON DUPLICATE KEY UPDATE usuario = usuario;

CREATE TABLE IF NOT EXISTS usuarios (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  rol ENUM('admin', 'usuario') NOT NULL DEFAULT 'usuario'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO usuarios (nombre, email, rol) VALUES
('María Pérez', 'maria@example.com', 'admin'),
('Carlos Gómez', 'carlos@example.com', 'usuario')
ON DUPLICATE KEY UPDATE nombre = VALUES(nombre);
