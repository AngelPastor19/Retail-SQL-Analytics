
-- ==========================================
-- PROYECTO: Retail SQL Analytics
-- ARCHIVO: 05_insertar_productos.sql
-- AUTOR: Angel Pastor Nuñez
-- ==========================================

USE RetailAnalyticsDB;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Productos)
BEGIN

    INSERT INTO dbo.Productos
    (
        IdCategoria,
        NombreProducto,
        Precio,
        Costo,
        Stock,
        Estado
    )
    SELECT
        c.IdCategoria,
        CONCAT(p.NombreBase, ' Modelo ', n.Numero),
        p.PrecioBase + (n.Numero * 25),
        (p.PrecioBase + (n.Numero * 25)) * 0.70,
        20 + (n.Numero * 5),
        1
    FROM dbo.Categorias AS c

    INNER JOIN
    (
        VALUES
        (N'Computación', N'Laptop', 1800),
        (N'Periféricos', N'Teclado', 50),
        (N'Audio', N'Audifonos', 80),
        (N'Telefonía', N'Smartphone', 500),
        (N'Monitores', N'Monitor', 400),
        (N'Almacenamiento', N'Disco SSD', 120),
        (N'Redes', N'Router', 90),
        (N'Gaming', N'Control Gaming', 100),
        (N'Impresión', N'Impresora', 300),
        (N'Accesorios', N'Adaptador', 20)
    ) AS p(NombreCategoria, NombreBase, PrecioBase)
        ON c.NombreCategoria = p.NombreCategoria

    CROSS JOIN
    (
        VALUES (1),(2),(3),(4),(5),
               (6),(7),(8),(9),(10)
    ) AS n(Numero);

    PRINT 'Productos insertados correctamente';

END
ELSE
BEGIN
    PRINT 'La tabla Productos ya contiene datos';
END;
GO

-- VERIFICAR PRODUCTOS

SELECT *
FROM dbo.Productos
ORDER BY IdProducto;

-- CONTAR PRODUCTOS

SELECT COUNT(*) AS TotalProductos
FROM dbo.Productos;

-- PRODUCTOS POR CATEGORIA

SELECT
    c.NombreCategoria,
    COUNT(p.IdProducto) AS TotalProductos
FROM dbo.Categorias AS c
LEFT JOIN dbo.Productos AS p
    ON c.IdCategoria = p.IdCategoria
GROUP BY c.NombreCategoria
ORDER BY c.NombreCategoria;
