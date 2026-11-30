
-- ==========================================
-- PROYECTO: Retail SQL Analytics
-- ARCHIVO: 12_consultas_intermedias.sql
-- AUTOR: Angel Pastor Nuñez
-- ==========================================

USE RetailAnalyticsDB;
GO

-- CONSULTA 11: Productos con sus categorias

SELECT
    p.NombreProducto,
    c.NombreCategoria,
    p.Precio,
    p.Stock
FROM dbo.Productos AS p
INNER JOIN dbo.Categorias AS c
    ON p.IdCategoria = c.IdCategoria;


-- CONSULTA 12: Ventas con nombres de clientes

SELECT TOP 20
    v.IdVenta,
    c.Nombres,
    c.Apellidos,
    v.FechaVenta,
    v.MetodoPago
FROM dbo.Ventas AS v
INNER JOIN dbo.Clientes AS c
    ON v.IdCliente = c.IdCliente
ORDER BY v.IdVenta;


-- CONSULTA 13: Ventas con clientes y empleados

SELECT TOP 20
    v.IdVenta,
    c.Nombres AS Cliente,
    e.Nombres AS Empleado,
    v.FechaVenta,
    v.MetodoPago
FROM dbo.Ventas AS v
INNER JOIN dbo.Clientes AS c
    ON v.IdCliente = c.IdCliente
INNER JOIN dbo.Empleados AS e
    ON v.IdEmpleado = e.IdEmpleado
ORDER BY v.IdVenta;


-- CONSULTA 14: Ingresos por categoria

SELECT
    c.NombreCategoria,
    SUM(d.Subtotal) AS IngresosTotales
FROM dbo.DetalleVentas AS d
INNER JOIN dbo.Productos AS p
    ON d.IdProducto = p.IdProducto
INNER JOIN dbo.Categorias AS c
    ON p.IdCategoria = c.IdCategoria
GROUP BY c.NombreCategoria
ORDER BY IngresosTotales DESC;


-- CONSULTA 15: Los 10 productos mas vendidos

SELECT TOP 10
    p.NombreProducto,
    SUM(d.Cantidad) AS UnidadesVendidas
FROM dbo.DetalleVentas AS d
INNER JOIN dbo.Productos AS p
    ON d.IdProducto = p.IdProducto
GROUP BY p.IdProducto, p.NombreProducto
ORDER BY UnidadesVendidas DESC, p.IdProducto;


-- CONSULTA 16: Los 10 mejores clientes por ingresos

SELECT TOP 10
    c.IdCliente,
    c.Nombres,
    c.Ciudad,
    SUM(d.Subtotal) AS TotalComprado
FROM dbo.Clientes AS c
INNER JOIN dbo.Ventas AS v
    ON c.IdCliente = v.IdCliente
INNER JOIN dbo.DetalleVentas AS d
    ON v.IdVenta = d.IdVenta
GROUP BY c.IdCliente, c.Nombres, c.Ciudad
ORDER BY TotalComprado DESC, c.IdCliente;


-- CONSULTA 17: Ingresos por empleado

SELECT
    e.IdEmpleado,
    e.Nombres,
    e.Cargo,
    COUNT(DISTINCT v.IdVenta) AS TotalVentas,
    SUM(d.Subtotal) AS IngresosGenerados
FROM dbo.Empleados AS e
INNER JOIN dbo.Ventas AS v
    ON e.IdEmpleado = v.IdEmpleado
INNER JOIN dbo.DetalleVentas AS d
    ON v.IdVenta = d.IdVenta
GROUP BY e.IdEmpleado, e.Nombres, e.Cargo
ORDER BY IngresosGenerados DESC;


-- CONSULTA 18: Clientes que gastaron mas de S/ 40000

SELECT
    c.IdCliente,
    c.Nombres,
    SUM(d.Subtotal) AS TotalComprado
FROM dbo.Clientes AS c
INNER JOIN dbo.Ventas AS v
    ON c.IdCliente = v.IdCliente
INNER JOIN dbo.DetalleVentas AS d
    ON v.IdVenta = d.IdVenta
GROUP BY c.IdCliente, c.Nombres
HAVING SUM(d.Subtotal) > 40000
ORDER BY TotalComprado DESC;


-- CONSULTA 19: Clientes sin compras

SELECT
    c.IdCliente,
    c.Nombres,
    c.Ciudad
FROM dbo.Clientes AS c
LEFT JOIN dbo.Ventas AS v
    ON c.IdCliente = v.IdCliente
WHERE v.IdVenta IS NULL;


-- CONSULTA 20: Ingresos y utilidad por ciudad

SELECT
    c.Ciudad,
    COUNT(DISTINCT v.IdVenta) AS TotalVentas,
    SUM(d.Subtotal) AS IngresosTotales,
    SUM(d.Cantidad * d.CostoUnitario) AS CostosTotales,
    SUM(d.Subtotal - d.Cantidad * d.CostoUnitario)
        AS UtilidadBruta
FROM dbo.Clientes AS c
INNER JOIN dbo.Ventas AS v
    ON c.IdCliente = v.IdCliente
INNER JOIN dbo.DetalleVentas AS d
    ON v.IdVenta = d.IdVenta
GROUP BY c.Ciudad
ORDER BY IngresosTotales DESC;
