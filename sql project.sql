-- =========================
-- RESET DATABASE
-- =========================
DROP DATABASE IF EXISTS sales_db;
CREATE DATABASE sales_db;
USE sales_db;

-- =========================
-- USERS (ADMIN / STAFF)
-- =========================
CREATE TABLE Users (
    user_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    role ENUM('ADMIN', 'STAFF') DEFAULT 'STAFF',
    password VARCHAR(100) NOT NULL
);

-- =========================
-- CUSTOMERS
-- =========================
CREATE TABLE Customers (
    customer_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    phone VARCHAR(15)
);

-- =========================
-- CATEGORIES
-- =========================
CREATE TABLE Categories (
    category_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL
);

-- =========================
-- PRODUCTS
-- =========================
CREATE TABLE Products (
    product_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
    category_id INT UNSIGNED,
    
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
        ON DELETE SET NULL
);

-- =========================
-- SALES (MAIN BILL)
-- =========================
CREATE TABLE Sales (
    sale_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT UNSIGNED,
    customer_id INT UNSIGNED,
    total_amount DECIMAL(10,2),
    sale_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
        ON DELETE SET NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
        ON DELETE SET NULL
);

-- =========================
-- SALE ITEMS (DETAILS)
-- =========================
CREATE TABLE Sale_Items (
    sale_item_id INT AUTO_INCREMENT PRIMARY KEY,
    sale_id INT,
    product_id INT UNSIGNED,
    quantity INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    
    FOREIGN KEY (sale_id) REFERENCES Sales(sale_id)
        ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
        ON DELETE CASCADE
);

-- =========================
-- VIEW: SALES REPORT
-- =========================
CREATE VIEW Sales_Report AS
SELECT 
    s.sale_id,
    u.name AS sold_by,
    c.name AS customer_name,
    s.total_amount,
    s.sale_date
FROM Sales s
LEFT JOIN Users u ON s.user_id = u.user_id
LEFT JOIN Customers c ON s.customer_id = c.customer_id;

-- =========================
-- TRIGGER: REDUCE STOCK AFTER SALE
-- =========================
DELIMITER //

CREATE TRIGGER reduce_stock
AFTER INSERT ON Sale_Items
FOR EACH ROW
BEGIN
    UPDATE Products
    SET stock_quantity = stock_quantity - NEW.quantity
    WHERE product_id = NEW.product_id;
END;
//

DELIMITER ;

-- =========================
-- PROCEDURE: CREATE SALE
-- =========================
DELIMITER //

CREATE PROCEDURE CreateSale (
    IN p_user_id INT UNSIGNED,
    IN p_customer_id INT UNSIGNED,
    IN p_product_id INT UNSIGNED,
    IN p_quantity INT
)
BEGIN
    DECLARE product_price DECIMAL(10,2);
    DECLARE current_stock INT;
    DECLARE total DECIMAL(10,2);
    DECLARE new_sale_id INT;

    -- Get product price & stock
    SELECT price, stock_quantity INTO product_price, current_stock
    FROM Products
    WHERE product_id = p_product_id;

    -- Check stock
    IF current_stock < p_quantity THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient stock';
    ELSE
        SET total = product_price * p_quantity;

        -- Insert into Sales
        INSERT INTO Sales (user_id, customer_id, total_amount)
        VALUES (p_user_id, p_customer_id, total);

        SET new_sale_id = LAST_INSERT_ID();

        -- Insert into Sale_Items
        INSERT INTO Sale_Items (sale_id, product_id, quantity, price)
        VALUES (new_sale_id, p_product_id, p_quantity, product_price);
    END IF;
END;
//

DELIMITER ;

-- =========================
-- SAMPLE DATA
-- =========================

-- Users
INSERT INTO Users (name, role, password) VALUES
('Admin', 'ADMIN', 'admin123'),
('Staff1', 'STAFF', 'staff123');

-- Customers
INSERT INTO Customers (name, phone) VALUES
('Rahul', '9999999999'),
('Amit', '8888888888');

-- Categories
INSERT INTO Categories (category_name) VALUES
('Electronics'),
('Groceries');

-- Products
INSERT INTO Products (name, price, stock_quantity, category_id) VALUES
('Laptop', 50000, 10, 1),
('Mobile', 20000, 20, 1),
('Rice Bag', 1000, 50, 2);