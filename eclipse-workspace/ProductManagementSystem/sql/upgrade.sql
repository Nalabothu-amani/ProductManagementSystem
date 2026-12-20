-- RUN THIS if you already created pms_db earlier (keeps your existing products).
-- Before running: change the admin EMAIL and PASSWORD in the INSERT below.
USE pms_db;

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

-- >>> ADMIN LOGIN: change these two values to your own email and password <<<
INSERT INTO users (full_name, email, password_hash, role, status)
VALUES ('Administrator', 'admin@producthub.com', SHA2('Admin@123', 256), 'ADMIN', 'ACTIVE');

-- owner of each product (NULL = no owner). Run once; ignore the error if the column already exists.
ALTER TABLE products ADD COLUMN created_by INT NULL;

SELECT id, full_name, email, role, status FROM users;
