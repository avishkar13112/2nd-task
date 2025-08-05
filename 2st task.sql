create database Customer;
Use Customer;
CREATE TABLE Customer (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    address VARCHAR(255)
);


CREATE TABLE Product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL
);


CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE NOT NULL,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);


CREATE TABLE Order_Item (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);


CREATE TABLE Payment (
    payment_id INT PRIMARY KEY,
    order_id INT,
    payment_date DATE NOT NULL,
    payment_method VARCHAR(50),
    amount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

-- Insert Customers
INSERT INTO Customer (customer_id, name, email, phone, address)
VALUES 
(1, 'John Doe', 'john@example.com', '9876543210', '123 Main Street'),
(2, 'Alice Smith', 'alice@example.com', '9123456789', '45 Park Avenue');

-- Insert Products
INSERT INTO Product (product_id, product_name, price, stock)
VALUES 
(1, 'Laptop', 60000.00, 10),
(2, 'Smartphone', 25000.00, 20),
(3, 'Headphones', 2000.00, 50);

INSERT INTO Customer (customer_id, name, email, phone, address)
VALUES (3, 'Bob Marley', NULL, NULL, '78 Hill Road');  -- Email & phone are NULL

-- Update product stock
UPDATE Product 
SET stock = stock - 2
WHERE product_id = 1;

-- Update customer address
UPDATE Customer
SET address = '99 New Avenue'
WHERE customer_id = 2;

-- Delete a product
DELETE FROM Product 
WHERE product_id = 3;

-- Delete a customer (only if no foreign key dependencies)
DELETE FROM Customer 
WHERE customer_id = 3;

-- Insert Order
INSERT INTO Orders (order_id, customer_id, order_date, total_amount)
VALUES (1, 1, '2025-08-05', 62000.00);

-- Insert Order Items
INSERT INTO Order_Item (order_item_id, order_id, product_id, quantity, price)
VALUES 
(1, 1, 1, 1, 60000.00),
(2, 1, 3, 1, 2000.00);

-- Insert Payment
INSERT INTO Payment (payment_id, order_id, payment_date, payment_method, amount)
VALUES (1, 1, '2025-08-05', 'Credit Card', 62000.00);