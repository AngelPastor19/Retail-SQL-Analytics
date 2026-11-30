
-- ==========================================
-- PROYECTO: Retail SQL Analytics
-- ARCHIVO: 01_crear_base_datos.sql
-- AUTOR: Angel Pastor Nuñez
-- ==========================================

USE master;
GO

IF DB_ID('RetailAnalyticsDB') IS NULL
BEGIN
    CREATE DATABASE RetailAnalyticsDB;
    PRINT 'Base de datos creada correctamente';
END
ELSE
BEGIN
    PRINT 'La base de datos ya existe';
END;
GO

USE RetailAnalyticsDB;
GO

SELECT DB_NAME() AS BaseDatosActual;
