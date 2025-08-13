CREATE TABLE Clients (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(100),
    email VARCHAR(100),
    telephone VARCHAR(20)
);

CREATE TABLE Produits (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(100),
    prix NUMERIC(10,2)
);

CREATE TABLE Commandes (
    id SERIAL PRIMARY KEY,
    client_id INT REFERENCES Clients(id),
    date_commande DATE
);

CREATE TABLE Commandes_Produits (
    commande_id INT REFERENCES Commandes(id),
    produit_id INT REFERENCES Produits(id),
    quantite INT,
    PRIMARY KEY (commande_id, produit_id)
);
