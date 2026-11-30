
-- ==========================================
-- PROYECTO: Retail SQL Analytics
-- ARCHIVO: 07_insertar_empleados.sql
-- AUTOR: Angel Pastor Nuñez
-- ==========================================

USE RetailAnalyticsDB;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Empleados)
BEGIN

    ;WITH Numeros AS
    (
        SELECT 1 AS Numero

        UNION ALL

        SELECT Numero + 1
        FROM Numeros
        WHERE Numero < 20
    )

    INSERT INTO dbo.Empleados
    (
        Nombres,
        Apellidos,
        Cargo,
        FechaContratacion,
        Salario,
        Estado
    )
    SELECT
        CONCAT('Empleado ', Numero),
        CONCAT('Apellido ', Numero),

        CASE
            WHEN Numero <= 15 THEN N'Asesor de ventas'
            WHEN Numero <= 18 THEN N'Cajero'
            ELSE N'Supervisor de ventas'
        END,

        DATEADD(DAY, Numero * 15, '20230101'),

        CASE
            WHEN Numero <= 15 THEN 1500
            WHEN Numero <= 18 THEN 1800
            ELSE 2800
        END,

        1

    FROM Numeros;

    PRINT 'Empleados generados correctamente';

END
ELSE
BEGIN
    PRINT 'La tabla Empleados ya contiene datos';
END;
GO

-- VERIFICAR EMPLEADOS

SELECT *
FROM dbo.Empleados
ORDER BY IdEmpleado;

-- CONTAR EMPLEADOS

SELECT COUNT(*) AS TotalEmpleados
FROM dbo.Empleados;

-- EMPLEADOS POR CARGO

SELECT
    Cargo,
    COUNT(*) AS TotalEmpleados,
    SUM(Salario) AS GastoSalarial
FROM dbo.Empleados
GROUP BY Cargo
ORDER BY TotalEmpleados DESC;
