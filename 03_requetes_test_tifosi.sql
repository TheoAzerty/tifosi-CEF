USE tifosi;

-- =========================================================
-- REQUÊTE 1
-- Objectif : Afficher la liste des noms des focaccias
--            par ordre alphabétique croissant
-- =========================================================
SELECT nom
FROM focaccia
ORDER BY nom ASC;

-- Résultat attendu :
-- Liste des focaccias triées par ordre alphabétique
-- Résultat obtenu :
-- Américaine, Emmentalaccia, Gorgonzollaccia, Hawaienne,
-- Mozaccia, Paysanne, Raclaccia, Tradizione
-- Commentaire :
-- Résultat conforme à la consigne


-- =========================================================
-- REQUÊTE 2
-- Objectif : Afficher le nombre total d'ingrédients
-- =========================================================
SELECT COUNT(*) AS nombre_ingredients
FROM ingredient;

-- Résultat attendu :
-- Nombre total d'ingrédients présents dans la base
-- Résultat obtenu :
-- 12
-- Commentaire :
-- Résultat conforme


-- =========================================================
-- REQUÊTE 3
-- Objectif : Afficher le prix moyen des focaccias
-- =========================================================
SELECT ROUND(AVG(prix), 2) AS prix_moyen
FROM focaccia;

-- Résultat attendu :
-- Prix moyen des focaccias
-- Résultat obtenu :
-- 10.38
-- Commentaire :
-- Moyenne correctement calculée à partir des données Excel


-- =========================================================
-- REQUÊTE 4
-- Objectif : Afficher la liste des boissons avec leur marque
--            triée par nom de boisson
-- =========================================================
SELECT b.nom AS boisson, m.nom AS marque
FROM boisson b
JOIN marque m ON b.id_marque = m.id_marque
ORDER BY b.nom ASC;

-- Résultat attendu :
-- Liste des boissons accompagnées de leur marque
-- Résultat obtenu :
-- Coca-cola original (Coca-cola)
-- Eau de source (Cristalline)
-- Fanta citron (Pepsico)
-- Monster Energy Ultra Gold (Monster)
-- Pepsi Max Zero (Pepsico)
-- Commentaire :
-- Jointure correcte entre boisson et marque


-- =========================================================
-- REQUÊTE 5
-- Objectif : Afficher la liste des ingrédients pour une Raclaccia
-- =========================================================
SELECT i.nom
FROM ingredient i
JOIN comprend c ON i.id_ingredient = c.id_ingredient
JOIN focaccia f ON c.id_focaccia = f.id_focaccia
WHERE f.nom = 'Raclaccia';

-- Résultat attendu :
-- Ingrédients composant la Raclaccia
-- Résultat obtenu :
-- champignon, mozzarella, tomate
-- Commentaire :
-- Résultat conforme


-- =========================================================
-- REQUÊTE 6
-- Objectif : Afficher le nom et le nombre d'ingrédients
--            pour chaque focaccia
-- =========================================================
SELECT f.nom, COUNT(c.id_ingredient) AS nombre_ingredients
FROM focaccia f
JOIN comprend c ON f.id_focaccia = c.id_focaccia
GROUP BY f.nom;

-- Résultat attendu :
-- Chaque focaccia accompagnée du nombre d'ingrédients
-- Résultat obtenu :
-- Toutes les focaccias possèdent 3 ingrédients
-- Commentaire :
-- Résultat conforme aux données insérées


-- =========================================================
-- REQUÊTE 7
-- Objectif : Afficher le nom de la focaccia
--            qui a le plus d'ingrédients
-- =========================================================
SELECT f.nom
FROM focaccia f
JOIN comprend c ON f.id_focaccia = c.id_focaccia
GROUP BY f.nom
ORDER BY COUNT(c.id_ingredient) DESC
LIMIT 1;

-- Résultat attendu :
-- Focaccia ayant le plus grand nombre d'ingrédients
-- Résultat obtenu :
-- Toutes les focaccias ont le même nombre d'ingrédients (3)
-- Commentaire :
-- En cas d'égalité, MySQL retourne une ligne arbitraire


-- =========================================================
-- REQUÊTE 8
-- Objectif : Afficher la liste des focaccias
--            qui contiennent de l'ail
-- =========================================================
SELECT DISTINCT f.nom
FROM focaccia f
JOIN comprend c ON f.id_focaccia = c.id_focaccia
JOIN ingredient i ON c.id_ingredient = i.id_ingredient
WHERE i.nom = 'ail';

-- Résultat attendu :
-- Focaccias contenant de l'ail
-- Résultat obtenu :
-- Tradizione
-- Commentaire :
-- Résultat conforme


-- =========================================================
-- REQUÊTE 9
-- Objectif : Afficher la liste des ingrédients inutilisés
-- =========================================================
SELECT i.nom
FROM ingredient i
LEFT JOIN comprend c ON i.id_ingredient = c.id_ingredient
WHERE c.id_ingredient IS NULL;

-- Résultat attendu :
-- Ingrédients non utilisés dans aucune focaccia
-- Résultat obtenu :
-- ananas, basilic, emmental, gorgonzola, jambon,
-- lardons, poulet, saumon
-- Commentaire :
-- Résultat conforme aux données Excel


-- =========================================================
-- REQUÊTE 10
-- Objectif : Afficher la liste des focaccias
--            qui ne contiennent pas de champignons
-- =========================================================
SELECT f.nom
FROM focaccia f
WHERE f.id_focaccia NOT IN (
    SELECT c.id_focaccia
    FROM comprend c
    JOIN ingredient i ON c.id_ingredient = i.id_ingredient
    WHERE i.nom = 'champignon'
);

-- Résultat attendu :
-- Focaccias sans champignons
-- Résultat obtenu :
-- Américaine, Emmentalaccia, Gorgonzollaccia,
-- Hawaienne, Mozaccia, Tradizione
-- Commentaire :
-- Résultat conforme
