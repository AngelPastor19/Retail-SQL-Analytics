
-- ==========================================
-- PROYECTO: Retail SQL Analytics
-- ARCHIVO: 15_procedimientos.sql
-- AUTOR: Angel Pastor Nuñez
-- ==========================================

USE RetailAnalyticsDB;
GO

-- PROCEDIMIENTO 01: RESUMEN GENERAL

CREATE OR ALTER PROCEDURE dbo.usp_ResumenGeneral
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        COUNT(DISTINCT IdVenta) AS TotalVentas,
        SUM(Cantidad) AS UnidadesVendidas,
        SUM(Ingresos) AS IngresosTotales,
        SUM(CostoTotal) AS CostosTotales,
        SUM(UtilidadBruta) AS UtilidadBruta,
        CAST(
            SUM(UtilidadBruta) * 100.0
            / NULLIF(SUM(Ingresos), 0)
            AS DECIMAL(10,2)
        ) AS MargenPorcentual
    FROM dbo.vw_VentasCompletas;
END;
GO


-- PROCEDIMIENTO 02: VENTAS POR PERIODO

CREATE OR ALTER PROCEDURE dbo.usp_VentasPorPeriodo
    @FechaInicio DATE,
    @FechaFin DATE
AS
BEGIN
    SET NOCOUNT ON;

    IF @FechaInicio IS NULL
       OR @FechaFin IS NULL
       OR @FechaInicio > @FechaFin
    BEGIN
        THROW 50005, 'El rango de fechas no es valido.', 1;
    END;

    SELECT
        COUNT(DISTINCT IdVenta) AS TotalVentas,
        SUM(Cantidad) AS UnidadesVendidas,
        SUM(Ingresos) AS IngresosTotales,
        SUM(UtilidadBruta) AS UtilidadBruta
    FROM dbo.vw_VentasCompletas
    WHERE FechaVenta >= @FechaInicio
      AND FechaVenta < DATEADD(DAY, 1, @FechaFin);
END;
GO


-- PROCEDIMIENTO 03: TOP PRODUCTOS

CREATE OR ALTER PROCEDURE dbo.usp_TopProductos
    @Cantidad INT = 10
AS
BEGIN
    SET NOCOUNT ON;

    IF @Cantidad IS NULL OR @Cantidad <= 0
    BEGIN
        THROW 50006, 'La cantidad debe ser positiva.', 1;
    END;

    SELECT TOP (@Cantidad)
        IdProducto,
        NombreProducto,
        SUM(Cantidad) AS UnidadesVendidas,
        SUM(Ingresos) AS IngresosTotales
    FROM dbo.vw_VentasCompletas
    GROUP BY IdProducto, NombreProducto
    ORDER BY IngresosTotales DESC, IdProducto;
END;
GO


-- PROCEDIMIENTO 04: CLIENTES POR CIUDAD

CREATE OR ALTER PROCEDURE dbo.usp_ClientesPorCiudad
    @Ciudad NVARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        IdCliente,
        Nombres,
        Apellidos,
        Ciudad,
        FechaRegistro,
        Estado
    FROM dbo.Clientes
    WHERE Ciudad = @Ciudad
    ORDER BY IdCliente;
END;
GO


-- PROCEDIMIENTO 05: RENDIMIENTO POR EMPLEADO

CREATE OR ALTER PROCEDURE dbo.usp_RendimientoEmpleado
    @IdEmpleado INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (
        SELECT 1
        FROM dbo.Empleados
        WHERE IdEmpleado = @IdEmpleado
    )
    BEGIN
        THROW 50007, 'El empleado no existe.', 1;
    END;

    SELECT *
    FROM dbo.vw_RendimientoEmpleados
    WHERE IdEmpleado = @IdEmpleado;
END;
GO


-- VERIFICAR PROCEDIMIENTOS CREADOS

SELECT name AS NombreProcedimiento
FROM sys.procedures
ORDER BY name;


-- PRUEBA 01: RESUMEN GENERAL

EXEC dbo.usp_ResumenGeneral;


-- PRUEBA 02: VENTAS DEL 2025

EXEC dbo.usp_VentasPorPeriodo
    @FechaInicio = '20250101',
    @FechaFin = '20251231';


-- PRUEBA 03: TOP 5 PRODUCTOS POR INGRESOS

EXEC dbo.usp_TopProductos
    @Cantidad = 5;


-- PRUEBA 04: CLIENTES DEL CALLAO

EXEC dbo.usp_ClientesPorCiudad
    @Ciudad = N'Callao';


-- PRUEBA 05: RENDIMIENTO DEL EMPLEADO 1

EXEC dbo.usp_RendimientoEmpleado
    @IdEmpleado = 1;
