
-- ==========================================
-- PROYECTO: Retail SQL Analytics
-- ARCHIVO: 11_consultas_basicas.sql
-- AUTOR: Angel Pastor Nuñez
-- ==========================================

USE RetailAnalyticsDB;
GO

-- CONSULTA 01: Mostrar todos los productos

SELECT *
FROM dbo.Productos;


-- CONSULTA 02: Mostrar columnas especificas

SELECT
    NombreProducto,
    Precio,
    Stock
FROM dbo.Productos;


-- CONSULTA 03: Clientes del Callao

SELECT
    IdCliente,
    Nombres,
    Apellidos,
    Ciudad
FROM dbo.Clientes
WHERE Ciudad = N'Callao';


-- CONSULTA 04: Productos superiores a S/ 1000

SELECT
    NombreProducto,
    Precio
FROM dbo.Productos
WHERE Precio > 1000
ORDER BY Precio DESC;


-- CONSULTA 05: Los 10 productos mas costosos

SELECT TOP 10
    NombreProducto,
    Precio
FROM dbo.Productos
ORDER BY Precio DESC, IdProducto;


-- CONSULTA 06: Ciudades sin repetir

SELECT DISTINCT Ciudad
FROM dbo.Clientes
ORDER BY Ciudad;


-- CONSULTA 07: Empleados con salario mayor a S/ 1500

SELECT
    Nombres,
    Cargo,
    Salario
FROM dbo.Empleados
WHERE Salario > 1500
ORDER BY Salario DESC;


-- CONSULTA 08: Productos entre S/ 100 y S/ 300

SELECT
    NombreProducto,
    Precio
FROM dbo.Productos
WHERE Precio BETWEEN 100 AND 300
ORDER BY Precio;


-- CONSULTA 09: Buscar laptops

SELECT
    NombreProducto,
    Precio,
    Stock
FROM dbo.Productos
WHERE NombreProducto LIKE N'%Laptop%';


-- CONSULTA 10: Clientes activos

SELECT COUNT(*) AS ClientesActivos
FROM dbo.Clientes
WHERE Estado = 1;
