-- Realizar ventas
-- 1. Creamos una orden para Benjamin (customer_id 1)
INSERT INTO orders (customer_id, total_amount) VALUES (1, 30000); 

-- 2. Agregamos los productos a la orden de Benjamin (2 Tortas Tres Leches)
INSERT INTO order_items (order_id, product_id, quantity, unit_price) 
VALUES (1, 1, 2, 15000);

-- 3. Creamos una orden para Maria (customer_id 2)
INSERT INTO orders (customer_id, total_amount) VALUES (2, 14500);

-- 4. Maria compró 1 Kuchen de Nuez y 1 Caja de Galletas
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES 
(2, 4, 1, 10000),
(2, 7, 1, 4500);



--CONSULTAS
1. Búsqueda de productos por nombre

SELECT * FROM products 
WHERE name ILIKE '%Torta%'; 

2. Top 3 productos más vendidos

SELECT p.name, SUM(oi.quantity) as total_vendido
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.name
ORDER BY total_vendido DESC
LIMIT 3;

3.Ventas totales por categoría:

SELECT c.name, SUM(oi.quantity * oi.unit_price) as recaudacion
FROM categories c
JOIN products p ON c.category_id = p.category_id
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY c.name;

4. Stock bajo (Productos con menos de 10 unidades):

SELECT name, stock 
FROM products 
WHERE stock < 10;

5. Clientes frecuentes (Que han hecho al menos 1 orden):

SELECT c.name, COUNT(o.order_id) as total_pedidos
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name
HAVING COUNT(o.order_id) >= 1;


--Transacción de Venta (Crear Orden + Descontar Stock)

BEGIN; -- Iniciamos la transacción

-- 1. Insertamos la cabecera de la orden
INSERT INTO orders (customer_id, total_amount, order_date) 
VALUES (3, 18000, CURRENT_TIMESTAMP);

-- 2. Insertamos el detalle (usamos currval para obtener el ID de la orden que acabamos de crear)
INSERT INTO order_items (order_id, product_id, quantity, unit_price)
VALUES (currval('orders_order_id_seq'), 2, 1, 18000);

-- 3. DESCONTAMOS EL STOCK
UPDATE products 
SET stock = stock - 1 
WHERE product_id = 2;

-- 4. Verificamos que todo esté bien. 
-- Si algo fallara aquí, escribiríamos ROLLBACK;
-- Como todo está correcto, confirmamos:
COMMIT;