-- 创建数据库
CREATE DATABASE IF NOT EXISTS user_management DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE user_management;

-- 用户表
CREATE TABLE IF NOT EXISTS users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    full_name VARCHAR(100),
    phone VARCHAR(20),
    address VARCHAR(200),
    gender ENUM('MALE', 'FEMALE', 'OTHER') DEFAULT 'OTHER',
    birth_date DATE,
    role ENUM('USER', 'ADMIN') DEFAULT 'USER',
    status ENUM('ACTIVE', 'INACTIVE', 'LOCKED') DEFAULT 'ACTIVE',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_username (username),
    INDEX idx_email (email),
    INDEX idx_role (role),
    INDEX idx_status (status)
);

-- 插入默认管理员用户（密码：admin123）
INSERT INTO users (username, password, email, full_name, role) 
VALUES ('admin', 'hash_-969161597', 'admin@example.com', '系统管理员', 'ADMIN')
ON DUPLICATE KEY UPDATE updated_at = CURRENT_TIMESTAMP;

-- 插入测试用户（密码：user123）
INSERT INTO users (username, password, email, full_name, phone, address, gender, birth_date) 
VALUES ('testuser', 'hash_-147178873', 'user@example.com', '测试用户', '13800138000', '北京市朝阳区', 'MALE', '1990-01-01')
ON DUPLICATE KEY UPDATE updated_at = CURRENT_TIMESTAMP;