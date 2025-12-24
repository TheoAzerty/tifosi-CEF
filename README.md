# Projet Base de Données – Tifosi

Ce dépôt contient le projet de base de données MySQL réalisé dans le cadre d’un devoir pour la formation CEF.

Le projet consiste à concevoir, alimenter et interroger une base de données pour la gestion de focaccias, boissons, ingrédients, menus et clients.

---

## 📁 Contenu du dépôt

| Fichier | Description |
|---------|-------------|
| `01_creation_schema_tifosi.sql` | Script SQL de création du schéma de la base de données (`tifosi`) |
| `02_insertion_donnees_tifosi.sql` | Script SQL pour insérer les données de test à partir des fichiers Excel fournis |
| `03_requetes_test_tifosi.sql` | Script SQL contenant les 10 requêtes de test demandées avec résultats et commentaires |

---

## 🗃 Structure de la base

La base de données `tifosi` est composée des tables principales suivantes :

- `ingredient`
- `focaccia`
- `boisson`
- `marque`
- `menu`
- `client`

Et des tables de relation :

- `comprend` (relation entre focaccias et ingrédients)
- `est_constitue` (relation entre menus et focaccias)
- `contient` (relation entre menus et boissons)
- `achete` (relation entre clients et menus)

---

## 🚀 Instructions d’installation

1. Ouvrir MySQL (ou MySQL Workbench / phpMyAdmin / autre outil SQL)
2. Exécuter le script `01_creation_schema_tifosi.sql` pour créer la base et les tables.
3. Exécuter le script `02_insertion_donnees_tifosi.sql` pour insérer les données de test.
4. Exécuter le script `03_requetes_test_tifosi.sql` pour tester les requêtes demandées.

---

## 📄 Résultats attendus

Chaque requête du script 03 affiche des résultats attendus et un commentaire explicatif. Ils ont été construits pour être cohérents avec les données insérées dans la base.

---

## 📌 Remarques

Ce projet a été réalisé conformément à l’architecture conceptuelle fournie dans la consigne, ainsi qu’à l’aide des fichiers de données Excel fournis (`focaccia.xlsx`, `ingredient.xlsx`, `marque.xlsx`, `boisson.xlsx`).  
Le code SQL a été vérifié pour être exécuté sans erreur dans un environnement MySQL 8.x.

---

## 🧑‍💻 Auteur
**Théo** – Projet réalisé dans le cadre d’une formation (CEF).
