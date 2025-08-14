Conception et implémentation d’une base de données relationnelle SQL pour centraliser les informations clients et commandes, avec génération de rapports sur les ventes et optimisation du suivi du chiffre d’affaires.


Étape 1 : Planification et modélisation

Définir les besoins :
- Gérer les clients : nom, email, téléphone
- Gérer les commandes : date,client associé,produits associé
- Gérer les produits : nom , prix



Identifier les tables principales :Clients,Produits,Commandes
Commandes_Produits (table de liaison pour les produits d’une commande)

Définir les relations
- Un client peut passer plusieurs commandes,
  mais chaque commande appartient à un seul client.
- Une commande peut contenir plusieurs produits,
  et un produit peut apparaître dans plusieurs commandes

Etape 2 : Création de la base de données
créer le fichier : create_table.sql

Etape 3 : Ajout de donnée de test
créer le fichier insert_data.sql

Etape 4 : Requete SQL pour l'Analyser
créer le fichier queries.sql
