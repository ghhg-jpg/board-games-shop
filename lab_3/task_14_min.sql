USE `board_games_shop`;

-- Завдання 14. Агрегатна функція MIN()
-- Знайти найнижчу ціну товару.
SELECT MIN(`price`) AS `min_price` FROM `Products`;
