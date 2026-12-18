USE `board_games_shop`;

-- Завдання 15. Агрегатна функція MAX()
-- Знайти найвищу ціну товару.
SELECT MAX(`price`) AS `max_price` FROM `Products`;
