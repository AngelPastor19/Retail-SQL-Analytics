
-- ==========================================
-- PROYECTO: Retail SQL Analytics
-- ARCHIVO: 13_consultas_avanzadas.sql
-- AUTOR: Angel Pastor Nuñez
-- ==========================================

USE RetailAnalyticsDB;
GO

-- CONSULTA 21: Productos con precio superior al promedio

SELECT
    NombreProducto,
    Precio
FROM dbo.Productos
WHERE Precio > (
    SELECT AVG(Precio)
    FROM dbo.Productos
)
ORDER BY Precio DESC;


-- CONSULTA 22: Clientes con compras superiores al promedio

;WITH ComprasClientes AS
(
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
)

SELECT *
FROM ComprasClientes
WHERE TotalComprado > (
    SELECT AVG(TotalComprado)
    FROM ComprasClientes
)
ORDER BY TotalComprado DESC;


-- CONSULTA 23: Numeracion de productos por precio

SELECT
    NombreProducto,
    Precio,
    ROW_NUMBER() OVER (
        ORDER BY Precio DESC, IdProducto
    ) AS NumeroFila
FROM dbo.Productos
ORDER BY NumeroFila;


-- CONSULTA 24: Comparacion de rankings

SELECT
    NombreProducto,
    Precio,
    ROW_NUMBER() OVER (
        ORDER BY Precio DESC, IdProducto
    ) AS NumeroFila,
    RANK() OVER (
        ORDER BY Precio DESC
    ) AS Ranking,
    DENSE_RANK() OVER (
        ORDER BY Precio DESC
    ) AS RankingDenso
FROM dbo.Productos
ORDER BY NumeroFila;


-- CONSULTA 25: Ranking de empleados por ingresos

;WITH IngresosEmpleados AS
(
    SELECT
        e.IdEmpleado,
        e.Nombres,
        SUM(d.Subtotal) AS Ingresos
    FROM dbo.Empleados AS e
    INNER JOIN dbo.Ventas AS v
        ON e.IdEmpleado = v.IdEmpleado
    INNER JOIN dbo.DetalleVentas AS d
        ON v.IdVenta = d.IdVenta
    GROUP BY e.IdEmpleado, e.Nombres
)

SELECT
    *,
    DENSE_RANK() OVER (
        ORDER BY Ingresos DESC
    ) AS Ranking
FROM IngresosEmpleados
ORDER BY Ranking, IdEmpleado;


-- CONSULTA 26: Ranking de productos por categoria

SELECT
    c.NombreCategoria,
    p.NombreProducto,
    p.Precio,
    ROW_NUMBER() OVER (
        PARTITION BY c.IdCategoria
        ORDER BY p.Precio DESC, p.IdProducto
    ) AS Posicion
FROM dbo.Productos AS p
INNER JOIN dbo.Categorias AS c
    ON p.IdCategoria = c.IdCategoria
ORDER BY c.NombreCategoria, Posicion;


-- CONSULTA 27: TOP 3 productos por categoria

;WITH RankingProductos AS
(
    SELECT
        c.NombreCategoria,
        p.NombreProducto,
        p.Precio,
        ROW_NUMBER() OVER (
            PARTITION BY c.IdCategoria
            ORDER BY p.Precio DESC, p.IdProducto
        ) AS Posicion
    FROM dbo.Productos AS p
    INNER JOIN dbo.Categorias AS c
        ON p.IdCategoria = c.IdCategoria
)

SELECT *
FROM RankingProductos
WHERE Posicion <= 3
ORDER BY NombreCategoria, Posicion;


-- CONSULTA 28: Ingresos mensuales

SELECT
    YEAR(v.FechaVenta) AS Anio,
    MONTH(v.FechaVenta) AS Mes,
    SUM(d.Subtotal) AS Ingresos
FROM dbo.Ventas AS v
INNER JOIN dbo.DetalleVentas AS d
    ON v.IdVenta = d.IdVenta
GROUP BY
    YEAR(v.FechaVenta),
    MONTH(v.FechaVenta)
ORDER BY Anio, Mes;


-- CONSULTA 29: Ingresos acumulados por mes

;WITH VentasMensuales AS
(
    SELECT
        YEAR(v.FechaVenta) AS Anio,
        MONTH(v.FechaVenta) AS Mes,
        SUM(d.Subtotal) AS Ingresos
    FROM dbo.Ventas AS v
    INNER JOIN dbo.DetalleVentas AS d
        ON v.IdVenta = d.IdVenta
    GROUP BY
        YEAR(v.FechaVenta),
        MONTH(v.FechaVenta)
)

SELECT
    Anio,
    Mes,
    Ingresos,
    SUM(Ingresos) OVER (
        ORDER BY Anio, Mes
        ROWS UNBOUNDED PRECEDING
    ) AS IngresosAcumulados
FROM VentasMensuales
ORDER BY Anio, Mes;


-- CONSULTA 30: Comparacion con el mes anterior

;WITH VentasMensuales AS
(
    SELECT
        YEAR(v.FechaVenta) AS Anio,
        MONTH(v.FechaVenta) AS Mes,
        SUM(d.Subtotal) AS Ingresos
    FROM dbo.Ventas AS v
    INNER JOIN dbo.DetalleVentas AS d
        ON v.IdVenta = d.IdVenta
    GROUP BY
        YEAR(v.FechaVenta),
        MONTH(v.FechaVenta)
),
Comparacion AS
(
    SELECT
        Anio,
        Mes,
        Ingresos,
        LAG(Ingresos) OVER (
            ORDER BY Anio, Mes
        ) AS IngresosMesAnterior
    FROM VentasMensuales
)

SELECT
    *,
    Ingresos - IngresosMesAnterior
        AS Diferencia,
    CAST(
        (Ingresos - IngresosMesAnterior) * 100.0
        / NULLIF(IngresosMesAnterior, 0)
        AS DECIMAL(10,2)
    ) AS VariacionPorcentual
FROM Comparacion
ORDER BY Anio, Mes;
