
CREATE DATABASE IF NOT EXISTS library_db;
USE library_db;

CREATE TABLE BOOK (
    MaSach CHAR(5) PRIMARY KEY,
    
    TenSach VARCHAR(200) NOT NULL,
    
    SoLuong INT NOT NULL,
    
    GiaThue DECIMAL(10,2) NOT NULL DEFAULT 5000,
    
    CONSTRAINT chk_soluong CHECK (SoLuong >= 0)
);

ALTER TABLE BOOK
ADD NgayNhap DATE;

CREATE TABLE BORROW_BOOKS (
    MaMuon INT AUTO_INCREMENT PRIMARY KEY,
    
    MaSach CHAR(5) NOT NULL,
    
    NgayMuon DATE DEFAULT CURRENT_DATE,
    
    CONSTRAINT fk_borrow_book
        FOREIGN KEY (MaSach) REFERENCES BOOK(MaSach)
);


INSERT INTO BOOK (MaSach, TenSach, SoLuong, GiaThue, NgayNhap) VALUES
('B0001', 'Lap trinh C', 10, 15000, '2024-01-01'),
('B0002', 'Co so du lieu', 5, 20000, '2024-02-10'),
('B0003', 'Mang may tinh', 7, DEFAULT, '2024-03-15');


INSERT INTO BORROW_BOOKS (MaSach) VALUES
('B0001'),
('B0002');

SELECT * FROM BOOK;
SELECT * FROM BORROW_BOOKS;


-