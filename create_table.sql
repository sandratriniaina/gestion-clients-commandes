-- Création des tables pour la gestion des clients et commandes (PostgreSQL)

CREATE TABLE Clients (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    telephone VARCHAR(20)
);

CREATE TABLE Produits (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prix NUMERIC(10,2) NOT NULL
);

CREATE TABLE Commandes (
    id SERIAL PRIMARY KEY,
    client_id INT NOT NULL REFERENCES Clients(id) ON DELETE CASCADE,
    date_commande DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE Commandes_Produits (
    commande_id INT NOT NULL REFERENCES Commandes(id) ON DELETE CASCADE,
    produit_id INT NOT NULL REFERENCES Produits(id) ON DELETE CASCADE,
    quantite INT NOT NULL CHECK (quantite > 0),
    PRIMARY KEY (commande_id, produit_id)
);
