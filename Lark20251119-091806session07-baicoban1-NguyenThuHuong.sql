create database sanpham;
use sanpham;
create table sanpham (
sanpham_id INT PRIMARY KEY,
ten_san_pham VARCHAR(255),
danh_muc VARCHAR(100),
gia_ban INT,
so_luong_ton INT);
insert into sanpham (sanpham_id, ten_san_pham, danh_muc, gia_ban, so_luong_ton) value
(1, 'Laptop Dell XPS 13', 'Laptop', 28000000, 15),

(2, 'iPhone 14 Pro Max', 'Điện thoại', 32000000, 30),

(3, 'Bàn phím cơ Logitech', 'Phụ kiện', 2500000, 50),

(4, 'Laptop MacBook Air M2', 'Laptop', 29500000, 20),

(5, 'Samsung Galaxy S23 Ultra', 'Điện thoại', 26000000, 25),

(6, 'Chuột không dây Fuhlen', 'Phụ kiện', 450000, 100),

(7, 'Tai nghe Sony WH-1000XM5', 'Phụ kiện', 8500000, 40),

(8, 'Laptop HP Envy 15', 'Laptop', 24000000, 18);
-- Tìm các sản phẩm có giá bán nằm trong khoảng từ 20,000,000 đến 30,000,000. (Sử dụng BETWEEN)
select * 
from sanpham
where gia_ban between 20000000 and 30000000;
-- Tìm tất cả các sản phẩm có tên chứa từ "Laptop". (Sử dụng LIKE)
select *
from sanpham
where ten_san_pham like '%laptop%';
-- Đếm tổng số sản phẩm thuộc danh mục 'Phụ kiện'. Đặt tên cột kết quả là so_luong_phu_kien. (Sử dụng COUNT và AS)
select count(*) as so_luong_phu_kien
from sanpham
where danh_muc = 'Phụ kiện';
-- Liệt kê 3 sản phẩm có giá bán cao nhất. (Sử dụng ORDER BY và LIMIT)
select *
from sanpham 
order by gia_ban asc
limit 3;



