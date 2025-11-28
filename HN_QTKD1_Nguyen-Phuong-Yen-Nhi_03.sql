-- Phần 1: THIẾT KẾ VÀ KHỞI TẠO CSDL
-- Câu 1. Tạo CSDL và các bảng
create database sales_db; 
use sales_db;
create table customers(
customer_id INT primary key auto_increment,
customer_name VARCHAR(100) not null,
email VARCHAR(100) unique not null, 
phone VARCHAR(15),
address VARCHAR(255)
);

create table products(
product_id INT primary key auto_increment ,
product_name VARCHAR(100)  not null,
price DECIMAL(10, 2),
category VARCHAR(50)
);

create table orders(
order_id INT primary key auto_increment,
customer_id INT,
foreign key (customer_id) references customers(customer_id),
product_id INT,
foreign key (product_id) references products(product_id),
quantity INT, 
order_date DATE
);

-- Câu 2: Thêm dữ liệu vào bảng 
insert into customers(customer_name , email, phone, address) values 
('Nguyen Van An', 'an.nguyen@email.com', '0901111111', 'Ha Noi'),
('Tran Thi Binh', 'binh.tran@email.com', '0902222222', 'TP HCM'),
('Le Van Cuong', 'cuong.le@email.com', '0903333333', 'Da Nang'),
('Pham Thi Dung', 'dung.pham@email.com', '0904444444', 'Ha Noi'),
('Hoang Van Em', 'em.hoang@email.com', '0905555555', 'Can Tho'),
('Do Thi Hoa', 'hoa.do@email.com', '0906666666', 'Hai Phong'),
('Vu Van Giang', 'giang.vu@email.com', '0907777777', 'TP HCM'),
('Bui Thi Hang', 'hang.bui@email.com', '0908888888', 'Ha Noi'),
('Ngo Van Hung', 'hung.ngo@email.com', '0909999999', 'Thanh Hoa'),
('Trinh Thi Khoi', 'khoi.trinh@email.com', '0910000000', 'Nghe An');

insert into products(product_name, price, category) values 
('Laptop Dell XPS', 25000000, 'Dien Tu'),
('iPhone 15 Pro', 30000000, 'Dien Tu'),
('Ao Thun Nam', 200000, 'Thoi Trang'),
('Giay The Thao', 1500000, 'Thoi Trang'),
('Tu Lanh Samsung', 12000000, 'Dien Lanh'),
('May Giat LG', 9000000, 'Dien Lanh'),
('Ban Phim Co', 1500000, 'Phu Kien'),
('Chuot Khong Day', 500000, 'Phu Kien'),
('Noi Com Dien', 800000, 'Gia Dung'),
('Tai Nghe Bluetooth', 2500000, 'Phu Kien');

insert into orders(order_id, customer_id, product_id, order_date) values 
(1, 1, 1, '2024-01-10'),
(2, 2, 1, '2024-01-11'),
(3, 3, 5, '2024-01-12'),
(4, 4, 2, '2024-01-13'),
(5, 5, 1, '2024-01-14'),
(6, 6, 1, '2024-01-15'),
(7, 7, 3, '2024-01-16'),
(8, 8, 10, '2024-01-17'),
(9, 9, 2, '2024-01-18'),
(10, 10, 4, '2024-01-19');

-- PHẦN 2: THAO TÁC DỮ LIỆU
-- Câu 3: Cập nhật dữ liệu 
set sql_safe_updates =0;

-- Cập nhật giá (price) của sản phẩm "iPhone 15 Pro" thành 32000000.
update products 
set price = '32000000'
where product_name = 'iPhone 15 Pro';

-- Cập nhật số lượng (quantity) trong đơn hàng của khách hàng có customer_id = 1 thành 2.
update orders 
set quantity = '2'
where customer_id = '1';

-- Câu 4: Cập nhật dữ liệu 
-- Xóa các đơn hàng trong bảng Orders có số lượng (quantity) bằng 10.
delete orders 
where quantity = '10'; 

-- Xóa sản phẩm có tên "Chuot Khong Day" khỏi bảng Products
delete products 
where product_name = 'Chuot Khong Day';

-- PHẦN 3: TRUY VẤN DỮ LIỆU
-- Câu 5: Truy vấn cơ bản
-- 1. Lấy ra danh sách khách hàng sống tại địa chỉ (address) là "TP HCM".
select *
from customers 
where address = 'TP HCM'; 

-- 2. Lấy ra danh sách các sản phẩm thuộc danh mục (category) là "Dien Tu".
select * from products
where category = 'Dien Tu';

-- 3. Lấy ra các sản phẩm có giá (price) lớn hơn 10,000,000.
select * from products 
where price > 10000000;

-- 4. Tìm kiếm các khách hàng có tên chứa chữ "Dung".
select * from customers 
where customer_name = 'Dung';

-- 5. Lấy ra 5 đơn hàng được đặt gần đây nhất
select * from orders 
limit 5; 

-- Câu 6: Truy vấn nhiều bảng 
-- Lấy ra danh sách gồm: Tên khách hàng (customer_name), Tên sản phẩm (product_name), Số lượng (quantity) và Ngày đặt (order_date).
select customer_name,product_name, quantity, order_date
from (customers, products, orders);

-- Lấy ra tên sản phẩm và giá tiền của các đơn hàng mà khách hàng "Nguyen Van An" đã đặt.
select product_name, price 
from (products,orders,customers)
where customer_name like '% Nguyen Van An%';

-- Hiển thị tên khách hàng và tổng tiền của đơn hàng (Gợi ý: quantity * price và đặt tên cột là TotalAmount).
select 
-- Hiển thị danh sách các sản phẩm chưa có ai đặt hàng
select * from (products, orders)
where quantity = '%0%'; 

-- Câu 7: Truy vấn gom nhóm
-- 1.Thống kê số lượng khách hàng theo từng tỉnh/thành phố (address).
-- 2. Thống kê số lượng sản phẩm có trong mỗi danh mục (category).
-- 3. Tìm những tỉnh/thành phố (address) có từ 2 khách hàng trở lên.

