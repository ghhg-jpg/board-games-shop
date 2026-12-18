USE `board_games_shop`;

-- Завдання 5. Фільтрація WHERE з AND
-- Знайти сімейні ігри, дешевші за 1500.
SELECT * FROM `Products`
WHERE `category_id` = 2 AND `price` < 1500;
