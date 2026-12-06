# coderhouse-data-analytics

Proyecto integrador **RetailPro** del curso de Data Analytics de Coderhouse (comisión 91095).
Repositorio con los scripts SQL de la cursada, organizados por módulo.

**Alumno:** Julián Núñez
**Motor:** SQL Server (SQL Server Management Studio)

## Estructura

| Carpeta | Archivo | Contenido |
|---|---|---|
| `modulo-3/` | `ventas_tech_db.sql` | Creación de la base `Ventas_Tech_DB`: tablas, claves y datos de prueba |
| `modulo-4/` | `m4_consultas_negocio.sql` | Consultas de negocio con agregaciones (`GROUP BY`, `HAVING`, `WITH`, `CASE WHEN`) |
| `modulo-5/` | `m5_consultas_joins.sql` | Consultas que cruzan tablas (`INNER JOIN`, `LEFT JOIN`, `UNION ALL`) |

## Modelo de datos

```
categorias (1) ──── (N) productos (1) ──── (N) ventas (N) ──── (1) clientes
```

Tres tablas de dimensión (`categorias`, `clientes`, `productos`) y una tabla de hechos (`ventas`).

## Cómo ejecutar

1. Abrir SQL Server Management Studio y conectarse al servidor local.
2. Ejecutar **primero** `modulo-3/ventas_tech_db.sql` completo (F5). Crea la base y carga los datos. Se puede ejecutar varias veces sin errores.
3. Después ejecutar los scripts de los módulos siguientes, en orden. Cada uno empieza con `USE Ventas_Tech_DB;`, así que no hace falta elegir la base a mano.

## Resultados esperados

### Módulo 3 — `ventas_tech_db.sql`

Las consultas de validación devuelven **4, 5, 6 y 10 filas** (categorías, clientes, productos y ventas).

### Módulo 4 — `m4_consultas_negocio.sql`

| Consulta | Resultado |
|---|---|
| 1. Resumen ejecutivo mensual | 1 fila (marzo): total facturado **6444.00**, **10** pedidos, ticket promedio **644.40** |
| 2. Ranking de productos (Top 5) | Productos **1, 3, 5, 6 y 2**, en ese orden. El producto 1 lidera con **3600.00** |
| 3. Clientes recurrentes | Los **5 clientes**, todos con 2 pedidos. El cliente 1 gastó **2640.00** |
| 4. Productos vs. promedio | Promedio por producto: **1074.00**. Productos **1 y 3** "Por encima", el resto "Por debajo" |

### Módulo 5 — `m5_consultas_joins.sql`

El script agrega 2 clientes y 1 producto sin ventas para que las consultas 2 y 3 muestren resultados (no modifica el script del Módulo 3).

| Consulta | Resultado |
|---|---|
| 1. Vista base (INNER JOIN) | **10 filas** con fecha, cliente, ciudad, producto, categoría, cantidad, precio y total |
| 2. Clientes sin ventas (LEFT JOIN) | **2 clientes**: Sofía Díaz y Martín Vega |
| 3. Productos sin ventas (LEFT JOIN) | **1 producto**: Webcam HD 1080p (Accesorios, 65.00) |
| 4. Consolidado por período (UNION ALL) | Semana 1 (5 al 10 mar): **3620.00** · Semana 2 (11 al 15 mar): **2824.00** |

## Hallazgos principales

- El producto 1 (Laptop Pro 15) concentra el **56%** de la facturación.
- La categoría Computación genera el **77%** de lo facturado.
- 2 de los 7 clientes registrados todavía no compraron, y 1 de los 7 productos no tiene ventas.
