
-- ==========================================
-- PROYECTO: Retail SQL Analytics
-- ARCHIVO: 17_pruebas_rendimiento.sql
-- AUTOR: Angel Pastor Nuñez
-- ==========================================

USE RetailAnalyticsDB;
GO

SET STATISTICS IO ON;
SET STATISTICS TIME ON;

-- PRUEBA 01: RECORRIDO DEL INDICE AGRUPADO

PRINT 'PRUEBA 01 - SIN INDICE SECUNDARIO';

SELECT
    IdVenta,
    IdCliente,
    FechaVenta,
    MetodoPago
FROM dbo.Ventas WITH (INDEX(1), FORCESCAN)
WHERE IdCliente = 100;


-- PRUEBA 02: BUSQUEDA CON INDICE SECUNDARIO

PRINT 'PRUEBA 02 - CON INDICE SECUNDARIO';

SELECT
    IdVenta,
    IdCliente,
    FechaVenta,
    MetodoPago
FROM dbo.Ventas
WITH (INDEX(IX_Ventas_IdCliente), FORCESEEK)
WHERE IdCliente = 100;


SET STATISTICS IO OFF;
SET STATISTICS TIME OFF;
GO
