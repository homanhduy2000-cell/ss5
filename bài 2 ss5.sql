create database quanlykhohang;
use quanlykhohang;
CREATE TABLE Sach (
    MaSach VARCHAR(10),
    TenSach VARCHAR(255),
    TacGia VARCHAR(255),
    TheLoai VARCHAR(100),
    GiaBan INT
);
INSERT INTO Sach (MaSach, TenSach, TacGia, TheLoai, GiaBan) 
VALUES
('SGK01', 'Đắc Nhân Tâm', 'Dale Carnegie', 'Kỹ năng sống', 120000),
('SVK02', 'Nhà Giả Kim', 'Paulo Coelho', 'Văn học', 89000),
('STN03', 'Lược Sử Loài Người', 'Yuval Noah Harari', 'Lịch sử', 150000),
('SKD04', 'Tư Duy Nhanh và Chậm', 'Daniel Kahneman', 'Kinh doanh', 99000);
SET SQL_SAFE_UPDATES = 0;
update Sach 
set GiaBan=180000
where masach='SKD04';
SET SQL_SAFE_UPDATES = 1;
update Sach
set TacGia='Paulo Coelho.'
where masach='SVK02';
delete from Sach
where masach='SGK01';
select * from Sach




