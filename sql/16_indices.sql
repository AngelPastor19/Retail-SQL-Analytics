
-- ==========================================
-- PROYECTO: Retail SQL Analytics
-- ARCHIVO: 16_indices.sql
-- AUTOR: Angel Pastor Nuñez
-- ==========================================

USE RetailAnalyticsDB;
GO

-- INDICE 01: BUSQUEDA DE VENTAS POR FECHA

IF NOT EXISTS (
    SELECT 1 FROM sys.indexes
    WHERE name = 'IX_Ventas_FechaVenta'
    AND object_id = OBJECT_ID('dbo.Ventas')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_Ventas_FechaVenta
    ON dbo.Ventas (FechaVenta);
END;
GO


-- INDICE 02: VENTAS POR CLIENTE

IF NOT EXISTS (
    SELECT 1 FROM sys.indexes
    WHERE name = 'IX_Ventas_IdCliente'
    AND object_id = OBJECT_ID('dbo.Ventas')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_Ventas_IdCliente
    ON dbo.Ventas (IdCliente);
END;
GO


-- INDICE 03: VENTAS POR EMPLEADO

IF NOT EXISTS (
    SELECT 1 FROM sys.indexes
    WHERE name = 'IX_Ventas_IdEmpleado'
    AND object_id = OBJECT_ID('dbo.Ventas')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_Ventas_IdEmpleado
    ON dbo.Ventas (IdEmpleado);
END;
GO


-- INDICE 04: DETALLES POR VENTA

IF NOT EXISTS (
    SELECT 1 FROM sys.indexes
    WHERE name = 'IX_DetalleVentas_IdVenta'
    AND object_id = OBJECT_ID('dbo.DetalleVentas')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_DetalleVentas_IdVenta
    ON dbo.DetalleVentas (IdVenta);
END;
GO


-- INDICE 05: DETALLES POR PRODUCTO

IF NOT EXISTS (
    SELECT 1 FROM sys.indexes
    WHERE name = 'IX_DetalleVentas_IdProducto'
    AND object_id = OBJECT_ID('dbo.DetalleVentas')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_DetalleVentas_IdProducto
    ON dbo.DetalleVentas (IdProducto);
END;
GO


-- INDICE 06: CLIENTES POR CIUDAD

IF NOT EXISTS (
    SELECT 1 FROM sys.indexes
    WHERE name = 'IX_Clientes_Ciudad'
    AND object_id = OBJECT_ID('dbo.Clientes')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_Clientes_Ciudad
    ON dbo.Clientes (Ciudad);
END;
GO


-- VERIFICAR LOS INDICES CREADOS

SELECT
    OBJECT_NAME(object_id) AS Tabla,
    name AS NombreIndice,
    type_desc AS TipoIndice
FROM sys.indexes
WHERE name LIKE 'IX[_]%'
ORDER BY Tabla, NombreIndice;
GO
