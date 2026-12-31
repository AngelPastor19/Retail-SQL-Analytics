
# Retail SQL Analytics

![SQL Server](https://img.shields.io/badge/SQL%20Server-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![DAX](https://img.shields.io/badge/DAX-0078D4?style=for-the-badge)
![T-SQL](https://img.shields.io/badge/T--SQL-1E293B?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Completed-success?style=for-the-badge)

## ¿Cuánto gasta un cliente por compra?

En la [captura del panel](powerbi/dashboard.png), el ticket promedio es **S/ 3 704,18**. La tienda simulada registra S/ 37 041 820 en ingresos. El resultado cambia según qué se cuente en el denominador.

| Si divido los ingresos entre… | Obtengo | Qué mide |
|---|---:|---|
| 10 000 ventas distintas | S/ 3 704,18 | Importe por compra |
| 25 000 líneas de detalle | S/ 1 481,67 | Importe por línea |

Usar el segundo valor como ticket promedio lo subestimaría en **60 %**. Una compra con cuatro productos aporta cuatro líneas, pero cuenta como una sola venta.

<details>
<summary>Comprobar ambos promedios en SQL Server</summary>

Ejecuta esta consulta en RetailAnalyticsDB después de crear la [vista de ventas](sql/14_vistas.sql). Los importes pueden variar al regenerar los datos sintéticos.

    SELECT COUNT(DISTINCT IdVenta) AS Ventas,
           COUNT(*) AS Lineas,
           CAST(SUM(Ingresos) / NULLIF(COUNT(DISTINCT IdVenta), 0) AS decimal(18,2)) AS TicketPromedio,
           CAST(SUM(Ingresos) / NULLIF(COUNT(*), 0) AS decimal(18,2)) AS ImportePorLinea
    FROM dbo.vw_VentasCompletas;

[Indicadores en SQL](sql/18_kpis_comerciales.sql) · [Medidas en Power BI](powerbi/medidas_dax.md)

</details>

**Límite del análisis.** El generador fija el costo en el 70 % del precio. El ranking de utilidad refleja qué productos generan más ingresos. Para comparar márgenes entre productos necesitaría costos que varíen de forma independiente.

## Descripción del proyecto

Retail SQL Analytics es un proyecto de análisis de datos y Business Intelligence que simula las operaciones comerciales de una empresa peruana del sector retail.

El proyecto integra una base de datos relacional en Microsoft SQL Server con un dashboard interactivo desarrollado en Power BI, permitiendo analizar indicadores de ventas, costos, rentabilidad, clientes, productos y distribución geográfica.

Se utilizan datos sintéticos para representar un escenario comercial durante el periodo comprendido entre enero de 2025 y noviembre de 2026.

## Dashboard comercial

![Retail SQL Analytics Dashboard](powerbi/dashboard.png)

## Objetivos

- Diseñar e implementar una base de datos relacional.
- Generar y validar datos comerciales sintéticos.
- Desarrollar consultas analíticas utilizando T-SQL.
- Implementar vistas y procedimientos almacenados.
- Evaluar el rendimiento de consultas mediante índices.
- Integrar SQL Server con Power BI.
- Construir indicadores comerciales mediante DAX.
- Facilitar el análisis de información mediante filtros interactivos.

## Tecnologías utilizadas

| Tecnología | Aplicación |
|---|---|
| Microsoft SQL Server | Almacenamiento y procesamiento de datos |
| SQL Server Management Studio | Administración de bases de datos |
| T-SQL | Consultas, vistas, procedimientos e índices |
| Power BI Desktop | Visualización y análisis de datos |
| DAX | Medidas y columnas calculadas |
| Visual Studio Code | Organización y documentación |
| Git | Control de versiones |
| GitHub | Repositorio del proyecto |

## Arquitectura del proyecto

```mermaid
flowchart TD
    A[Generación de datos sintéticos] --> B[SQL Server]
    B --> C[Base de datos RetailAnalyticsDB]
    C --> D[Tablas y relaciones]
    D --> E[Consultas T-SQL]
    D --> F[Vistas SQL]
    D --> G[Procedimientos almacenados]
    D --> H[Índices y optimización]
    F --> I[Power BI Desktop]
    I --> J[Medidas DAX]
    J --> K[Dashboard comercial]
    K --> L[Análisis de indicadores]
```

## Modelo de base de datos

Base de datos: `RetailAnalyticsDB`

El modelo está compuesto por seis tablas relacionadas mediante claves primarias y foráneas.

```mermaid
erDiagram
    CATEGORIAS ||--o{ PRODUCTOS : clasifica
    PRODUCTOS ||--o{ DETALLEVENTAS : contiene
    CLIENTES ||--o{ VENTAS : realiza
    EMPLEADOS ||--o{ VENTAS : registra
    VENTAS ||--o{ DETALLEVENTAS : incluye
```

### Volumen de datos

| Tabla | Registros |
|---|---:|
| Categorias | 10 |
| Productos | 100 |
| Clientes | 1,000 |
| Empleados | 20 |
| Ventas | 10,000 |
| DetalleVentas | 25,000 |
| **Total** | **36,130** |

## Desarrollo SQL Server

El proyecto incluye 18 scripts SQL organizados en orden de ejecución.

| Script | Descripción |
|---|---|
| 01 | Creación de la base de datos |
| 02 | Creación de tablas y relaciones |
| 03 | Verificación del modelo relacional |
| 04 | Inserción de categorías |
| 05 | Inserción de productos |
| 06 | Inserción de clientes |
| 07 | Inserción de empleados |
| 08 | Generación de ventas |
| 09 | Generación de detalles de ventas |
| 10 | Validación de calidad de datos |
| 11 | Consultas básicas |
| 12 | Consultas intermedias |
| 13 | Consultas avanzadas |
| 14 | Creación de vistas |
| 15 | Procedimientos almacenados |
| 16 | Creación de índices |
| 17 | Pruebas de rendimiento |
| 18 | Indicadores comerciales |

### Consultas analíticas

Se desarrollaron 30 consultas SQL de dificultad progresiva, aplicando conceptos de selección, filtrado, agregación, agrupación y combinación de datos para resolver necesidades de análisis comercial.

### Vistas SQL

Se implementaron cinco vistas para facilitar el acceso y análisis de la información.

| Vista | Descripción |
|---|---|
| vw_VentasCompletas | Consolidación de información comercial |
| vw_ResumenCategorias | Indicadores por categoría |
| vw_VentasMensuales | Evolución temporal de ventas |
| vw_ResumenClientes | Análisis de clientes |
| vw_RendimientoEmpleados | Indicadores por empleado |

La vista `dbo.vw_VentasCompletas` constituye la fuente principal del dashboard de Power BI.

### Procedimientos almacenados

| Procedimiento | Funcionalidad |
|---|---|
| usp_ResumenGeneral | Resumen de indicadores comerciales |
| usp_VentasPorPeriodo | Consulta de ventas por fechas |
| usp_TopProductos | Clasificación de productos |
| usp_ClientesPorCiudad | Consulta de clientes por ciudad |
| usp_RendimientoEmpleado | Evaluación comercial por empleado |

## Calidad de datos

Se realizaron controles para identificar:

- Registros duplicados.
- Cantidades y precios inválidos.
- Ventas sin detalles asociados.
- Correos electrónicos duplicados.
- Inconsistencias en subtotales.
- Inconsistencias en fechas de ventas.
- Problemas de integridad referencial.

## Optimización y rendimiento

Se implementaron seis índices no agrupados para evaluar alternativas de acceso a los datos.

Se realizó una prueba controlada comparando un escaneo y una búsqueda mediante índice para una consulta de ventas por cliente.

### Resultados de la prueba

| Métrica | Escaneo | Búsqueda por índice |
|---|---:|---:|
| Lecturas lógicas | 69 | 22 |
| Lecturas físicas | 0 | 0 |
| Registros retornados | 10 | 10 |

**Reducción de lecturas lógicas: 68.12%.**

Este resultado corresponde a una consulta específica bajo condiciones controladas. No implica una mejora equivalente en el tiempo de ejecución ni en todas las consultas de la base de datos.

### Estadísticas de ejecución

![Estadísticas de rendimiento](docs/rendimiento_estadisticas.png)

### Plan de ejecución

![Plan de ejecución](docs/rendimiento_plan_ejecucion.png)

## Indicadores comerciales

El dashboard presenta ocho indicadores principales desarrollados mediante DAX.

| Indicador | Resultado |
|---|---:|
| Ingresos totales | S/ 37,041,820.00 |
| Costos totales | S/ 25,929,274.00 |
| Utilidad bruta | S/ 11,112,546.00 |
| Total ventas | 10,000 |
| Clientes compradores | 1,000 |
| Unidades vendidas | 74,770 |
| Ticket promedio | S/ 3,704.18 |
| Margen bruto | 30.00% |

## Principales hallazgos comerciales

### Categoría con mayores ingresos

Computación registra aproximadamente S/ 15.61 millones en ingresos y representa el 42.13% de los ingresos totales.

### Ciudad con mayores ingresos

Cusco registra aproximadamente S/ 4.46 millones en ingresos.

### Producto con mayor utilidad bruta

Laptop Modelo 9 genera aproximadamente S/ 730.82 mil de utilidad bruta.

### Método de pago con mayores ingresos

Yape registra aproximadamente S/ 7.69 millones en ingresos, equivalente al 20.76% del total.

### Rentabilidad

El margen bruto general es del 30%, determinado por las reglas utilizadas para generar los costos de los productos sintéticos.

Estos hallazgos corresponden exclusivamente al conjunto de datos simulado.

## Análisis por periodo

### Año 2025

![Dashboard 2025](powerbi/dashboard_2025.png)

### Año 2026

![Dashboard 2026](powerbi/dashboard_2026.png)

El periodo 2026 contiene datos hasta noviembre, por lo que no corresponde a un año comercial completo.

## Filtros interactivos

El dashboard permite combinar tres segmentadores:

- Año de venta.
- Ciudad.
- Categoría de producto.

Los indicadores y gráficos se actualizan dinámicamente según el contexto de filtros seleccionado.

![Dashboard con filtros](powerbi/dashboard_filtered.png)

## Documentación DAX

El proyecto incluye ocho medidas DAX y dos columnas calculadas.

La documentación técnica completa está disponible en:

[Consultar documentación de medidas DAX](powerbi/medidas_dax.md)

## Estructura del repositorio

```text
Retail_SQL_Analytics/
|
|-- docs/
|   |-- rendimiento_estadisticas.png
|   |-- rendimiento_plan_ejecucion.png
|
|-- powerbi/
|   |-- Retail_SQL_Analytics.pbix
|   |-- dashboard.png
|   |-- dashboard_2025.png
|   |-- dashboard_2026.png
|   |-- dashboard_filtered.png
|   |-- medidas_dax.md
|
|-- sql/
|   |-- 01_crear_base_datos.sql
|   |-- 02_crear_tablas.sql
|   |-- 03_verificar_modelo.sql
|   |-- ...
|   |-- 18_kpis_comerciales.sql
|
|-- README.md
```

## Instrucciones de ejecución

### Requisitos

- Microsoft SQL Server.
- SQL Server Management Studio.
- Microsoft Power BI Desktop.

### 1. Descargar el repositorio

Descargar los archivos del proyecto mediante GitHub o utilizar la opción Download ZIP.

### 2. Configurar SQL Server

Abrir SQL Server Management Studio y conectarse a una instancia local.

### 3. Crear la base de datos

Ejecutar los scripts SQL siguiendo su numeración, desde el archivo 01 hasta el 18.

Utilizar una base de datos de prueba y revisar los scripts antes de ejecutarlos. Evitar repetir los scripts de inserción sobre una base previamente poblada.

### 4. Validar los datos

Ejecutar las consultas de validación y comprobar los indicadores comerciales generados.

### 5. Abrir Power BI

Abrir el archivo:

`powerbi/Retail_SQL_Analytics.pbix`

### 6. Configurar la conexión

Modificar la configuración del origen de datos de Power BI para utilizar la instancia local de SQL Server correspondiente.

Base de datos:

`RetailAnalyticsDB`

Vista principal:

`dbo.vw_VentasCompletas`

### 7. Actualizar y explorar

Actualizar el modelo de datos y utilizar los segmentadores para explorar los indicadores comerciales.

Los resultados pueden variar al regenerar los datos si se utilizan valores aleatorios durante la inserción.

## Competencias técnicas aplicadas

- Modelado de bases de datos relacionales.
- Integridad referencial.
- Programación T-SQL.
- Consultas analíticas.
- Validación y calidad de datos.
- Vistas y procedimientos almacenados.
- Indexación y análisis de planes de ejecución.
- Integración SQL Server con Power BI.
- Desarrollo de medidas DAX.
- Visualización de datos.
- Business Intelligence.
- Documentación técnica.

## Mejoras futuras

- Implementación de un modelo dimensional en estrella.
- Creación de una tabla calendario independiente.
- Automatización de procesos ETL mediante Python.
- Implementación de pipelines de datos en la nube.
- Incorporación de pruebas automatizadas de calidad de datos.

## Consideraciones

Este proyecto fue desarrollado con fines educativos y de portafolio profesional.

Los datos comerciales utilizados son sintéticos y no representan información confidencial de ninguna empresa real.


## Autor

**Angel Briani Pastor Nuñez**

Estudiante de Ingeniería de Sistemas de la Universidad César Vallejo.

Actualmente fortaleciendo mis competencias en bases de datos, análisis de datos y Business Intelligence mediante el desarrollo de proyectos prácticos.

### Áreas de interés profesional

- SQL Server y T-SQL.
- Análisis de datos.
- Business Intelligence.
- Power BI.
- Gestión de bases de datos.

[Perfil de GitHub](https://github.com/AngelPastor19)

