USE `board_games_shop`;

-- Завдання 21. Об’єднання вибірок (UNION)
-- Створити спільний список користувачів і категорій.
SELECT u.`name` AS `item_name`, 'User' AS `item_type` FROM `Users` AS u
UNION
SELECT c.`name` AS `item_name`, 'Category' AS `item_type` FROM `Categories` AS c
ORDER BY `item_type`, `item_name`;
