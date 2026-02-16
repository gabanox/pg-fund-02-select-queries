-- ==============================================
-- Lab: Consultas SELECT
-- Setup inicial de la base de datos
-- ==============================================

CREATE DATABASE lab_select;

\c lab_select

CREATE TABLE productos (
  id SERIAL PRIMARY KEY,
  nombre VARCHAR(200) NOT NULL,
  categoria VARCHAR(100) NOT NULL,
  precio DECIMAL(10,2) NOT NULL,
  stock INTEGER NOT NULL DEFAULT 0,
  activo BOOLEAN DEFAULT true
);

INSERT INTO productos (nombre, categoria, precio, stock, activo) VALUES
  ('Laptop HP Pavilion', 'Electronica', 2499.99, 15, true),
  ('Mouse Logitech MX', 'Electronica', 189.50, 45, true),
  ('Teclado Mecanico RGB', 'Electronica', 350.00, 30, true),
  ('Monitor Samsung 27"', 'Electronica', 1200.00, 8, true),
  ('Audifonos Sony WH-1000', 'Electronica', 899.99, 20, false),
  ('Camiseta Deportiva Nike', 'Ropa', 149.90, 100, true),
  ('Pantalon Jeans Levi''s', 'Ropa', 299.00, 60, true),
  ('Chaqueta Impermeable', 'Ropa', 450.00, 25, true),
  ('Zapatos Running Adidas', 'Ropa', 520.00, 35, false),
  ('Gorra Deportiva Puma', 'Ropa', 89.90, 80, true),
  ('Arroz Premium 5kg', 'Alimentos', 35.50, 200, true),
  ('Aceite de Oliva 1L', 'Alimentos', 85.00, 150, true),
  ('Cafe Colombiano 500g', 'Alimentos', 62.00, 180, true),
  ('Chocolate Artesanal', 'Alimentos', 45.90, 90, true),
  ('Miel Organica 750ml', 'Alimentos', 78.00, 70, false),
  ('Introduccion a Python', 'Libros', 180.00, 40, true),
  ('SQL para Principiantes', 'Libros', 150.00, 55, true),
  ('Arquitectura de Software', 'Libros', 220.00, 30, true),
  ('Machine Learning Basico', 'Libros', 280.00, 20, true),
  ('DevOps en la Practica', 'Libros', 195.00, 15, false);
