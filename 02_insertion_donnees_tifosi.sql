USE tifosi;

-- =========================
-- INGREDIENTS
-- =========================
INSERT INTO ingredient (nom) VALUES
('ail'),
('ananas'),
('basilic'),
('champignon'),
('emmental'),
('gorgonzola'),
('jambon'),
('lardons'),
('mozzarella'),
('poulet'),
('saumon'),
('tomate');

-- =========================
-- FOCACCIAS
-- =========================
INSERT INTO focaccia (nom, prix) VALUES
('Mozaccia', 9.80),
('Gorgonzollaccia', 10.80),
('Raclaccia', 8.90),
('Emmentalaccia', 9.80),
('Tradizione', 8.90),
('Hawaienne', 11.20),
('Américaine', 10.80),
('Paysanne', 12.80);

-- =========================
-- RELATION COMPREND
-- (composition réelle issue des fichiers)
-- =========================
INSERT INTO comprend VALUES
-- Mozaccia
(1, 9, 1), (1, 12, 1), (1, 3, 1),
-- Gorgonzollaccia
(2, 6, 1), (2, 9, 1), (2, 12, 1),
-- Raclaccia
(3, 4, 1), (3, 9, 1), (3, 12, 1),
-- Emmentalaccia
(4, 5, 1), (4, 9, 1), (4, 12, 1),
-- Tradizione
(5, 1, 1), (5, 3, 1), (5, 12, 1),
-- Hawaienne
(6, 2, 1), (6, 10, 1), (6, 12, 1),
-- Américaine
(7, 8, 1), (7, 10, 1), (7, 12, 1),
-- Paysanne
(8, 4, 1), (8, 8, 1), (8, 12, 1);

-- =========================
-- MARQUES
-- =========================
INSERT INTO marque (nom) VALUES
('Coca-cola'),
('Cristalline'),
('Monster'),
('Pepsico');

-- =========================
-- BOISSONS
-- =========================
INSERT INTO boisson (nom, id_marque) VALUES
('Coca-cola original', 1),
('Fanta citron', 4),
('Pepsi Max Zero', 4),
('Monster Energy Ultra Gold', 3),
('Eau de source', 2);
