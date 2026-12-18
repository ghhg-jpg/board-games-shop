USE `board_games_shop`;

-- Завдання 5. Фільтрація WHERE з AND
-- Знайти сімейні ігри, дешевші за 1500.
SELECT * FROM `Products`
WHERE `category_id` = 2 AND `price` < 1500;

-- Завдання 6. Фільтрація WHERE з OR
-- Знайти карткові ігри або товари, дешевші за 300.
SELECT * FROM `Products`
WHERE `category_id` = 3 OR `price` < 300;

-- Завдання 7. Фільтрація WHERE з IN
-- Знайти відправлені та виконані замовлення.
SELECT * FROM `Orders`
WHERE `status` IN ('shipped', 'completed');

-- Завдання 8. Фільтрація WHERE з LIKE
-- Знайти користувачів з поштою Gmail.
SELECT * FROM `Users`
WHERE `email` LIKE '%@gmail.com';

-- Завдання 9. Сортування за однією колонкою
-- Відсортувати товари за спаданням ціни.
SELECT * FROM `Products`
ORDER BY `price` DESC;

-- Завдання 10. Сортування за кількома колонками
-- Відсортувати товари за категорією, а в межах категорії – за ціною.
SELECT `category_id`, `name`, `price` FROM `Products`
ORDER BY `category_id` ASC, `price` DESC;
