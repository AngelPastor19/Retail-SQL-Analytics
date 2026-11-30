
-- ==========================================
-- PROYECTO: Retail SQL Analytics
-- ARCHIVO: 08_insertar_ventas.sql
-- AUTOR: Angel Pastor Nuñez
-- ==========================================

USE RetailAnalyticsDB;
GO

SET NOCOUNT ON;
SET XACT_ABORT ON;

BEGIN TRY

    IF NOT EXISTS (SELECT 1 FROM dbo.Ventas)
    BEGIN

        IF (SELECT COUNT(*) FROM dbo.Clientes) <> 1000
           OR (SELECT COUNT(*) FROM dbo.Empleados) <> 20
        BEGIN
            THROW 50001, 'Verifica los clientes y empleados.', 1;
        END;

        BEGIN TRANSACTION;

        ;WITH Numeros AS
        (
            SELECT 1 AS Numero

            UNION ALL

            SELECT Numero + 1
            FROM Numeros
            WHERE Numero < 10000
        ),
        ClientesNumerados AS
        (
            SELECT IdCliente,
                ROW_NUMBER() OVER (ORDER BY IdCliente) AS Fila
            FROM dbo.Clientes
        ),
        EmpleadosNumerados AS
        (
            SELECT IdEmpleado,
                ROW_NUMBER() OVER (ORDER BY IdEmpleado) AS Fila
            FROM dbo.Empleados
        )

        INSERT INTO dbo.Ventas
        (
            IdCliente,
            IdEmpleado,
            FechaVenta,
            MetodoPago
        )
        SELECT
            c.IdCliente,
            e.IdEmpleado,

            DATEADD(
                DAY,
                ABS(CONVERT(BIGINT, CHECKSUM(NEWID()))) % 693,
                CAST('20250101' AS DATETIME2)
            ),

            CASE (n.Numero - 1) / 11 % 5
                WHEN 0 THEN N'Efectivo'
                WHEN 1 THEN N'Tarjeta de débito'
                WHEN 2 THEN N'Tarjeta de crédito'
                WHEN 3 THEN N'Yape'
                ELSE N'Plin'
            END

        FROM Numeros AS n

        INNER JOIN ClientesNumerados AS c
            ON c.Fila = ((n.Numero - 1) % 1000) + 1

        INNER JOIN EmpleadosNumerados AS e
            ON e.Fila = ((n.Numero - 1) / 7 % 20) + 1

        OPTION (MAXRECURSION 0);

        IF (SELECT COUNT(*) FROM dbo.Ventas) <> 10000
        BEGIN
            THROW 50002, 'Cantidad de ventas incorrecta.', 1;
        END;

        COMMIT TRANSACTION;

        PRINT 'Ventas generadas correctamente';

    END
    ELSE
    BEGIN
        PRINT 'La tabla Ventas ya contiene datos';
    END;

END TRY

BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    THROW;

END CATCH;
GO

-- MOSTRAR LAS PRIMERAS 20 VENTAS

SELECT TOP 20 *
FROM dbo.Ventas
ORDER BY IdVenta;

-- CONTAR VENTAS

SELECT COUNT(*) AS TotalVentas
FROM dbo.Ventas;

-- VENTAS POR METODO DE PAGO

SELECT
    MetodoPago,
    COUNT(*) AS TotalVentas
FROM dbo.Ventas
GROUP BY MetodoPago
ORDER BY TotalVentas DESC;

-- VENTAS POR AÑO

SELECT
    YEAR(FechaVenta) AS Anio,
    COUNT(*) AS TotalVentas
FROM dbo.Ventas
GROUP BY YEAR(FechaVenta)
ORDER BY Anio;
