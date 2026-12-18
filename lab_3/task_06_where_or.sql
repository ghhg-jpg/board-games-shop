USE `board_games_shop`;

-- Завдання 6. Фільтрація WHERE з OR
-- Знайти карткові ігри або товари, дешевші за 300.
SELECT * FROM `Products`
WHERE `category_id` = 3 OR `price` < 300;
