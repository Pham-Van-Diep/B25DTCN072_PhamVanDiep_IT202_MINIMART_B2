create database csdl;
use csdl;

-- 1. Bảng Khách hàng
CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    address TEXT,
    customer_type ENUM('Normal', 'VIP') DEFAULT 'Normal'
);

-- 2. Bảng Sản phẩm
CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(255) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10, 2) CHECK (price >= 0),
    stock INT CHECK (stock >= 0)
);

-- 3. Bảng Đơn hàng
CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE DEFAULT (CURRENT_DATE),
    status ENUM('completed', 'cancelled') DEFAULT 'completed',
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

-- 4. Bảng Chi tiết đơn hàng
CREATE TABLE order_details (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT CHECK (quantity > 0),
    total_price DECIMAL(15, 2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (id, full_name, phone, address, customer_type) 
VALUES	(1, 'Nguyen Van A', '0912345678', 'Ha noi', 'VIP'),
		(2, 'Tran Thi B', '0923456789', 'HCMC', 'VIP'),
		(3, 'Le Van C', '0934567890', 'Danang', 'Normal'),
		(4, 'Pham Minh D', '0945678901', 'Can Tho', 'Normal'),
		(5, 'Hoang An E', '0956789012', 'Hai Phong', 'Normal'),
		(6, 'Do Kim F', '0967890123', 'Hue', 'Normal'),
		(7, 'Bui Bich G', '0978901234', 'Nha Trang', 'Normal');
        
INSERT INTO products (id, product_name, category, price, stock) 
VALUES	(1, 'Sua tuoi', 'Food', 15000, 50),      
		(2, 'Banh mi', 'Food', 10000, 20),      
		(3, 'Nuoc suoi', 'Food', 5000, 100),     
		(4, 'Dau goi', 'Cosmetic', 80000, 15),  
		(5, 'Sua tam', 'Cosmetic', 95000, 0),    
		(6, 'Kem danh rang', 'Cosmetic', 30000, 40),
		(7, 'Vo ghi', 'Stationery', 7000, 150),
		(8, 'But bi', 'Stationery', 3000, 200),
		(9, 'Thuoc ke', 'Stationery', 5000, 80),
		(10, 'Tay chi', 'Stationery', 2000, 120);
        
INSERT INTO orders (id, customer_id, order_date, status) 
VALUES	(1, 1, '2023-10-01', 'completed'), 
		(2, 2, '2023-10-02', 'completed'), 
		(3, 3, '2023-10-03', 'completed'), 
		(4, 4, '2023-10-04', 'cancelled'), 
		(5, 5, '2023-10-05', 'completed');
        
INSERT INTO order_details (order_id, product_id, quantity, total_price) 
VALUES	(1, 1, 2, 30000), 
		(1, 2, 1, 10000), 
		(1, 3, 3, 15000), 
		(2, 4, 1, 80000), 
		(2, 6, 2, 60000),                 
		(3, 7, 5, 35000), 
		(3, 8, 10, 30000), 
		(3, 9, 2, 10000), 
		(4, 1, 1, 15000), 
		(4, 10, 2, 4000),                 
		(5, 2, 2, 20000), 
		(5, 3, 5, 25000);   
        
UPDATE products 
SET stock = stock - 5 
WHERE id = 1;

-- BUOI 2

-- Lấy danh sách các sản phẩm thuộc danh mục 'Nước giải khát' có giá bán từ 10.000đ đến 50.000đ và vẫn còn hàng trong kho
SELECT * FROM products 
WHERE category = 'Food' 
  AND price BETWEEN 10000 AND 50000 
  AND stock > 0;
  
-- Tìm những khách hàng có họ là "Nguyễn" HOẶC địa chỉ ở "Hà Nội"
select * from customers
where full_name like 'Nguyen%' or address = 'Ha noi';

-- In ra danh sách tổng quan Đơn hàng gồm: Mã Đơn, Ngày Mua, Trạng thái và Tên Khách Hàng. Sắp xếp kết quả theo ngày mua mới nhất lên đầu
SELECT 
    o.id AS Ma_Don, 
    o.order_date AS Ngay_Mua, 
    o.status AS Trang_Thai, 
    c.full_name AS Ten_Khach_Hang
FROM orders o
JOIN customers c ON o.customer_id = c.id
ORDER BY o.order_date DESC;

-- Một khách hàng gọi lên tổng đài hỏi về chi tiết hóa đơn. Hãy in ra biên lai gồm: Tên khách hàng, Ngày mua, Tên sản phẩm, Số lượng mua, Đơn giá.
SELECT 
    c.full_name AS Ten_Khach_Hang, 
    o.order_date AS Ngay_Mua, 
    p.product_name AS Ten_San_Pham, 
    od.quantity AS So_Luong, 
    p.price AS Don_Gia
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_details od ON o.id = od.order_id
JOIN products p ON od.product_id = p.id;

-- Phòng Marketing cần danh sách những khách hàng chưa từng mua bất kỳ đơn hàng nào để gửi mã giảm giá kích cầu. Lấy ra thông tin của họ
SELECT c.*
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
WHERE o.id IS NULL;