USE `board_games_shop`;

-- Завдання 10. Сортування за кількома колонками
-- Відсортувати товари за категорією, а в межах категорії – за ціною.
SELECT `category_id`, `name`, `price` FROM `Products`
ORDER BY `category_id` ASC, `price` DESC;
