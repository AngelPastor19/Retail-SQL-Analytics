
-- ==========================================
-- PROYECTO: Retail SQL Analytics
-- ARCHIVO: 04_insertar_categorias.sql
-- AUTOR: Angel Pastor Nuñez
-- ==========================================

USE RetailAnalyticsDB;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Categorias)
BEGIN

    INSERT INTO dbo.Categorias
        (NombreCategoria, Descripcion)
    VALUES
    (N'Computación', N'Laptops y computadoras'),
    (N'Periféricos', N'Teclados y dispositivos de entrada'),
    (N'Audio', N'Audífonos y parlantes'),
    (N'Telefonía', N'Celulares y smartphones'),
    (N'Monitores', N'Pantallas y monitores'),
    (N'Almacenamiento', N'Discos duros y unidades SSD'),
    (N'Redes', N'Routers y equipos de conectividad'),
    (N'Gaming', N'Productos para videojuegos'),
    (N'Impresión', N'Impresoras y suministros'),
    (N'Accesorios', N'Accesorios tecnológicos');

    PRINT 'Categorias insertadas correctamente';

END
ELSE
BEGIN
    PRINT 'La tabla Categorias ya contiene datos';
END;
GO

-- VERIFICAR LOS REGISTROS

SELECT *
FROM dbo.Categorias
ORDER BY IdCategoria;

SELECT COUNT(*) AS TotalCategorias
FROM dbo.Categorias;
