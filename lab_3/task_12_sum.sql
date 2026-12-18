USE `board_games_shop`;

-- Завдання 12. Агрегатна функція SUM()
-- Обчислити загальну вартість товарів на складі.
SELECT SUM(`price` * `stock_quantity`) AS `total_stock_value`
FROM `Products`;
