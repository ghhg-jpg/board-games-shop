USE `board_games_shop`;

-- Завдання 8. Фільтрація WHERE з LIKE
-- Знайти користувачів з поштою Gmail.
SELECT * FROM `Users`
WHERE `email` LIKE '%@gmail.com';
