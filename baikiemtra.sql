CREATE TABLE KIEMTRA;

USE KIEMTRA;

CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100)  NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL,
    address VARCHAR(255),
    customer_type ENUM('Normal','VIP') NOT NULL DEFAULT 'Normal'
);

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(150)  NOT NULL,
    category VARCHAR(100)  NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0),
    stock INT NOT NULL DEFAULT 0 CHECK (stock >= 0)
);

CREATE TABLE orders (
    id INT  PRIMARY KEY AUTO_INCREMENT,
    customer_id INT  NOT NULL,
    order_date DATE NOT NULL DEFAULT (CURRENT_DATE),
    statu ENUM('completed','cancelled') NOT NULL DEFAULT 'completed',
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);
 
CREATE TABLE order_details (
    id INT  PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    total_price DECIMAL(10,2) NOT NULL CHECK (total_price >= 0),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);
 

INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyễn Văn An', '0901111111', '12 Lê Lợi, Hà Nội', 'Normal'),
('Trần Thị Bình', '0902222222', '45 Nguyễn Huệ, TP.HCM', 'Normal'),
('Lê Quốc Cường', '0903333333', '78 Trần Phú, Đà Nẵng', 'Normal'),
('Phạm Thị Dung', '0904444444', '22 Hoàng Diệu, Hải Phòng', 'VIP'),
('Hoàng Minh Đức', '0905555555', '99 Bà Triệu, Hà Nội', 'VIP'),
('Vũ Thị Hoa', '0906666666', '33 Lý Thường Kiệt, Huế', 'Normal'),  
('Đặng Văn Giang', '0907777777', '55 Phan Đình Phùng, Cần Thơ', 'Normal'); 
 
 
 
INSERT INTO products (product_name, category, price, stock) VALUES
('Gạo ST25 5kg', 'Thực phẩm', 125000, 50), 
('Mì tôm Hảo Hảo','Thực phẩm', 95000, 80),  
('Dầu ăn Tường An 1L', 'Thực phẩm', 45000, 60),  
('Nước suối Aquafina 500ml','Đồ uống', 7000, 200), 
('Nước ngọt Pepsi lon', 'Đồ uống', 12000, 150), 
('Trà xanh 0°', 'Đồ uống', 14000, 120), 
('Bia Tiger lon 330ml', 'Đồ uống', 18000,  0),  
('Dầu gội Clear 180ml', 'Hóa phẩm', 52000, 40),  
('Nước rửa tay Lifebuoy', 'Hóa phẩm', 35000, 90), 
('Nước lau sàn Vim 1L', 'Hóa phẩm',  48000, 35); 
 

 
INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2025-04-01', 'completed'),  
(2, '2025-04-05', 'completed'), 
(3, '2025-04-10', 'cancelled'),  
(4, '2025-04-15', 'completed'),   
(5, '2025-04-20', 'completed');   
 
INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1, 1, 2, 250000),   
(1, 2, 1, 95000),  
(1, 4, 6, 42000),   
(2, 5, 4, 48000),   
(2, 8, 1, 52000),   
(2, 9, 2, 70000), 
(3, 3, 2, 90000),  
(3, 6, 3, 42000),  
(4, 1, 1, 125000),  
(4,10, 2, 96000),  
(5, 2, 2, 190000),   
(5, 9, 3, 105000);  
 
 
UPDATE products
SET    stock = stock - 5
WHERE  id = 1;
 
SELECT * FROM customers;

SELECT * FROM products;
 
SELECT o.id, c.full_name, o.order_date, o.status
FROM   orders o
JOIN   customers c ON c.id = o.customer_id;

SELECT od.order_id, p.product_name, od.quantity, od.total_price
FROM   order_details od
JOIN   products p ON p.id = od.product_id
ORDER  BY od.order_id;

SELECT c.*
FROM   customers c
LEFT JOIN orders o ON o.customer_id = c.id
WHERE  o.id IS NULL;

SELECT * FROM products WHERE stock = 0;