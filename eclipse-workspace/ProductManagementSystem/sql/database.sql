-- FRESH INSTALL: creates everything from scratch (drops old tables).
-- Before running: change the admin EMAIL and PASSWORD in the INSERT below.
CREATE DATABASE IF NOT EXISTS pms_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE pms_db;

DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
  id             INT AUTO_INCREMENT PRIMARY KEY,
  full_name      VARCHAR(100) NOT NULL,
  email          VARCHAR(120) NOT NULL UNIQUE,
  password_hash  CHAR(64)     NOT NULL,
  role           ENUM('ADMIN','USER') NOT NULL DEFAULT 'USER',
  status         ENUM('PENDING','ACTIVE','BLOCKED') NOT NULL DEFAULT 'PENDING',
  status_message VARCHAR(255) NULL,
  created_at     TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
  id          INT AUTO_INCREMENT PRIMARY KEY,
  name        VARCHAR(100)  NOT NULL,
  category    VARCHAR(50)   NOT NULL,
  price       DECIMAL(10,2) NOT NULL,
  quantity    INT           NOT NULL DEFAULT 0,
  description VARCHAR(500),
  created_at  TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  created_by  INT NULL
);

-- >>> ADMIN LOGIN: change these two values to your own email and password <<<
INSERT INTO users (full_name, email, password_hash, role, status)
VALUES ('Administrator', 'admin@producthub.com', SHA2('Admin@123', 256), 'ADMIN', 'ACTIVE');

INSERT INTO products (name, category, price, quantity, description, created_by) VALUES
('Wireless Mouse',       'Electronics', 799.00,   45, '2.4 GHz wireless optical mouse', 1),
('Mechanical Keyboard',  'Electronics', 3499.00,  18, 'RGB backlit, blue switches', 1),
('Bluetooth Headphones', 'Electronics', 2299.00,  0,  'Over-ear, 30 hour battery', 1),
('Cotton T-Shirt',       'Clothing',    499.00,   120,'100% cotton, round neck', 1),
('Office Chair',         'Furniture',   6999.00,  5,  'Ergonomic mesh back with lumbar support', 1);
