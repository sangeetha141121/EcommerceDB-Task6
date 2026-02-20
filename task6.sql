INSERT INTO Customers (name, city) VALUES
('Sangeetha', 'Chennai'),
('Meena', 'Bangalore'),
('Arjun', 'Delhi');

INSERT INTO Orders (customer_id, product, amount) VALUES
(1, 'Laptop', 55000.00),
(2, 'Shoes', 2500.00),
(1, 'Phone', 15000.00),
(3, 'Book', 500.00);
SELECT name,
       (SELECT COUNT(*) FROM Orders WHERE Orders.customer_id = Customers.customer_id) AS total_orders
FROM Customers;
SELECT name
FROM Customers
WHERE customer_id IN (SELECT customer_id FROM Orders WHERE amount > 10000);
SELECT name
FROM Customers c
WHERE EXISTS (SELECT 1 FROM Orders o WHERE o.customer_id = c.customer_id);
SELECT name
FROM Customers c
WHERE amount = (SELECT MAX(amount) FROM Orders o WHERE o.customer_id = c.customer_id);
SELECT city, avg_amount
FROM (
    SELECT c.city, AVG(o.amount) AS avg_amount
    FROM Customers c
    JOIN Orders o ON c.customer_id = o.customer_id
    GROUP BY c.city
) AS city_avg;
