CREATE DATABASE olist_db;
USE olist_db;

CREATE TABLE customers (
    customer_id VARCHAR(50),
    customer_unique_id VARCHAR(50),
    customer_zip_code_prefix INT,
    customer_city VARCHAR(50),
    customer_state CHAR(2)
);

CREATE TABLE orders (
    order_id VARCHAR(50),
    customer_id VARCHAR(50),
    order_status VARCHAR(20),
    order_purchase_timestamp DATE,
    order_approved_at DATE,
    order_delivered_carrier_date DATE,
    order_delivered_customer_date DATE,
    order_estimated_delivery_date DATE
);

CREATE TABLE order_items (
    order_id VARCHAR(50),
    order_item_id INT,
    product_id VARCHAR(50),
    seller_id VARCHAR(50),
    shipping_limit_date DATE,
    price DECIMAL(10,2),
    freight_value DECIMAL(10,2)
);

CREATE TABLE order_payments (
    order_id VARCHAR(50),
    payment_sequential INT,
    payment_type VARCHAR(20),
    payment_installments INT,
    payment_value DECIMAL(10,2)
);

CREATE TABLE products (
    product_id VARCHAR(50),
    product_category_name VARCHAR(50),
    product_name_length INT,
    product_description_length INT,
    product_photos_qty INT,
    product_weight_g INT,
    product_length_cm INT,
    product_height_cm INT,
    product_width_cm INT
);

CREATE TABLE sellers (
    seller_id VARCHAR(50),
    seller_zip_code_prefix INT,
    seller_city VARCHAR(50),
    seller_state CHAR(2)
);

CREATE TABLE order_reviews (
    review_id VARCHAR(50),
    order_id VARCHAR(50),
    review_score INT,
    review_comment_title VARCHAR(100),
    review_comment_message VARCHAR(255),
    review_creation_date DATE,
    review_answer_timestamp DATE
);

-- ========================
-- SAMPLE DATA
-- ========================

INSERT INTO customers VALUES
('CUST001','UNIQ001',12345,'São Paulo','SP'),
('CUST002','UNIQ002',23456,'Rio de Janeiro','RJ'),
('CUST003','UNIQ003',34567,'Belo Horizonte','MG'),
('CUST004','UNIQ004',45678,'Curitiba','PR'),
('CUST005','UNIQ005',56789,'Salvador','BA'),
('CUST006','UNIQ006',67890,'Brasília','DF'),
('CUST007','UNIQ007',78901,'Fortaleza','CE'),
('CUST008','UNIQ008',89012,'Manaus','AM'),
('CUST009','UNIQ009',90123,'Porto Alegre','RS'),
('CUST010','UNIQ010',11223,'Recife','PE');

INSERT INTO orders VALUES
('ORD001','CUST001','delivered','2021-01-10','2021-01-11','2021-01-12','2021-01-15','2021-01-20'),
('ORD002','CUST001','delivered','2022-03-14','2022-03-15','2022-03-16','2022-03-18','2022-03-25'),
('ORD003','CUST002','shipped','2023-05-05','2023-05-06','2023-05-07',NULL,'2023-05-15'),
('ORD004','CUST003','delivered','2021-07-22','2021-07-23','2021-07-25','2021-07-28','2021-08-05'),
('ORD005','CUST004','delivered','2024-02-01','2024-02-02','2024-02-03','2024-02-06','2024-02-15'),
('ORD006','CUST005','delivered','2023-09-18','2023-09-19','2023-09-20','2023-09-23','2023-09-30'),
('ORD007','CUST006','delivered','2022-06-10','2022-06-11','2022-06-12','2022-06-15','2022-06-25'),
('ORD008','CUST007','shipped','2021-11-03','2021-11-04','2021-11-05',NULL,'2021-11-15'),
('ORD009','CUST008','delivered','2024-04-20','2024-04-21','2024-04-22','2024-04-25','2024-05-05'),
('ORD010','CUST009','delivered','2022-08-12','2022-08-13','2022-08-14','2022-08-17','2022-08-25');

INSERT INTO order_items VALUES
('ORD001',1,'PROD001','SELL001','2021-01-11',100.00,10.00),
('ORD002',1,'PROD002','SELL002','2022-03-15',150.00,15.00),
('ORD003',1,'PROD003','SELL003','2023-05-06',200.00,20.00),
('ORD004',1,'PROD004','SELL004','2021-07-23',120.00,12.00),
('ORD005',1,'PROD005','SELL005','2024-02-02',300.00,25.00),
('ORD006',1,'PROD006','SELL006','2023-09-19',250.00,20.00),
('ORD007',1,'PROD007','SELL007','2022-06-11',180.00,18.00),
('ORD008',1,'PROD008','SELL008','2021-11-04',220.00,22.00),
('ORD009',1,'PROD009','SELL009','2024-04-21',160.00,15.00),
('ORD010',1,'PROD010','SELL010','2022-08-13',140.00,14.00);

INSERT INTO order_payments VALUES
('ORD001',1,'credit_card',1,110.00),
('ORD002',1,'boleto',2,165.00),
('ORD003',1,'credit_card',1,220.00),
('ORD004',1,'voucher',1,132.00),
('ORD005',1,'credit_card',3,325.00),
('ORD006',1,'debit_card',1,270.00),
('ORD007',1,'credit_card',2,198.00),
('ORD008',1,'credit_card',1,242.00),
('ORD009',1,'boleto',1,175.00),
('ORD010',1,'credit_card',1,154.00);

INSERT INTO products VALUES
('PROD001','electronics',15,200,3,500,20,10,15),
('PROD002','furniture',20,250,2,800,50,40,60),
('PROD003','toys',12,150,1,300,15,10,20),
('PROD004','sports',18,180,2,700,30,20,25),
('PROD005','electronics',16,210,3,400,25,15,30),
('PROD006','furniture',22,300,4,900,60,50,70),
('PROD007','books',14,120,1,200,10,5,15),
('PROD008','fashion',17,180,2,250,15,10,20),
('PROD009','kitchen',19,220,3,350,20,15,25),
('PROD010','electronics',15,210,2,450,25,20,30);

INSERT INTO sellers VALUES
('SELL001',11111,'São Paulo','SP'),
('SELL002',22222,'Rio de Janeiro','RJ'),
('SELL003',33333,'Belo Horizonte','MG'),
('SELL004',44444,'Curitiba','PR'),
('SELL005',55555,'Salvador','BA'),
('SELL006',66666,'Brasília','DF'),
('SELL007',77777,'Fortaleza','CE'),
('SELL008',88888,'Manaus','AM'),
('SELL009',99999,'Porto Alegre','RS'),
('SELL010',12345,'Recife','PE');

INSERT INTO order_reviews VALUES
('REV001','ORD001',5,'Great','Loved it','2021-01-16','2021-01-17'),
('REV002','ORD002',4,'Good','Satisfied','2022-03-19','2022-03-20'),
('REV003','ORD003',3,'Average','Okay','2023-05-10','2023-05-11'),
('REV004','ORD004',5,'Excellent','Perfect product','2021-07-30','2021-07-31'),
('REV005','ORD005',4,'Good','As expected','2024-02-08','2024-02-09'),
('REV006','ORD006',2,'Poor','Not happy','2023-09-25','2023-09-26'),
('REV007','ORD007',5,'Great','Highly recommend','2022-06-17','2022-06-18'),
('REV008','ORD008',3,'Average','Decent','2021-11-08','2021-11-09'),
('REV009','ORD009',4,'Good','Nice quality','2024-04-28','2024-04-29'),
('REV010','ORD010',5,'Excellent','Loved it','2022-08-20','2022-08-21');


SELECT * FROM orders WHERE order_status = 'delivered' ORDER BY order_purchase_timestamp DESC;

SELECT customer_id, COUNT(order_id) AS total_orders
FROM orders
GROUP BY customer_id
HAVING COUNT(order_id) > 1;

SELECT o.order_id, c.customer_city, p.payment_type, p.payment_value
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN order_payments p ON o.order_id = p.order_id;

SELECT o.order_id, c.customer_city, p.payment_value
FROM orders o
LEFT JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN order_payments p ON o.order_id = p.order_id;

SELECT o.order_id, c.customer_city, p.payment_value
FROM orders o
RIGHT JOIN customers c ON o.customer_id = c.customer_id
RIGHT JOIN order_payments p ON o.order_id = p.order_id;

SELECT order_id, payment_value
FROM order_payments
WHERE payment_value > (SELECT AVG(payment_value) FROM order_payments);

CREATE VIEW monthly_revenue AS
SELECT YEAR(order_purchase_timestamp) AS year, MONTH(order_purchase_timestamp) AS month, SUM(oi.price) AS total_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY YEAR(order_purchase_timestamp), MONTH(order_purchase_timestamp);

CREATE INDEX idx_order_date ON orders(order_purchase_timestamp);
