
-- ==========================================
-- PROYECTO: Retail SQL Analytics
-- ARCHIVO: 03_verificar_modelo.sql
-- AUTOR: Angel Pastor Nuñez
-- ==========================================

USE RetailAnalyticsDB;
GO

-- 1. VERIFICAR BASE DE DATOS

SELECT DB_NAME() AS BaseDatosActual;

-- 2. VERIFICAR TABLAS

SELECT name AS NombreTabla
FROM sys.tables
ORDER BY name;

-- 3. VERIFICAR RELACIONES

SELECT
    fk.name AS NombreRelacion,
    OBJECT_NAME(fk.parent_object_id) AS TablaOrigen,
    OBJECT_NAME(fk.referenced_object_id) AS TablaReferencia
FROM sys.foreign_keys AS fk
ORDER BY TablaOrigen;

-- 4. CONTAR TABLAS Y RELACIONES

SELECT COUNT(*) AS TotalTablas
FROM sys.tables;

SELECT COUNT(*) AS TotalRelaciones
FROM sys.foreign_keys;
