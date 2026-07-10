CREATE DATABASE IF NOT EXISTS course_db
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

CREATE USER IF NOT EXISTS 'course_user'@'localhost'
IDENTIFIED BY '123456';

GRANT ALL PRIVILEGES ON course_db.*
TO 'course_user'@'localhost';

FLUSH PRIVILEGES;

USE course_db;

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS registrations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_code VARCHAR(20) NOT NULL,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    major VARCHAR(100),
    course_name VARCHAR(100) NOT NULL,
    semester VARCHAR(50),
    school_year VARCHAR(20)
);

INSERT INTO users(username, password_hash)
VALUES ('admin', MD5('123456'))
ON DUPLICATE KEY UPDATE
password_hash = MD5('123456');

INSERT INTO registrations(
    student_code,
    student_name,
    email,
    major,
    course_name,
    semester,
    school_year
)
SELECT
    'SV001',
    'Nguyễn Thị Trúc Anh',
    'Anh@gmail.com',
    'Công nghệ phần mềm',
    'Lập trình Web',
    '1',
    '2025-2026'
WHERE NOT EXISTS (
    SELECT 1 FROM registrations WHERE student_code = 'SV001'
);

INSERT INTO registrations(
    student_code,
    student_name,
    email,
    major,
    course_name,
    semester,
    school_year
)
SELECT
    'SV002',
    'Nguyễn Việt Hoàng',
    'Hoang@gmail.com',
    'An ninh mạng',
    'Mạng máy tính',
    '1',
    '2025-2026'
WHERE NOT EXISTS (
    SELECT 1 FROM registrations WHERE student_code = 'SV002'
);