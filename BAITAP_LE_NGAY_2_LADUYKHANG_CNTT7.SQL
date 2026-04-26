
CREATE DATABASE Book_Worm_db;

USE Book_Worm_db;
CREATE TABLE authors(
	id INT PRIMARY KEY AUTO_INCREMENT,
    Full_name VARCHAR(100) NOT NULL,
    Birth_year INT ,
    Nationality VARCHAR(50) NOT NULL
);

-- TẠO BẢNG BOOKS
CREATE TABLE books (
	id INT PRIMARY KEY AUTO_INCREMENT,
	book_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) ,
    author_id INT NOT NULL ,
    price DECIMAL(10,2) NOT NULL DEFAULT 0 ,
    publish_year INT,
    
    FOREIGN KEY (author_id) REFERENCES authors(id)
);

-- TẠO BẢNG CUSTOMERS

CREATE TABLE customers(
	id INT PRIMARY KEY AUTO_INCREMENT,
    Full_name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Phone VARCHAR(15) UNIQUE,
    
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP()
);

-- 1) THÊM DỮ LIÊU HỢP LỆ:
-- 3 TÁC GIẢ 
-- 8 CUỐN SÁCH THUỘC NHIỀU THỂ LOẠI (vĂN HỌC, TRINH THÁM, KỸ NĂNG)
-- 5 KHÁCH HÀNG
-- -------------------------------------------------------------------
-- 2) HÃY VIẾT CÂU LỆNH THÊM 1 KHÁCH HÀNG MỚI NHƯNG CÓ EMAIL TRÙNG VỚI 1 KHÁCH HÀNG ĐÃ CÓ TRONG BẢNG. CHẠY THỬ VÀ COMMENT VÀO FILE 

-- ADD 3 AUTHORS 
INSERT INTO authors (Full_name, Birth_year, Nationality) 
VALUES 
('Nguyen Nhat Anh', 1955, 'Viet Nam'),
('Dale Carnegie', 1888, 'USA'),
('Paulo Coelho', 1947, 'Brazil');

-- ADD 8 BOOKS
INSERT INTO books (book_name, category, author_id, price, publish_year)
VALUES
('Mắt Biếc', 'Văn học', 1, 50000, 1990),
('Cho Tôi Xin Một Vé Đi Tuổi Thơ', 'Văn học', 1, 60000, 2008),
('Tôi Thấy Hoa Vàng Trên Cỏ Xanh', 'Văn học', 1, 70000, 2010),

('Án Mạng Trên Chuyến Tàu Tốc Hành Phương Đông', 'Trinh thám', 2, 80000, 1934),
('Vụ Án Bí Ẩn Ở Styles', 'Trinh thám', 2, 75000, 1920),

('Đắc Nhân Tâm', 'Kỹ năng', 3, 90000, 1936),
('Quẳng Gánh Lo Đi Và Vui Sống', 'Kỹ năng', 3, 85000, 1948),

('Sống Đẹp', 'Kỹ năng', 3, 65000, 1950);

-- ADD 5 CUSTOMERS
INSERT INTO customers (Full_name, Email, Phone, registration_date)
VALUES
('Khang', 'laduykhang776353@gmail.com', '0931268446', CURDATE()),
('Sang', 'sang@gmail.com', '0987654321', CURDATE()),
('Tuan', 'tuan@gmail.com', '0911222333', CURDATE()),
('Dat', 'dat09@gmail.com', '0933444555', CURDATE()),
('Phuc', 'phuc90@gmail.com', '0944555666', CURDATE());

-- A new customer is added, but their email address is the same as an existing customer's.
-- THÊM 1 KHÁCH HÀNG MỚI VÀO NHƯNG CÓ TRÙNG EMAIL VỚI 1 VỊ KHÁCH TRƯỚC ĐÓ 

INSERT INTO customers (Full_name, Email, Phone, registration_date)
VALUES 
('Khang La', 'laduykhang776353@gmail.com', 0123456789, CURDATE()); 

SELECT * FROM authors;
SELECT * FROM books;
SELECT * FROM customers;

-- GIẢI THÍCH
-- LỖI ERROR: 1062 XẢY RA VÌ CỘT EMAIL ĐÃ ĐƯỢC THIẾT LẬP LÀ UNIQUE
-- Điều này cho biết là mỗi Email trong bảng customers là duy nhất
-- Khi thêm 1 Email khác trùng với email trong bảng trước thì hệ thống CSDL đã chặn lại và không cho phép INSERT 
-- => Điều này cho thấy ràng buộc UNIQUE hoạt động đúng và hiệu quả 

