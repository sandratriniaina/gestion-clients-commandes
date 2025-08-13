-- 1. Total des ventes par client
SELECT c.nom, SUM(p.prix * cp.quantite) AS total_ventes
FROM Clients c
JOIN Commandes co ON c.id = co.client_id
JOIN Commandes_Produits cp ON co.id = cp.commande_id
JOIN Produits p ON cp.produit_id = p.id
GROUP BY c.nom
ORDER BY total_ventes DESC;

-- 2. Produits les plus vendus
SELECT p.nom, SUM(cp.quantite) AS total_vendu
FROM Produits p
JOIN Commandes_Produits cp ON p.id = cp.produit_id
GROUP BY p.nom
ORDER BY total_vendu DESC;

-- 3. Détail des commandes avec client et total
SELECT co.id AS commande_id, c.nom AS client, co.date_commande,
       SUM(p.prix * cp.quantite) AS total_commande
FROM Commandes co
JOIN Clients c ON co.client_id = c.id
JOIN Commandes_Produits cp ON co.id = cp.commande_id
JOIN Produits p ON cp.produit_id = p.id
GROUP BY co.id, c.nom, co.date_commande
ORDER BY co.date_commande;
