USE w3schools;

-- 1) Obtener el nombre del cliente y la fecha de sus pedidos.
SELECT c.customer_name, o.order_date
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id;

-- 2) Mostrar todos los clientes y, si tienen, los pedidos asociados.
SELECT c.customer_name, o.order_id, o.order_date, o.status
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
ORDER BY c.customer_name, o.order_date;

-- 3) Mostrar todas las órdenes y los clientes, si es que tienen.
SELECT o.order_id, o.order_date, o.status, c.customer_name
FROM orders o
LEFT JOIN customers c ON c.customer_id = o.customer_id
ORDER BY o.order_id;

-- 4) Obtener el número total de pedidos por cada cliente.
SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_orders DESC;

-- 5) Mostrar clientes que tienen más de 5 pedidos.
SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 5;

-- 6) Mostrar el total de pedidos por cliente para pedidos con estado 'Shipped'.
SELECT c.customer_id, c.customer_name, COUNT(*) AS shipped_orders
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
WHERE o.status = 'Shipped'
GROUP BY c.customer_id, c.customer_name
ORDER BY shipped_orders DESC;

-- 7) Mostrar clientes con más de 3 pedidos que están en estado 'Pending'.
SELECT c.customer_id, c.customer_name, COUNT(*) AS pending_orders
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
WHERE o.status = 'Pending'
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(*) > 3;

-- 8) Mostrar los clientes que han realizado pedidos en 2024.
SELECT DISTINCT c.customer_id, c.customer_name
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
WHERE YEAR(o.order_date) = 2024
ORDER BY c.customer_name;

-- 9) Mostrar las órdenes de los clientes que viven en países específicos.
SELECT o.order_id, o.order_date, o.status, c.customer_name, c.country
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
WHERE c.country IN ('Spain','Germany','Mexico')
ORDER BY o.order_date;

-- 10) Mostrar los clientes cuyos nombres comienzan con 'J'.
-- Empresas cuyo nombre empieza por 'J' (probablemente 0 filas)
SELECT customer_id, customer_name
FROM customers
WHERE customer_name LIKE 'J%';
-- Comprobación:
SELECT COUNT(*) AS empresas_J
FROM customers
WHERE customer_name LIKE 'J%';

-- 11) Mostrar las órdenes realizadas entre el 1 de febrero de 2024 y el 30 de abril de 2024.
SELECT *
FROM orders
WHERE order_date BETWEEN '2024-02-01' AND '2024-04-30'
ORDER BY order_date;

-- 12) Mostrar las órdenes con estado 'Pending' o 'Cancelled'.
SELECT *
FROM orders
WHERE status IN ('Pending','Cancelled')
ORDER BY order_date;

-- 13) Mostrar los pedidos realizados por clientes de 'Madrid' con estado 'Shipped'.

SELECT o.*
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
WHERE c.country = 'Spain' AND o.status = 'Shipped';

-- 14) Mostrar todos los clientes y sus pedidos, incluyendo aquellos que no tienen pedidos en 2024.
SELECT c.customer_name, o.order_id, o.order_date, o.status
FROM customers c
LEFT JOIN orders o
  ON o.customer_id = c.customer_id
 AND YEAR(o.order_date) = 2024
ORDER BY c.customer_name, o.order_date;

-- 15) Mostrar los clientes que tienen más de 3 pedidos.
SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 3;

-- 16) Mostrar los clientes que tienen más de 5 pedidos en estado 'Shipped'.
SELECT c.customer_id, c.customer_name, COUNT(*) AS shipped_orders
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
WHERE o.status = 'Shipped'
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(*) > 5;

-- 17) Mostrar el número de pedidos por cliente y estado.
SELECT c.customer_id, c.customer_name, o.status, COUNT(*) AS num_orders
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name, o.status
ORDER BY c.customer_name, o.status;

-- 18) Mostrar el nombre del cliente y un mensaje dependiendo del estado de sus pedidos.
SELECT c.customer_name,
       o.order_id,
       o.status,
       CASE o.status
         WHEN 'Pending'   THEN 'Pedido recibido: en proceso'
         WHEN 'Shipped'   THEN 'Pedido enviado al cliente'
         WHEN 'Cancelled' THEN 'Pedido cancelado'
       END AS mensaje
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
ORDER BY c.customer_name, o.order_id;
