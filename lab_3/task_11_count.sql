USE `board_games_shop`;

-- Завдання 11. Агрегатна функція COUNT()
-- Порахувати кількість товарів у кожній категорії.
SELECT `category_id`, COUNT(*) AS `total_products`
FROM `Products`
GROUP BY `category_id`;
