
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
-- 3. TABLE SUPPLIERS
-- =====================================================

CREATE TABLE suppliers (
    id_fournisseur INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    ville VARCHAR(100) NOT NULL,
    telephone VARCHAR(20) NOT NULL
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

    CONSTRAINT chk_prix_vente CHECK (prix_vente > 0),
    CONSTRAINT chk_stock CHECK (stock >= 0),
    CONSTRAINT chk_seuil_alerte CHECK (seuil_alerte >= 0),

    CONSTRAINT fk_plants_categories
        FOREIGN KEY (id_categorie)
         REFERENCES categories(id_categorie) ON DELETE RESTRICT ON UPDATE CASCADE
);


-- =====================================================
-- 6. TABLE ORDERS
-- =====================================================

CREATE TABLE orders (
    id_commande INT AUTO_INCREMENT PRIMARY KEY,
    date_commande DATE NOT NULL,
    statut VARCHAR(20) NOT NULL DEFAULT 'en attente',
    id_client INT NOT NULL,

    CONSTRAINT chk_statut CHECK (statut IN ('en attente', 'livree', 'annulee')),

    CONSTRAINT fk_orders_clients
     FOREIGN KEY (id_client) REFERENCES clients(id_client) ON DELETE RESTRICT ON UPDATE CASCADE
);


-- =====================================================
-- 7. TABLE FOURNIR (N-N)
-- =====================================================

CREATE TABLE fournir (
    id_fournisseur INT NOT NULL,
    id_plante INT NOT NULL,
    prix_achat DECIMAL(8,2) NOT NULL,

    PRIMARY KEY (id_fournisseur, id_plante),

    CONSTRAINT chk_prix_achat CHECK (prix_achat > 0),

    CONSTRAINT fk_fournir_suppliers FOREIGN KEY (id_fournisseur) REFERENCES suppliers(id_fournisseur)
        ON DELETE RESTRICT ON UPDATE CASCADE,

    CONSTRAINT fk_fournir_plants  FOREIGN KEY (id_plante) REFERENCES plants(id_plante)
        ON DELETE RESTRICT ON UPDATE CASCADE
);


-- =====================================================
-- 8. TABLE LIGNE_COMMANDE (N-N)
-- =====================================================

CREATE TABLE ligne_commande (
    id_commande INT NOT NULL,
    id_plante INT NOT NULL,
    quantite INT NOT NULL,
    prix_unitaire DECIMAL(8,2) NOT NULL,

    PRIMARY KEY (id_commande, id_plante),

    CONSTRAINT chk_quantite CHECK (quantite >= 1),
    CONSTRAINT chk_prix_unitaire CHECK (prix_unitaire > 0),

    CONSTRAINT fk_ligne_orders
        FOREIGN KEY (id_commande) REFERENCES orders(id_commande)
        ON DELETE RESTRICT ON UPDATE CASCADE,

    CONSTRAINT fk_ligne_plants
        FOREIGN KEY (id_plante) REFERENCES plants(id_plante)
         ON DELETE RESTRICT ON UPDATE CASCADE
);
