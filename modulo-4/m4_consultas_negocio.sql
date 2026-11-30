USE Ventas_Tech_DB;
GO


-- Consulta 1 — Resumen ejecutivo mensual

SELECT
    MONTH(fecha_venta)                                  AS mes,
    SUM(cantidad * precio_unitario)                     AS total_facturado,
    COUNT(*)                                            AS cantidad_pedidos,
    CAST(AVG(cantidad * precio_unitario) AS DECIMAL(10,2)) AS ticket_promedio
FROM ventas
GROUP BY MONTH(fecha_venta)
ORDER BY mes;


-- Consulta 2 — Ranking de productos

SELECT TOP 5
    id_producto,
    SUM(cantidad)                   AS unidades_vendidas,
    SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY total_facturado DESC;


-- Consulta 3 — Clientes recurrentes

SELECT
    id_cliente,
    COUNT(*)                        AS cantidad_pedidos,
    SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1
ORDER BY total_gastado DESC;


-- Consulta 4 — Productos por encima/por debajo del promedio

WITH totales_por_producto AS (
    SELECT
        id_producto,
        SUM(cantidad * precio_unitario) AS total_facturado
    FROM ventas
    GROUP BY id_producto
)
SELECT
    id_producto,
    total_facturado,
    CASE
        WHEN total_facturado > (SELECT AVG(total_facturado) FROM totales_por_producto)
            THEN 'Por encima'
        ELSE 'Por debajo'
    END AS comparacion_promedio
FROM totales_por_producto
ORDER BY total_facturado DESC;
GO


-- Hallazgos
-- 1. El producto 1 concentra el 56% de la facturación de marzo 2024 ($3.600 de $6.444).
-- 2. Solo 2 de los 6 productos (1 y 3) superan el promedio de facturación por producto ($1.074), pero juntos generan el 77% del total.
-- 3. Los 5 clientes realizaron más de un pedido, y los clientes 1 y 5 aportan el 74% de la facturación ($4.740).
