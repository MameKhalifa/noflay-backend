-- Script d'initialisation de la base de données MySQL
-- Exécuter: mysql -u root -p < init_db.sql

CREATE DATABASE IF NOT EXISTS noflay_db;
USE noflay_db;

CREATE TABLE IF NOT EXISTS demo_requests (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    prenom VARCHAR(100) NOT NULL,
    nom VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    telephone VARCHAR(50) NOT NULL,
    poste VARCHAR(100) NOT NULL,
    entreprise VARCHAR(255) NOT NULL,
    pays VARCHAR(100) NOT NULL,
    ip_address VARCHAR(45),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Afficher la structure de la table
DESCRIBE demo_requests;
