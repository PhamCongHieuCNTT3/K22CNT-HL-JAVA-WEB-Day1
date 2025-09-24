CREATE DATABASE blog_db_2210900101;

USE blog_db_2210900101;

CREATE TABLE blog_2210900101 (
    id_2210900101 INT AUTO_INCREMENT PRIMARY KEY,
    tieude_2210900101 VARCHAR(255) NOT NULL,
    ngaytao_2210900101 DATE NOT NULL,
    noidung_2210900101 TEXT NOT NULL
);

-- Thêm 5 bản ghi mẫu
INSERT INTO blog_2210900101 (tieude_2210900101, ngaytao_2210900101, noidung_2210900101) VALUES
('Bài viết 1', '2025-01-08', 'Nội dung bài viết 1'),
('Bài viết 2', '2025-01-08', 'Nội dung bài viết 2'),
('Bài viết 3', '2025-01-08', 'Nội dung bài viết 3'),
('Bài viết 4', '2025-01-08', 'Nội dung bài viết 4'),
('Bài viết 5', '2025-01-08', 'Nội dung bài viết 5');