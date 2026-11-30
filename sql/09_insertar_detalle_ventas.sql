
-- ==========================================
-- PROYECTO: Retail SQL Analytics
-- ARCHIVO: 09_insertar_detalle_ventas.sql
-- AUTOR: Angel Pastor Nuñez
-- ==========================================

USE RetailAnalyticsDB;
GO

SET NOCOUNT ON;
SET XACT_ABORT ON;

BEGIN TRY

    IF NOT EXISTS (SELECT 1 FROM dbo.DetalleVentas)
    BEGIN

        IF (SELECT COUNT(*) FROM dbo.Ventas) <> 10000
           OR (SELECT COUNT(*) FROM dbo.Productos) <> 100
        BEGIN
            THROW 50003, 'Verifica las ventas y productos.', 1;
        END;

        BEGIN TRANSACTION;

        ;WITH VentasNumeradas AS
        (
            SELECT
                IdVenta,
                ROW_NUMBER() OVER
                    (ORDER BY IdVenta) AS Fila
            FROM dbo.Ventas
        ),
        ProductosNumerados AS
        (
            SELECT
                IdProducto,
                Precio,
                Costo,
                ROW_NUMBER() OVER
                    (ORDER BY IdProducto) AS Fila
            FROM dbo.Productos
        )

        INSERT INTO dbo.DetalleVentas
        (
            IdVenta,
            IdProducto,
            Cantidad,
            PrecioUnitario,
            CostoUnitario
        )
        SELECT
            v.IdVenta,
            p.IdProducto,

            1 + ABS(CONVERT(BIGINT,
                CHECKSUM(NEWID()))) % 5,

            p.Precio,
            p.Costo

        FROM VentasNumeradas AS v

        CROSS JOIN
        (
            VALUES (1), (2), (3), (4)
        ) AS d(NumeroDetalle)

        INNER JOIN ProductosNumerados AS p
            ON p.Fila =
            ((v.Fila * 17 + d.NumeroDetalle * 23)
                % 100) + 1

        WHERE d.NumeroDetalle <=
            1 + ((v.Fila - 1) % 4);

        IF (SELECT COUNT(*) FROM dbo.DetalleVentas) <> 25000
        BEGIN
            THROW 50004, 'Cantidad de detalles incorrecta.', 1;
        END;

        COMMIT TRANSACTION;

        PRINT 'Detalles generados correctamente';

    END
    ELSE
    BEGIN
        PRINT 'La tabla DetalleVentas ya contiene datos';
    END;

END TRY

BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    THROW;

END CATCH;
GO

-- MOSTRAR LOS PRIMEROS 20 DETALLES

SELECT TOP 20 *
FROM dbo.DetalleVentas
ORDER BY IdDetalle;

-- CONTAR DETALLES

SELECT COUNT(*) AS TotalDetalles
FROM dbo.DetalleVentas;

-- CALCULAR INDICADORES COMERCIALES

SELECT
    COUNT(DISTINCT IdVenta) AS TotalVentas,
    SUM(Cantidad) AS UnidadesVendidas,
    SUM(Subtotal) AS IngresosTotales,
    SUM(Cantidad * CostoUnitario) AS CostosTotales,
    SUM(Subtotal - Cantidad * CostoUnitario)
        AS UtilidadBruta
FROM dbo.DetalleVentas;
