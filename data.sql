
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

