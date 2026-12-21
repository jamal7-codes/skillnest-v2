DROP DATABASE IF EXISTS skillnest;
CREATE DATABASE skillnest;
USE skillnest;
-- 1. Categories table
CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(40) NOT NULL UNIQUE,
    description TEXT,
    created_at DATE NOT NULL DEFAULT (CURRENT_DATE)
);
-- 2. Courses table
CREATE TABLE courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(40) NOT NULL,
    short_description VARCHAR(200) NOT NULL,
    formateur VARCHAR(40) NOT NULL,
    nevo ENUM('debutant', 'intermediare', 'avance') NOT NULL,
    lang ENUM('fr', 'en', 'ar', 'tmz') NOT NULL DEFAULT 'fr',
    duration_hours DECIMAL(5, 2) NOT NULL CHECK (duration_hours > 0),
    statuss ENUM('published', 'draft') NOT NULL DEFAULT 'draft',
    registrants INT NOT NULL DEFAULT 0,
    score DECIMAL(2, 1) CHECK (
        score BETWEEN 0 AND 5
    ),
    prix DECIMAL(8, 2) NOT NULL DEFAULT 0 CHECK (prix >= 0),
    published_at DATE,
    category_id INT NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE RESTRICT ON UPDATE CASCADE
);