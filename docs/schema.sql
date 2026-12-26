-- PetTrace database: tables used by the application, with starter categories.
CREATE DATABASE IF NOT EXISTS pettrace CHARACTER SET utf8 COLLATE utf8_general_ci;
USE pettrace;

CREATE TABLE IF NOT EXISTS users (
    user_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL,
    mobile VARCHAR(20),
    role_id INT NOT NULL,            -- 1 = admin, 2 = user
    img_url VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS user_roles_mapping (
    user_id INT NOT NULL,
    role_id INT NOT NULL,
    password VARCHAR(255) NOT NULL,  -- password_hash() value
    PRIMARY KEY (user_id, role_id)
);

CREATE TABLE IF NOT EXISTS category (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS poster (
    poster_id INT PRIMARY KEY,
    user_id INT NOT NULL,
    pet_name VARCHAR(100),
    category_id INT,
    breed VARCHAR(100),
    color VARCHAR(50),
    lost_date DATE,
    description TEXT,
    img_url VARCHAR(255),
    status VARCHAR(20) NOT NULL,     -- 'NOT APPROVED' or 'APPROVED'
    timestamp DATE
);

INSERT IGNORE INTO category (category_id, category_name) VALUES
    (1, 'Dogs'), (2, 'Cats'), (3, 'Birds'), (4, 'Rabbits');
