TRUNCATE TABLE transaction_item, price_history, collection_item, transactions, collection,
card, card_set, app_user RESTART IDENTITY CASCADE;

INSERT INTO app_user (name, email, password_hash) VALUES
('Luka Doncic', 'luka.don@example.com', 'hash_luka_123'),
('Stephen Curry', 'stephen.curry@example.com', 'hash_steph_123'),
('Kyrie Irving', 'kyrie.irving@example.com', 'hash_kyrie_123'),
('LeBron James', 'lebron.james@example.com', 'hash_lebron_123');

INSERT INTO card_set (set_name, release_date) VALUES
('Evolving Skies', '2021-08-27'),
('Scarlet & Violet 151', '2023-09-22'),
('Paldea Evolved', '2023-06-09'),
('Crown Zenith', '2023-01-20'),
('Obsidian Flames', '2023-08-11');

INSERT INTO card (set_id, card_name, card_number, rarity) VALUES
(1, 'Rayquaza VMAX', '218/203', 'Secret Rare'),
(1, 'Umbreon VMAX', '215/203', 'Secret Rare'),
(1, 'Dragonite V', '192/203', 'Alternate Art'),
(2, 'Charizard ex', '006/165', 'Double Rare'),
(2, 'Pikachu', '025/165', 'Common'),
(2, 'Mew ex', '151/165', 'Ultra Rare'),
(3, 'Iono', '269/193', 'Special Illustration Rare'),
(3, 'Magikarp', '203/193', 'Illustration Rare'),
(4, 'Giratina VSTAR', 'GG69/GG70', 'Gold Rare'),
(4, 'Suicune V', 'GG38/GG70', 'Galarian Gallery'),
(5, 'Charizard ex', '125/197', 'Special Illustration Rare'),
(5, 'Ninetales', '199/197', 'Illustration Rare');

INSERT INTO collection (user_id, collection_name) VALUES
(1, 'Main Binder'),
(1, 'Trade Binder'),
(2, 'Personal Collection'),
(3, 'Vault'),
(4, 'Favorites');

INSERT INTO collection_item (collection_id, card_id, quantity, card_condition) VALUES
(1, 1, 1, 'PSA 10'),
(1, 4, 2, 'Raw'),
(1, 6, 1, 'Raw'),
(2, 5, 4, 'Raw'),
(2, 8, 1, 'PSA 9'),
(2, 12, 1, 'Raw'),
(3, 2, 1, 'PSA 10'),
(3, 7, 1, 'Raw'),
(3, 4, 1, 'Raw'),
(4, 9, 1, 'PSA 10'),
(4, 3, 1, 'PSA 9'),
(5, 10, 1, 'Raw'),
(5, 11, 1, 'Raw');

INSERT INTO price_history (card_id, market_price, captured_at, source) VALUES
(1, 350.00, '2026-03-20 10:00:00', 'TCGplayer'),
(1, 375.00, '2026-04-01 10:00:00', 'TCGplayer'),
(2, 1200.00, '2026-03-20 11:00:00', 'eBay'),
(2, 1275.00, '2026-04-01 11:00:00', 'eBay'),
(3, 145.00, '2026-04-01 09:00:00', 'TCGplayer'),
(4, 55.00, '2026-03-25 09:30:00', 'TCGplayer'),
(4, 61.50, '2026-04-01 09:30:00', 'TCGplayer'),
(5, 0.75, '2026-04-01 08:00:00', 'TCGplayer'),
(6, 24.00, '2026-04-01 08:30:00', 'TCGplayer'),
(7, 140.00, '2026-04-01 13:00:00', 'eBay'),
(8, 180.00, '2026-04-01 13:30:00', 'eBay'),
(9, 95.00, '2026-03-20 14:00:00', 'TCGplayer'),
(9, 102.00, '2026-04-01 14:00:00', 'TCGplayer'),
(10, 28.00, '2026-04-01 15:00:00', 'TCGplayer'),
(11, 89.00, '2026-04-01 16:00:00', 'eBay'),
(12, 14.50, '2026-04-01 16:30:00', 'TCGplayer');

INSERT INTO transactions (user_id, transaction_type, transaction_date, total_value, notes)
VALUES
(1, 'Sale', '2026-04-02', 3.00, 'Sold extra Pikachu cards locally'),
(2, 'Trade', '2026-04-03', 195.00, 'Traded Iono and Charizard ex'),
(3, 'Sale', '2026-04-04', 102.00, 'Sold Giratina VSTAR online'),
(4, 'Trade', '2026-04-05', 42.50, 'Traded Ninetales for other cards');

INSERT INTO transaction_item (transaction_id, card_id, quantity, item_value) VALUES
(1, 5, 4, 3.00),
(2, 7, 1, 140.00),
(2, 4, 1, 55.00),
(3, 9, 1, 102.00),
(4, 12, 1, 14.50),
(4, 10, 1, 28.00);