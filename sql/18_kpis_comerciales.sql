
-- ==========================================
-- PROYECTO: Retail SQL Analytics
-- ARCHIVO: 18_kpis_comerciales.sql
-- AUTOR: Angel Pastor Nuñez
-- ==========================================

USE RetailAnalyticsDB;
GO

-- KPI 01: INDICADORES GENERALES

SELECT
    COUNT(DISTINCT IdVenta) AS TotalVentas,
    COUNT(DISTINCT IdCliente) AS ClientesCompradores,
    SUM(Cantidad) AS UnidadesVendidas,
    SUM(Ingresos) AS IngresosTotales,
    SUM(CostoTotal) AS CostosTotales,
    SUM(UtilidadBruta) AS UtilidadBruta,

    CAST(
        SUM(UtilidadBruta) * 100.0
        / NULLIF(SUM(Ingresos), 0)
        AS DECIMAL(10,2)
    ) AS MargenBruto,

    CAST(
        SUM(Ingresos)
        / NULLIF(COUNT(DISTINCT IdVenta), 0)
        AS DECIMAL(12,2)
    ) AS TicketPromedio,

    CAST(
        SUM(Ingresos)
        / NULLIF(COUNT(DISTINCT IdCliente), 0)
        AS DECIMAL(12,2)
    ) AS IngresoPromedioCliente

FROM dbo.vw_VentasCompletas;


-- KPI 02: INDICADORES POR AÑO

SELECT
    YEAR(FechaVenta) AS Anio,
    COUNT(DISTINCT IdVenta) AS TotalVentas,
    SUM(Cantidad) AS UnidadesVendidas,
    SUM(Ingresos) AS IngresosTotales,
    SUM(UtilidadBruta) AS UtilidadBruta
FROM dbo.vw_VentasCompletas
GROUP BY YEAR(FechaVenta)
ORDER BY Anio;


-- KPI 03: PARTICIPACION POR CATEGORIA

SELECT
    NombreCategoria,
    SUM(Ingresos) AS IngresosTotales,
    CAST(
        SUM(Ingresos) * 100.0
        / NULLIF(
            SUM(SUM(Ingresos)) OVER (), 0
        )
        AS DECIMAL(10,2)
    ) AS ParticipacionPorcentual
FROM dbo.vw_VentasCompletas
GROUP BY NombreCategoria
ORDER BY IngresosTotales DESC;


-- KPI 04: RENDIMIENTO POR METODO DE PAGO

SELECT
    MetodoPago,
    COUNT(DISTINCT IdVenta) AS TotalVentas,
    SUM(Ingresos) AS IngresosTotales
FROM dbo.vw_VentasCompletas
GROUP BY MetodoPago
ORDER BY IngresosTotales DESC;


-- KPI 05: RENDIMIENTO POR CIUDAD

SELECT
    Ciudad,
    COUNT(DISTINCT IdCliente) AS Clientes,
    COUNT(DISTINCT IdVenta) AS TotalVentas,
    SUM(Ingresos) AS IngresosTotales,
    SUM(UtilidadBruta) AS UtilidadBruta
FROM dbo.vw_VentasCompletas
GROUP BY Ciudad
ORDER BY IngresosTotales DESC;
