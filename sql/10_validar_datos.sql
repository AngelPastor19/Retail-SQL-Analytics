
-- ==========================================
-- PROYECTO: Retail SQL Analytics
-- ARCHIVO: 10_validar_datos.sql
-- AUTOR: Angel Pastor Nuñez
-- ==========================================

USE RetailAnalyticsDB;
GO

-- 1. CONTAR REGISTROS DE CADA TABLA

SELECT 'Categorias' AS Tabla,
    COUNT(*) AS TotalRegistros
FROM dbo.Categorias

UNION ALL

SELECT 'Productos', COUNT(*)
FROM dbo.Productos

UNION ALL

SELECT 'Clientes', COUNT(*)
FROM dbo.Clientes

UNION ALL

SELECT 'Empleados', COUNT(*)
FROM dbo.Empleados

UNION ALL

SELECT 'Ventas', COUNT(*)
FROM dbo.Ventas

UNION ALL

SELECT 'DetalleVentas', COUNT(*)
FROM dbo.DetalleVentas;


-- 2. VERIFICAR VENTAS SIN DETALLES

SELECT COUNT(*) AS VentasSinDetalle
FROM dbo.Ventas AS v
LEFT JOIN dbo.DetalleVentas AS d
    ON v.IdVenta = d.IdVenta
WHERE d.IdDetalle IS NULL;


-- 3. VERIFICAR CANTIDADES Y PRECIOS INVALIDOS

SELECT COUNT(*) AS DetallesInvalidos
FROM dbo.DetalleVentas
WHERE Cantidad <= 0
   OR PrecioUnitario <= 0
   OR CostoUnitario < 0;


-- 4. VERIFICAR CORREOS DUPLICADOS

SELECT Correo, COUNT(*) AS Repeticiones
FROM dbo.Clientes
GROUP BY Correo
HAVING COUNT(*) > 1;


-- 5. VERIFICAR SUBTOTALES

SELECT COUNT(*) AS SubtotalesIncorrectos
FROM dbo.DetalleVentas
WHERE Subtotal <> Cantidad * PrecioUnitario;


-- 6. VERIFICAR FECHAS INCONSISTENTES

SELECT COUNT(*) AS FechasInvalidas
FROM dbo.Ventas AS v
INNER JOIN dbo.Clientes AS c
    ON v.IdCliente = c.IdCliente
INNER JOIN dbo.Empleados AS e
    ON v.IdEmpleado = e.IdEmpleado
WHERE v.FechaVenta < c.FechaRegistro
   OR v.FechaVenta < e.FechaContratacion;
