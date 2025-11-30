SELECT count(*) FROM 
	order_details INNER JOIN orders ON order_details.order_id = orders.id
	INNER JOIN products ON order_details.product_id = products.id
    INNER JOIN categories ON products.category_id = categories.id
    INNER JOIN customers ON orders.customer_id = customers.id
    INNER JOIN employees ON orders.employee_id = employees.employee_id
    INNER JOIN suppliers ON products.supplier_id = suppliers.id
    INNER JOIN shippers ON orders.shipper_id = shippers.id;

SELECT count(*) FROM 
	order_details RIGHT JOIN orders ON order_details.order_id = orders.id
	RIGHT JOIN products ON order_details.product_id = products.id
    LEFT JOIN categories ON products.category_id = categories.id
    RIGHT JOIN customers ON orders.customer_id = customers.id
    RIGHT JOIN employees ON orders.employee_id = employees.employee_id
    LEFT JOIN suppliers ON products.supplier_id = suppliers.id
    INNER JOIN shippers ON orders.shipper_id = shippers.id;
    
SELECT * FROM 
	order_details INNER JOIN orders ON order_details.order_id = orders.id
	INNER JOIN products ON order_details.product_id = products.id
    INNER JOIN categories ON products.category_id = categories.id
    INNER JOIN customers ON orders.customer_id = customers.id
    INNER JOIN employees ON orders.employee_id = employees.employee_id
    INNER JOIN suppliers ON products.supplier_id = suppliers.id
    INNER JOIN shippers ON orders.shipper_id = shippers.id
WHERE employees.employee_id > 3 AND employees.employee_id <= 10;

SELECT categories.name, COUNT(*), AVG(order_details.quantity) FROM 
	order_details INNER JOIN orders ON order_details.order_id = orders.id
	INNER JOIN products ON order_details.product_id = products.id
    INNER JOIN categories ON products.category_id = categories.id
    INNER JOIN customers ON orders.customer_id = customers.id
    INNER JOIN employees ON orders.employee_id = employees.employee_id
    INNER JOIN suppliers ON products.supplier_id = suppliers.id
    INNER JOIN shippers ON orders.shipper_id = shippers.id
WHERE employees.employee_id > 3 AND employees.employee_id <= 10
GROUP BY categories.name;

SELECT categories.name, COUNT(*), AVG(order_details.quantity) FROM 
	order_details INNER JOIN orders ON order_details.order_id = orders.id
	INNER JOIN products ON order_details.product_id = products.id
    INNER JOIN categories ON products.category_id = categories.id
    INNER JOIN customers ON orders.customer_id = customers.id
    INNER JOIN employees ON orders.employee_id = employees.employee_id
    INNER JOIN suppliers ON products.supplier_id = suppliers.id
    INNER JOIN shippers ON orders.shipper_id = shippers.id
WHERE employees.employee_id > 3 AND employees.employee_id <= 10
GROUP BY categories.name
HAVING AVG(order_details.quantity) > 21;

SELECT categories.name, COUNT(*), AVG(order_details.quantity) FROM 
	order_details INNER JOIN orders ON order_details.order_id = orders.id
	INNER JOIN products ON order_details.product_id = products.id
    INNER JOIN categories ON products.category_id = categories.id
    INNER JOIN customers ON orders.customer_id = customers.id
    INNER JOIN employees ON orders.employee_id = employees.employee_id
    INNER JOIN suppliers ON products.supplier_id = suppliers.id
    INNER JOIN shippers ON orders.shipper_id = shippers.id
WHERE employees.employee_id > 3 AND employees.employee_id <= 10
GROUP BY categories.name
HAVING AVG(order_details.quantity) > 21
ORDER BY COUNT(*) DESC;

SELECT categories.name, COUNT(*), AVG(order_details.quantity) FROM 
	order_details INNER JOIN orders ON order_details.order_id = orders.id
	INNER JOIN products ON order_details.product_id = products.id
    INNER JOIN categories ON products.category_id = categories.id
    INNER JOIN customers ON orders.customer_id = customers.id
    INNER JOIN employees ON orders.employee_id = employees.employee_id
    INNER JOIN suppliers ON products.supplier_id = suppliers.id
    INNER JOIN shippers ON orders.shipper_id = shippers.id
WHERE employees.employee_id > 3 AND employees.employee_id <= 10
GROUP BY categories.name
HAVING AVG(order_details.quantity) > 21
ORDER BY COUNT(*) DESC
LIMIT 4 OFFSET 1;

