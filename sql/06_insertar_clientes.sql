
-- ==========================================
-- PROYECTO: Retail SQL Analytics
-- ARCHIVO: 06_insertar_clientes.sql
-- AUTOR: Angel Pastor Nuñez
-- ==========================================

USE RetailAnalyticsDB;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Clientes)
BEGIN

    ;WITH Numeros AS
    (
        SELECT 1 AS Numero

        UNION ALL

        SELECT Numero + 1
        FROM Numeros
        WHERE Numero < 1000
    )

    INSERT INTO dbo.Clientes
    (
        Nombres,
        Apellidos,
        Ciudad,
        Correo,
        FechaRegistro,
        Estado
    )
    SELECT
        CONCAT('Cliente ', Numero),
        CONCAT('Apellido ', Numero),

        CASE Numero % 10
            WHEN 0 THEN 'Lima'
            WHEN 1 THEN 'Callao'
            WHEN 2 THEN 'Arequipa'
            WHEN 3 THEN 'Trujillo'
            WHEN 4 THEN 'Cusco'
            WHEN 5 THEN 'Piura'
            WHEN 6 THEN 'Chiclayo'
            WHEN 7 THEN 'Huancayo'
            WHEN 8 THEN 'Tacna'
            WHEN 9 THEN 'Ica'
        END,

        CONCAT('cliente', Numero, '@example.com'),

        DATEADD(DAY, Numero % 365, '20240101'),

        CASE
            WHEN Numero % 10 = 0 THEN 0
            ELSE 1
        END

    FROM Numeros
    OPTION (MAXRECURSION 0);

    PRINT 'Clientes generados correctamente';

END
ELSE
BEGIN
    PRINT 'La tabla Clientes ya contiene datos';
END;
GO

-- VERIFICAR LOS PRIMEROS 20 CLIENTES

SELECT TOP 20 *
FROM dbo.Clientes
ORDER BY IdCliente;

-- CONTAR CLIENTES

SELECT COUNT(*) AS TotalClientes
FROM dbo.Clientes;

-- CLIENTES POR CIUDAD

SELECT
    Ciudad,
    COUNT(*) AS TotalClientes
FROM dbo.Clientes
GROUP BY Ciudad
ORDER BY TotalClientes DESC, Ciudad;

-- CLIENTES POR ESTADO

SELECT
    Estado,
    COUNT(*) AS TotalClientes
FROM dbo.Clientes
GROUP BY Estado;
