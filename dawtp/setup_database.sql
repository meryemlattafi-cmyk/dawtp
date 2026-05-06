-- Database setup for Nail Salon project
-- Run this file using MySQL command line or import via phpMyAdmin

-- Create database
CREATE DATABASE IF NOT EXISTS test;
USE test;

-- Create users table (for registration)
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    firstname VARCHAR(50) NOT NULL,
    lastname VARCHAR(50) NOT NULL,
    age INT,
    wilaya VARCHAR(10),
    phone VARCHAR(20),
    address TEXT,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create cammande_produit table (for orders)
CREATE TABLE IF NOT EXISTS cammande_produit (
    id INT AUTO_INCREMENT PRIMARY KEY,
    Id_client INT NOT NULL,
    vandeur_prod VARCHAR(100),
    Prix_prod DECIMAL(10,2),
    Ref_prod VARCHAR(100),
    Colr_prod VARCHAR(50),
    Qant_prod INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (Id_client) REFERENCES users(id)
);