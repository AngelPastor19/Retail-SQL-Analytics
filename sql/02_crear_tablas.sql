
-- ==========================================
-- PROYECTO: Retail SQL Analytics
-- ARCHIVO: 02_crear_tablas.sql
-- AUTOR: Angel Pastor Nuñez
-- ==========================================

USE RetailAnalyticsDB;
GO

-- 01. TABLA CLIENTES

CREATE TABLE dbo.Clientes (
    IdCliente INT IDENTITY(1,1) PRIMARY KEY,
    Nombres NVARCHAR(80) NOT NULL,
    Apellidos NVARCHAR(80) NOT NULL,
    Ciudad NVARCHAR(50) NOT NULL,
    Correo NVARCHAR(120) UNIQUE NOT NULL,
    FechaRegistro DATE NOT NULL DEFAULT CAST(GETDATE() AS DATE),
    Estado BIT NOT NULL DEFAULT 1
);
GO

-- 02. TABLA CATEGORIAS

CREATE TABLE dbo.Categorias (
    IdCategoria INT IDENTITY(1,1) PRIMARY KEY,
    NombreCategoria NVARCHAR(80) NOT NULL UNIQUE,
    Descripcion NVARCHAR(200)
);
GO

-- 03. TABLA PRODUCTOS

CREATE TABLE dbo.Productos (
    IdProducto INT IDENTITY(1,1) PRIMARY KEY,
    IdCategoria INT NOT NULL,
    NombreProducto NVARCHAR(120) NOT NULL,
    Precio DECIMAL(10,2) NOT NULL CHECK (Precio > 0),
    Costo DECIMAL(10,2) NOT NULL CHECK (Costo >= 0),
    Stock INT NOT NULL DEFAULT 0 CHECK (Stock >= 0),
    Estado BIT NOT NULL DEFAULT 1,

    CONSTRAINT FK_Productos_Categorias
        FOREIGN KEY (IdCategoria)
        REFERENCES dbo.Categorias(IdCategoria)
);
GO

-- 04. TABLA EMPLEADOS

CREATE TABLE dbo.Empleados (
    IdEmpleado INT IDENTITY(1,1) PRIMARY KEY,
    Nombres NVARCHAR(80) NOT NULL,
    Apellidos NVARCHAR(80) NOT NULL,
    Cargo NVARCHAR(60) NOT NULL,
    FechaContratacion DATE NOT NULL,
    Salario DECIMAL(10,2) NOT NULL CHECK (Salario > 0),
    Estado BIT NOT NULL DEFAULT 1
);
GO

-- 05. TABLA VENTAS

CREATE TABLE dbo.Ventas (
    IdVenta INT IDENTITY(1,1) PRIMARY KEY,
    IdCliente INT NOT NULL,
    IdEmpleado INT NOT NULL,
    FechaVenta DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    MetodoPago NVARCHAR(30) NOT NULL,

    CONSTRAINT FK_Ventas_Clientes
        FOREIGN KEY (IdCliente)
        REFERENCES dbo.Clientes(IdCliente),

    CONSTRAINT FK_Ventas_Empleados
        FOREIGN KEY (IdEmpleado)
        REFERENCES dbo.Empleados(IdEmpleado)
);
GO

-- 06. TABLA DETALLEVENTAS

CREATE TABLE dbo.DetalleVentas (
    IdDetalle INT IDENTITY(1,1) PRIMARY KEY,
    IdVenta INT NOT NULL,
    IdProducto INT NOT NULL,
    Cantidad INT NOT NULL CHECK (Cantidad > 0),
    PrecioUnitario DECIMAL(10,2) NOT NULL
        CHECK (PrecioUnitario > 0),
    CostoUnitario DECIMAL(10,2) NOT NULL
        CHECK (CostoUnitario >= 0),

    Subtotal AS (Cantidad * PrecioUnitario) PERSISTED,

    CONSTRAINT FK_DetalleVentas_Ventas
        FOREIGN KEY (IdVenta)
        REFERENCES dbo.Ventas(IdVenta),

    CONSTRAINT FK_DetalleVentas_Productos
        FOREIGN KEY (IdProducto)
        REFERENCES dbo.Productos(IdProducto)
);
GO
