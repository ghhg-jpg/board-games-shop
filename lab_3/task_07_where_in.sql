USE `board_games_shop`;

-- Завдання 7. Фільтрація WHERE з IN
-- Знайти відправлені та виконані замовлення.
SELECT * FROM `Orders`
WHERE `status` IN ('shipped', 'completed');
