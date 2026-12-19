
USE floradesk;

-- 1. Liste des plantes avec leur categorie
SELECT plants.nom, categories.nom AS categorie
FROM plants
JOIN categories
ON plants.id_categorie = categories.id_categorie
ORDER BY plants.nom;


-- 2. Plantes en stock critique
SELECT nom, stock, seuil_alerte
FROM plants
WHERE stock <= seuil_alerte;


-- 3. Nombre de plantes par categorie, meme les categories vides
SELECT categories.nom, COUNT(plants.id_plante) AS nombre_plantes
FROM categories
LEFT JOIN plants
ON categories.id_categorie = plants.id_categorie
GROUP BY categories.id_categorie, categories.nom;


-- 4. Valeur du stock par categorie
SELECT categories.nom,
       SUM(plants.prix_vente * plants.stock) AS valeur_stock
FROM categories
LEFT JOIN plants
ON categories.id_categorie = plants.id_categorie
GROUP BY categories.id_categorie, categories.nom;


-- 5. Plantes jamais commandees
SELECT plants.nom
FROM plants
LEFT JOIN ligne_commande
ON plants.id_plante = ligne_commande.id_plante
WHERE ligne_commande.id_plante IS NULL;


-- 6. Clients qui n'ont jamais commande
SELECT clients.nom, clients.email
FROM clients
LEFT JOIN orders
ON clients.id_client = orders.id_client
WHERE orders.id_commande IS NULL;


-- 7. Detail d'une commande
SELECT plants.nom, ligne_commande.quantite,
       ligne_commande.prix_unitaire,
       ligne_commande.quantite * ligne_commande.prix_unitaire AS sous_total
FROM ligne_commande
JOIN plants
ON ligne_commande.id_plante = plants.id_plante
WHERE ligne_commande.id_commande = 1;


-- 8. Total de chaque commande
SELECT orders.id_commande,
       SUM(ligne_commande.quantite * ligne_commande.prix_unitaire) AS total
FROM orders
JOIN ligne_commande
ON orders.id_commande = ligne_commande.id_commande
GROUP BY orders.id_commande;


-- 9. Chiffre d'affaires par ville (commandes livrees)
SELECT clients.ville,
       SUM(ligne_commande.quantite * ligne_commande.prix_unitaire) AS chiffre_affaires
FROM clients
JOIN orders ON clients.id_client = orders.id_client
JOIN ligne_commande ON orders.id_commande = ligne_commande.id_commande
WHERE orders.statut = 'livree'
GROUP BY clients.ville;


-- 10. Les 3 plantes les plus vendues
SELECT plants.nom, SUM(ligne_commande.quantite) AS quantite_vendue
FROM plants
JOIN ligne_commande
ON plants.id_plante = ligne_commande.id_plante
GROUP BY plants.id_plante, plants.nom
ORDER BY quantite_vendue DESC
LIMIT 3;


-- 11. Fournisseur le moins cher pour chaque plante
SELECT plants.nom AS plante,
       suppliers.nom AS fournisseur,
       fournir.prix_achat
FROM fournir
JOIN plants ON fournir.id_plante = plants.id_plante
JOIN suppliers ON fournir.id_fournisseur = suppliers.id_fournisseur
ORDER BY plants.nom, fournir.prix_achat;


-- 12. Marge de chaque plante
SELECT plants.nom,
       plants.prix_vente,
       MIN(fournir.prix_achat) AS prix_achat,
       plants.prix_vente - MIN(fournir.prix_achat) AS marge
FROM plants
JOIN fournir ON plants.id_plante = fournir.id_plante
GROUP BY plants.id_plante, plants.nom, plants.prix_vente;


-- 13. Client qui a depense le plus
SELECT clients.nom,
       SUM(ligne_commande.quantite * ligne_commande.prix_unitaire) AS total_depense
FROM clients
JOIN orders ON clients.id_client = orders.id_client
JOIN ligne_commande ON orders.id_commande = ligne_commande.id_commande
GROUP BY clients.id_client, clients.nom
ORDER BY total_depense DESC
LIMIT 1;


-- 14. Vue des plantes en stock critique
CREATE VIEW v_stock_critique AS
SELECT nom, stock, seuil_alerte
FROM plants
WHERE stock <= seuil_alerte;


-- Pour afficher la vue
SELECT * FROM v_stock_critique;


-- 15. INSERT, UPDATE et DELETE

-- INSERT
INSERT INTO categories (nom)
VALUES ('Test');

-- UPDATE
UPDATE categories
SET nom = 'Test modifie'
WHERE nom = 'Test';

-- DELETE
DELETE FROM categories
WHERE nom = 'Test modifie';


-- 16. Liste des clients par ville
SELECT nom, ville
FROM clients
ORDER BY ville;


-- 17. Liste des fournisseurs
SELECT nom, ville, telephone
FROM suppliers;


-- 18. Nombre de commandes par statut
SELECT statut, COUNT(*) AS nombre
FROM orders
GROUP BY statut;


-- 19. Prix de vente moyen des plantes
SELECT AVG(prix_vente) AS prix_moyen
FROM plants;


-- 20. Plantes avec un prix de vente superieur a 100 DH
SELECT nom, prix_vente
FROM plants
WHERE prix_vente > 100
ORDER BY prix_vente DESC;
