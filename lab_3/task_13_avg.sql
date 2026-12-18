USE `board_games_shop`;

-- Завдання 13. Агрегатна функція AVG()
-- Знайти середню ціну товарів категорії «Сімейні ігри».
SELECT ROUND(AVG(`price`), 2) AS `average_price`
FROM `Products`
WHERE `category_id` = 2;
