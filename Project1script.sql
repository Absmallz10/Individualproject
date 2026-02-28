
DROP DATABASE IF EXISTS Organic_skincare_db;
CREATE DATABASE Organic_skincare_db;
USE Organic_skincare_db;



CREATE TABLE Customer (
  Customer INT NOT NULL AUTO_INCREMENT,
  First_name VARCHAR(45) NOT NULL,
  Last_name  VARCHAR(45) NOT NULL,
  email      VARCHAR(45) NOT NULL,
  phone      VARCHAR(45) NULL,
  Date       DATETIME NOT NULL,
  PRIMARY KEY (Customer),
  UNIQUE KEY email_UNIQUE (email)
) ENGINE=InnoDB;

CREATE TABLE Product (
  Product_id   INT NOT NULL,
  Sku          VARCHAR(45) NOT NULL,
  Product_name VARCHAR(45) NOT NULL,
  Price        DECIMAL(10,2) NOT NULL,
  Available    TINYINT(2) NOT NULL,
  PRIMARY KEY (Product_id),
  UNIQUE KEY Sku_UNIQUE (Sku)
) ENGINE=InnoDB;


CREATE TABLE `Order` (
  Order_id     INT NOT NULL AUTO_INCREMENT,
  Customer_id  INT NOT NULL,
  Order_date   DATETIME NOT NULL,
  Status       VARCHAR(45) NOT NULL,
  Total_amount DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (Order_id),
  INDEX Customer_id_idx (Customer_id),
  CONSTRAINT fk_order_customer
    FOREIGN KEY (Customer_id)
    REFERENCES Customer (Customer)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION
) ENGINE=InnoDB;


CREATE TABLE OrderItem (
  Order_item_id INT NOT NULL AUTO_INCREMENT,
  Order_id      INT NOT NULL,
  Product_id    INT NOT NULL,
  Quantity      INT NOT NULL,
  unit_price    DECIMAL(10,2) NOT NULL,
  line_total    DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (Order_item_id),
  INDEX Order_id_idx (Order_id),
  INDEX Product_id_idx (Product_id),
  CONSTRAINT fk_item_order
    FOREIGN KEY (Order_id)
    REFERENCES `Order` (Order_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT fk_item_product
    FOREIGN KEY (Product_id)
    REFERENCES Product (Product_id)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION
) ENGINE=InnoDB;


CREATE TABLE Payment (
  Payment_id      INT NOT NULL AUTO_INCREMENT,
  Order_id        INT NOT NULL,
  Payment_method  VARCHAR(45) NOT NULL,
  Amount          DECIMAL(10,2) NOT NULL,
  Payment_date    DATETIME NOT NULL,
  Payment_status  VARCHAR(45) NOT NULL,
  PRIMARY KEY (Payment_id),
  UNIQUE KEY uq_payment_order (Order_id),  -- 1 payment per order (ok)
  CONSTRAINT fk_payment_order
    FOREIGN KEY (Order_id)
    REFERENCES `Order` (Order_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
) ENGINE=InnoDB;



INSERT INTO Customer (First_name, Last_name, email, phone, Date) VALUES
('Aglionby', 'Boakye', 'aglionbyboakye222@gmail.com', '929-646-3211', '2026-02-03 10:15:00'),
('Kelvin',   'Boakye', 'boakyekelvin22@gmail.com',   '929-262-3832', '2026-02-16 09:30:00'),
('Lebron',   'James',  'kingjames11@gmail.com',      '646-223-2266', '2026-02-20 14:05:00'),
('Lionel',   'Messi',  'messi10@ymail.com',          '929-277-3832', '2026-02-22 12:20:00'),
('Jermaine', 'Cole',   'jcoleforest@gmail.com',      '646-443-4443', '2026-02-24 16:45:00');

INSERT INTO Product (Product_id, Sku, Product_name, Price, Available) VALUES
(101, 'NS-CLE-101', 'Natural Skin Cleanser', 18.99, 1),
(102, 'NS-SER-102', 'Vitamin C Serum',       29.50, 1),
(103, 'NS-MOI-103', 'Daily Moisturizer',     24.00, 1),
(104, 'NS-TON-104', 'Rose Water Toner',      16.75, 1),
(105, 'NS-MAS-105', 'Clay Detox Mask',       21.25, 0);


INSERT INTO `Order` (Customer_id, Order_date, Status, Total_amount) VALUES
(1, '2026-02-15 11:00:00', 'PAID', 48.49),
(2, '2026-02-16 09:10:00', 'PAID', 24.00),
(3, '2026-02-20 15:35:00', 'PAID', 29.50),
(4, '2026-02-22 13:15:00', 'PAID', 35.74),
(5, '2026-02-24 17:50:00', 'PAID', 18.99);


INSERT INTO OrderItem (Order_id, Product_id, Quantity, unit_price, line_total) VALUES
(1, 101, 1, 18.99, 18.99),
(1, 102, 1, 29.50, 29.50),
(2, 103, 1, 24.00, 24.00),
(3, 102, 1, 29.50, 29.50),
(4, 104, 1, 16.75, 16.75),
(4, 101, 1, 18.99, 18.99),
(5, 101, 1, 18.99, 18.99);


INSERT INTO Payment (Order_id, Payment_method, Amount, Payment_date, Payment_status) VALUES
(1, 'CARD',      48.49, '2026-02-15 11:05:00', 'PAID'),
(2, 'APPLE_PAY', 24.00, '2026-02-16 09:12:00', 'PAID'),
(3, 'ZELLE',     29.50, '2026-02-20 15:40:00', 'PAID'),
(4, 'CASH',      35.74, '2026-02-22 13:20:00', 'PAID'),
(5, 'CARD',      18.99, '2026-02-24 17:55:00', 'PAID');


SELECT * FROM Customer;
SELECT * FROM Product;
SELECT * FROM `Order`;
SELECT * FROM OrderItem;
SELECT * FROM Payment;