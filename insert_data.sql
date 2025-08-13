-- Insertion des données de test

INSERT INTO Clients (nom, email, telephone) VALUES
('Alice Dupont', 'alice@example.com', '0123456789'),
('Bob Martin', 'bob@example.com', '0987654321'),
('Charlie Durand', 'charlie@example.com', '0678901234');

INSERT INTO Produits (nom, prix) VALUES
('Produit A', 10.50),
('Produit B', 25.00),
('Produit C', 5.99);

INSERT INTO Commandes (client_id, date_commande) VALUES
(1, '2025-08-10'),
(2, '2025-08-11'),
(1, '2025-08-12');

INSERT INTO Commandes_Produits (commande_id, produit_id, quantite) VALUES
(1, 1, 2),  -- Alice commande 2 x Produit A
(1, 2, 1),  -- Alice commande 1 x Produit B
(2, 3, 4),  -- Bob commande 4 x Produit C
(3, 1, 1),  -- Alice commande 1 x Produit A
(3, 2, 2);  -- Alice commande 2 x Produit B
