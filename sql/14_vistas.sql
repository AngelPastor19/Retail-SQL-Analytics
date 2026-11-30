
-- ==========================================
-- PROYECTO: Retail SQL Analytics
-- ARCHIVO: 14_vistas.sql
-- AUTOR: Angel Pastor Nuñez
-- ==========================================

USE RetailAnalyticsDB;
GO

-- VISTA 01: VENTAS COMPLETAS

CREATE OR ALTER VIEW dbo.vw_VentasCompletas
AS
SELECT
    v.IdVenta,
    d.IdDetalle,
    v.FechaVenta,
    v.MetodoPago,
    c.IdCliente,
    CONCAT(c.Nombres, ' ', c.Apellidos) AS Cliente,
    c.Ciudad,
    e.IdEmpleado,
    e.Nombres AS Empleado,
    e.Cargo,
    p.IdProducto,
    p.NombreProducto,
    cat.NombreCategoria,
    d.Cantidad,
    d.PrecioUnitario,
    d.CostoUnitario,
    d.Subtotal AS Ingresos,
    d.Cantidad * d.CostoUnitario AS CostoTotal,
    d.Subtotal - d.Cantidad * d.CostoUnitario
        AS UtilidadBruta
FROM dbo.Ventas AS v
INNER JOIN dbo.Clientes AS c
    ON v.IdCliente = c.IdCliente
INNER JOIN dbo.Empleados AS e
    ON v.IdEmpleado = e.IdEmpleado
INNER JOIN dbo.DetalleVentas AS d
    ON v.IdVenta = d.IdVenta
INNER JOIN dbo.Productos AS p
    ON d.IdProducto = p.IdProducto
INNER JOIN dbo.Categorias AS cat
    ON p.IdCategoria = cat.IdCategoria;
GO


-- VISTA 02: RESUMEN POR CATEGORIA

CREATE OR ALTER VIEW dbo.vw_ResumenCategorias
AS
SELECT
    NombreCategoria,
    SUM(Cantidad) AS UnidadesVendidas,
    SUM(Ingresos) AS IngresosTotales,
    SUM(CostoTotal) AS CostosTotales,
    SUM(UtilidadBruta) AS UtilidadBruta
FROM dbo.vw_VentasCompletas
GROUP BY NombreCategoria;
GO


-- VISTA 03: RESUMEN MENSUAL

CREATE OR ALTER VIEW dbo.vw_VentasMensuales
AS
SELECT
    YEAR(FechaVenta) AS Anio,
    MONTH(FechaVenta) AS Mes,
    COUNT(DISTINCT IdVenta) AS TotalVentas,
    SUM(Cantidad) AS UnidadesVendidas,
    SUM(Ingresos) AS IngresosTotales,
    SUM(UtilidadBruta) AS UtilidadBruta
FROM dbo.vw_VentasCompletas
GROUP BY
    YEAR(FechaVenta),
    MONTH(FechaVenta);
GO


-- VISTA 04: RESUMEN DE CLIENTES

CREATE OR ALTER VIEW dbo.vw_ResumenClientes
AS
SELECT
    IdCliente,
    Cliente,
    Ciudad,
    COUNT(DISTINCT IdVenta) AS TotalCompras,
    SUM(Ingresos) AS TotalComprado
FROM dbo.vw_VentasCompletas
GROUP BY
    IdCliente,
    Cliente,
    Ciudad;
GO


-- VISTA 05: RENDIMIENTO DE EMPLEADOS

CREATE OR ALTER VIEW dbo.vw_RendimientoEmpleados
AS
SELECT
    IdEmpleado,
    Empleado,
    Cargo,
    COUNT(DISTINCT IdVenta) AS TotalVentas,
    SUM(Ingresos) AS IngresosGenerados,
    SUM(UtilidadBruta) AS UtilidadBruta
FROM dbo.vw_VentasCompletas
GROUP BY
    IdEmpleado,
    Empleado,
    Cargo;
GO


-- VERIFICAR LAS VISTAS CREADAS

SELECT name AS NombreVista
FROM sys.views
ORDER BY name;


-- PROBAR LAS VISTAS

SELECT TOP 20 *
FROM dbo.vw_VentasCompletas
ORDER BY IdDetalle;

SELECT *
FROM dbo.vw_ResumenCategorias
ORDER BY IngresosTotales DESC;

SELECT *
FROM dbo.vw_VentasMensuales
ORDER BY Anio, Mes;

SELECT TOP 10 *
FROM dbo.vw_ResumenClientes
ORDER BY TotalComprado DESC, IdCliente;

SELECT *
FROM dbo.vw_RendimientoEmpleados
ORDER BY IngresosGenerados DESC;
