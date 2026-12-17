
-- =====================================================
-- FLORADESK
-- 1. SUPPRESSION DES TABLES (ordre inverse)
-- =====================================================

USE floradesk;

DROP TABLE IF EXISTS ligne_commande;
DROP TABLE IF EXISTS fournir;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS plants;
DROP TABLE IF EXISTS clients;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS categories;


-- =====================================================
-- 2. TABLE CATEGORIES
-- =====================================================

CREATE TABLE categories (
    id_categorie INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL UNIQUE
);

-- =====================================================
-- 3. TABLE SUPPLIERS
-- =====================================================

CREATE TABLE suppliers (
    id_fournisseur INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    ville VARCHAR(100) NOT NULL,
    telephone VARCHAR(20) NOT NULL
);


-- =====================================================
-- 4. TABLE CLIENTS
-- =====================================================

CREATE TABLE clients (
    id_client INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    ville VARCHAR(100) NOT NULL,
    telephone VARCHAR(20) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE
);


-- =====================================================
-- 5. TABLE PLANTS
-- =====================================================

CREATE TABLE plants (
    id_plante INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prix_vente DECIMAL(8,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    seuil_alerte INT NOT NULL DEFAULT 5,
    id_categorie INT NOT NULL,

    CONSTRAINT chk_prix_vente
        CHECK (prix_vente > 0),

    CONSTRAINT chk_stock
        CHECK (stock >= 0),

    CONSTRAINT chk_seuil_alerte
        CHECK (seuil_alerte >= 0),

    CONSTRAINT fk_plants_categories
        FOREIGN KEY (id_categorie)
        REFERENCES categories(id_categorie)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);



