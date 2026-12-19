
-- =====================================================
-- FLORADESK
-- DONNEES DE TEST
-- =====================================================

USE floradesk;


-- =====================================================
-- 1. CATEGORIES (5)
-- =====================================================

INSERT INTO categories (nom) VALUES
('Plantes vertes'),
('Plantes fleuries'),
('Cactus et succulentes'),
('Arbres et arbustes'),
('Plantes aromatiques');


-- =====================================================
-- 2. SUPPLIERS (4)
-- =====================================================

INSERT INTO suppliers (nom, ville, telephone) VALUES
('Green Supply', 'Kenitra', '0611111111'),
('Nature Plus', 'Rabat', '0622222222'),
('Plant World', 'Casablanca', '0633333333'),
('Jardin Pro', 'Sale', '0644444444');


-- =====================================================
-- 3. CLIENTS (8)
-- =====================================================

INSERT INTO clients (nom, ville, telephone, email) VALUES
('Ahmed Benali', 'Kenitra', '0651111111', 'ahmed@gmail.com'),
('Sara Amrani', 'Rabat', '0652222222', 'sara@gmail.com'),
('Youssef Alaoui', 'Casablanca', '0653333333', 'youssef@gmail.com'),
('Salma Idrissi', 'Sale', '0654444444', 'salma@gmail.com'),
('Omar Tazi', 'Kenitra', '0655555555', 'omar@gmail.com'),
('Imane Fassi', 'Rabat', '0656666666', 'imane@gmail.com'),
('Mehdi Karim', 'Tangier', '0657777777', 'mehdi@gmail.com'),
('Nadia Bennis', 'Marrakech', '0658888888', 'nadia@gmail.com');


-- =====================================================
-- 4. PLANTS (15)
-- La categorie 5 reste volontairement vide
-- =====================================================

INSERT INTO plants
(nom, prix_vente, stock, seuil_alerte, id_categorie)
VALUES
('Monstera Deliciosa', 150.00, 12, 5, 1),
('Ficus Elastica', 120.00, 3, 5, 1),
('Areca Palm', 180.00, 8, 4, 1),
('Pothos', 65.00, 20, 5, 1),

('Rose Rouge', 25.00, 4, 5, 2),
('Orchidee', 90.00, 2, 5, 2),
('Hibiscus', 75.00, 10, 3, 2),
('Lavande', 45.00, 15, 5, 2),

('Cactus Golden', 55.00, 30, 8, 3),
('Aloe Vera', 40.00, 6, 5, 3),
('Echeveria', 35.00, 2, 5, 3),

('Olivier', 250.00, 5, 2, 4),
('Citronnier', 190.00, 7, 3, 4),
('Laurier Rose', 85.00, 10, 4, 4),

('Basilic', 20.00, 18, 5, 4);


-- =====================================================
-- 5. ORDERS (10)
-- Le client 8 n'a volontairement aucune commande
-- =====================================================

INSERT INTO orders (date_commande, statut, id_client) VALUES
('2026-12-01', 'livree', 1),
('2026-12-02', 'livree', 2),
('2026-12-03', 'en attente', 3),
('2026-12-04', 'livree', 1),
('2026-12-05', 'annulee', 4),
('2026-12-06', 'livree', 5),
('2026-12-07', 'en attente', 6),
('2026-12-08', 'livree', 7),
('2026-12-09', 'livree', 2),
('2026-12-10', 'annulee', 3);


-- =====================================================
-- 6. FOURNIR (liaison entre suppliers et plants)
-- =====================================================

INSERT INTO fournir (id_fournisseur, id_plante, prix_achat) VALUES
(1, 1, 90.00),
(2, 1, 95.00),
(1, 2, 70.00),
(3, 2, 75.00),
(2, 3, 110.00),
(4, 3, 115.00),
(1, 4, 35.00),
(3, 5, 12.00),
(4, 5, 14.00),
(2, 6, 55.00),
(3, 7, 40.00),
(1, 8, 22.00),
(4, 9, 30.00),
(2, 10, 20.00),
(3, 11, 18.00),
(1, 12, 170.00),
(4, 13, 130.00),
(2, 14, 50.00),
(3, 15, 10.00);


-- =====================================================
-- 7. LIGNE_COMMANDE (liaison entre orders et plants)
-- =====================================================

INSERT INTO ligne_commande
(id_commande, id_plante, quantite, prix_unitaire)
VALUES
(1, 1, 2, 150.00),
(1, 5, 4, 25.00),

(2, 2, 1, 120.00),
(2, 6, 2, 90.00),

(3, 3, 2, 180.00),
(3, 9, 3, 55.00),

(4, 1, 1, 145.00),
(4, 4, 5, 65.00),

(5, 7, 2, 75.00),

(6, 10, 3, 40.00),
(6, 12, 1, 250.00),

(7, 8, 4, 45.00),
(7, 11, 2, 35.00),

(8, 13, 2, 190.00),
(8, 14, 3, 85.00),

(9, 1, 1, 150.00),
(9, 2, 2, 120.00),

(10, 5, 3, 25.00),
(10, 9, 2, 55.00);
