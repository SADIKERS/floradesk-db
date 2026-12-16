# floradesk-db

## Modèle des tables

### 1. CATEGORIE
- `id_categorie` (PK)
- `nom` (UNIQUE)

### 2. PLANTE
- `id_plante` (PK)
- `nom`
- `prix_vente`
- `stock`
- `seuil_alerte`
- `id_categorie` (FK → CATEGORIE.id_categorie)

### 3. FOURNISSEUR
- `id_fournisseur` (PK)
- `nom`
- `ville`
- `telephone`

### 4. CLIENT
- `id_client` (PK)
- `nom`
- `ville`
- `telephone`
- `email` (UNIQUE)

### 5. COMMANDE
- `id_commande` (PK)
- `date_commande`
- `statut`
- `id_client` (FK → CLIENT.id_client)

### 6. FOURNIR
- `id_fournisseur` (PK, FK → FOURNISSEUR.id_fournisseur)
- `id_plante` (PK, FK → PLANTE.id_plante)
- `prix_achat`

### 7. LIGNE_COMMANDE
- `id_commande` (PK, FK → COMMANDE.id_commande)
- `id_plante` (PK, FK → PLANTE.id_plante)
- `quantite`
- `prix_unitaire`