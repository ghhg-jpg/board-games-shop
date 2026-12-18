USE `board_games_shop`;

-- Завдання 20. Товари, які не купували (підзапит)
-- Знайти товари, яких немає в жодному замовленні.
SELECT p.`name`
FROM `Products` AS p
WHERE p.`id` NOT IN (
    SELECT oi.`product_id` FROM `Order_Items` AS oi
)
ORDER BY p.`name`;
