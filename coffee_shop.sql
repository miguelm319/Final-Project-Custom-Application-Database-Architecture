CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    address VARCHAR(255)
);

CREATE TABLE Stores (
    store_id INT PRIMARY KEY AUTO_INCREMENT,
    store_name VARCHAR(100) NOT NULL, 
    street_address VARCHAR(255) NOT NULL,
    city VARCHAR(50) NOT NULL
);

CREATE TABLE Menu_Items (
    item_id INT PRIMARY KEY AUTO_INCREMENT,
    item_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(6,2) NOT NULL
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    store_id INT NOT NULL,
    order_date DATETIME NOT NULL,
    total_amount DECIMAL(8,2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (store_id) REFERENCES Stores(store_id)
);

CREATE Table Order_Item (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    item_id INT NOT NULL,
    quantity INT NOT NULL, 
    subtotal DECIMAL(8,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (item_id) REFERENCES Menu_Items(item_id)
);

INSERT INTO Customers (full_name, email, address) VALUES
('Cynthia Anderson', 'cynthia.ander3@email.com', '55-63 Bell Blvd Bayside NY'),
('Shayla Hernandez', 'shayla.hern49@email.com', '10-11 Longwood Ave, Bronx, NY')
('Anne Lambert', 'anne.l65@email.com', '309 23rd St, Union City, NJ')
('Sofia khan', 'sofia.khn@email.com', '56-08 Whitlock Av, Bronx NY');

INSERT INTO Stores (store_name, street_address, city) VALUES
('La Cafe', '28-17 Jackson Ave', 'Queens'),
('Margret Coffee Shop', '74-38 Kissina Blvd', 'Queens'),
('Black Fox Coffee', '550 Madison Ave', 'Garden'),
('Downtown Coffee', '89 Hudson St', 'Hoboken, NJ');

INSERT INTO Menu_Items (item_name, category, price) VALUES
('Iced Coffee Whipped cream', 'Beverage', 5.75),
('Americano coffee', 'Beverage', 4.99),
('Begal Cream cheese', 'food', 4.25),
('Black Tea', 'Beverage', 3.00);

INSERT INTO Orders (customer_id, store_id, order_date, total_amount) VALUES
(1, 1, '2025-11-30 07:45:00', 10.00),
(2, 2, '2025-11-30 08:00:00', 13.00),
(3, 3, '2025-12-01 09:15:00', 9.98),
(4, 4, '2025-12-01 10:30:00', 7.25);

INSERT INTO Order_Item (order_id, item_id, quantity, subtotal) VALUES
(1, 1, 1, 5.75),
(1, 3, 1, 4.25),
(2, 1, 1, 5.75),
(2, 3, 1, 4.25),
(2, 4, 1, 3.00),
(3, 2, 2, 9.98),
(4, 3, 1, 4.25),
(4, 4, 1, 3.00);

SELECT
    s.store_name,
    s.city,
    COUNT(order_id) AS total_orders,
    SUM(o.total_amount) AS total_revenue
FROM Stores s
JOIN Orders o ON s.store_id = o.store_id
GROUP BY s.store_id, s.store_name, s.city
ORDER BY total_revenue DESC;

SELECT
    m.item_name,
    m.category,
    SUM(oi.quantity) AS total_units_sold,
    SUM(oi.subtotal) AS item_revenue
FROM Menu_Items m
JOIN Order_Item oi ON m.item_id = oi.item_id
GROUP BY m.item_id, m.item_name, m.category
ORDER BY total_units_sold DESC;

SELECT
    c.full_name AS customer_name,
    o.order_id,
    o.order_date,
    m.item_name,
    oi.quantity,
    oi.subtotal
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_Item oi ON o.order_id = oi.order_id
JOIN Menu_Items m ON oi.item_id = m.item_id
ORDER BY o.order_date DESC;