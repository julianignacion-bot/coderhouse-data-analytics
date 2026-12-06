USE Ventas_Tech_DB;
GO


-- Datos adicionales: clientes y producto sin ventas para las consultas 2 y 3

IF NOT EXISTS (SELECT 1 FROM clientes WHERE id_cliente = 6)
    INSERT INTO clientes (id_cliente, nombre, email, ciudad, fecha_registro) VALUES
      (6, 'Sofía Díaz',  'sofia@mail.com',  'La Plata', '2024-03-20'),
      (7, 'Martín Vega', 'martin@mail.com', 'Salta',    '2024-03-25');

IF NOT EXISTS (SELECT 1 FROM productos WHERE id_producto = 7)
    INSERT INTO productos (id_producto, nombre_producto, id_categoria, precio, stock, activo) VALUES
      (7, 'Webcam HD 1080p', 2, 65.00, 25, 1);
GO


-- Consulta 1: Vista base del proyecto (INNER JOIN)
-- Propósito: reunir en una sola fila cada venta con su cliente, ciudad, producto y categoría, como fuente de datos para Power BI.
SELECT
    v.fecha_venta,
    c.nombre                          AS cliente,
    c.ciudad,
    p.nombre_producto                 AS producto,
    cat.nombre_categoria              AS categoria,
    v.cantidad,
    v.precio_unitario,
    v.cantidad * v.precio_unitario    AS total_venta
FROM ventas v
INNER JOIN clientes   c   ON v.id_cliente   = c.id_cliente
INNER JOIN productos  p   ON v.id_producto  = p.id_producto
INNER JOIN categorias cat ON p.id_categoria = cat.id_categoria
ORDER BY v.fecha_venta;
-- Hallazgo: la categoría Computación (Laptop Pro 15 y Monitor 4K 27) genera el 77% de la facturación ($4.950 de $6.444) con solo 4 de las 10 ventas.


-- Consulta 2: Clientes sin ventas (LEFT JOIN)
-- Propósito: detectar clientes registrados que nunca compraron, para que CRM los contacte.
SELECT
    c.nombre,
    c.email,
    c.fecha_registro
FROM clientes c
LEFT JOIN ventas v ON c.id_cliente = v.id_cliente
WHERE v.id_venta IS NULL;
-- Hallazgo: 2 de los 7 clientes registrados nunca compraron; ambos se registraron después de la última venta (15/03), así que CRM debería enviarles una campaña de bienvenida.


-- Consulta 3: Productos sin ventas (LEFT JOIN)
-- Propósito: identificar artículos del catálogo sin movimiento, para que el área de producto decida qué hacer con ellos.
SELECT
    p.nombre_producto,
    cat.nombre_categoria AS categoria,
    p.precio
FROM productos p
INNER JOIN categorias cat ON p.id_categoria = cat.id_categoria
LEFT JOIN ventas v        ON p.id_producto  = v.id_producto
WHERE v.id_venta IS NULL;
-- Hallazgo: 1 de los 7 productos (Webcam HD 1080p, Accesorios, $65) no registra ventas y tiene 25 unidades en stock; producto debería promocionarlo o evaluar retirarlo del catálogo.


-- Consulta 4: Consolidado por período (UNION ALL)
-- Propósito: comparar la facturación de la primera y la segunda semana de ventas de marzo 2024.
SELECT
    canal,
    SUM(total) AS total_canal
FROM (
    SELECT fecha_venta, cantidad * precio_unitario AS total, 'Semana 1 (5 al 10 mar)' AS canal
    FROM ventas
    WHERE fecha_venta <= '2024-03-10'
    UNION ALL
    SELECT fecha_venta, cantidad * precio_unitario AS total, 'Semana 2 (11 al 15 mar)' AS canal
    FROM ventas
    WHERE fecha_venta > '2024-03-10'
) AS consolidado
GROUP BY canal
ORDER BY canal;
-- Hallazgo: la primera semana facturó $3.620 contra $2.824 de la segunda (28% más), impulsada por la venta de 2 Laptop Pro 15 del 05/03.
GO
