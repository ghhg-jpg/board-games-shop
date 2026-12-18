USE `board_games_shop`;

-- Завдання 11. Агрегатна функція COUNT()
-- Порахувати кількість товарів у кожній категорії.
SELECT `category_id`, COUNT(*) AS `total_products`
FROM `Products`
GROUP BY `category_id`;

-- Завдання 12. Агрегатна функція SUM()
-- Обчислити загальну вартість товарів на складі.
SELECT SUM(`price` * `stock_quantity`) AS `total_stock_value`
FROM `Products`;

-- Завдання 13. Агрегатна функція AVG()
-- Знайти середню ціну товарів категорії «Сімейні ігри».
SELECT ROUND(AVG(`price`), 2) AS `average_price`
FROM `Products`
WHERE `category_id` = 2;

-- Завдання 14. Агрегатна функція MIN()
-- Знайти найнижчу ціну товару.
SELECT MIN(`price`) AS `min_price` FROM `Products`;

-- Завдання 15. Агрегатна функція MAX()
-- Знайти найвищу ціну товару.
SELECT MAX(`price`) AS `max_price` FROM `Products`;

-- Завдання 16. Витрати клієнтів (GROUP BY + JOIN)
-- Порахувати суму всіх замовлень кожного клієнта.
SELECT u.`id`, u.`name`, SUM(oi.`quantity` * oi.`price_at_purchase`) AS `total_spent`
FROM `Users` AS u
JOIN `Orders` AS o ON u.`id` = o.`user_id`
JOIN `Order_Items` AS oi ON o.`id` = oi.`order_id`
GROUP BY u.`id`, u.`name`
ORDER BY `total_spent` DESC, u.`name`;

-- Завдання 17. VIP-клієнти (HAVING)
-- Знайти клієнтів із сумою замовлень понад 1000.
SELECT u.`id`, u.`name`, SUM(oi.`quantity` * oi.`price_at_purchase`) AS `total_spent`
FROM `Users` AS u
JOIN `Orders` AS o ON u.`id` = o.`user_id`
JOIN `Order_Items` AS oi ON o.`id` = oi.`order_id`
GROUP BY u.`id`, u.`name`
HAVING SUM(oi.`quantity` * oi.`price_at_purchase`) > 1000
ORDER BY `total_spent` DESC, u.`name`;

-- Завдання 18. Звіт про продажі (INNER JOIN)
-- Об’єднати чотири таблиці та показати виконані замовлення.
SELECT u.`name` AS `customer_name`, p.`name` AS `product_name`, oi.`quantity`, o.`status`
FROM `Users` AS u
INNER JOIN `Orders` AS o ON u.`id` = o.`user_id`
INNER JOIN `Order_Items` AS oi ON o.`id` = oi.`order_id`
INNER JOIN `Products` AS p ON oi.`product_id` = p.`id`
WHERE o.`status` = 'completed'
ORDER BY u.`name`, p.`name`;

-- Завдання 19. Усі користувачі та їхні замовлення (LEFT JOIN)
-- Показати всіх користувачів, зокрема без замовлень.
SELECT u.`name` AS `customer_name`, o.`id` AS `order_id`
FROM `Users` AS u
LEFT JOIN `Orders` AS o ON u.`id` = o.`user_id`
ORDER BY u.`name`;

-- Завдання 20. Товари, які не купували (підзапит)
-- Знайти товари, яких немає в жодному замовленні.
SELECT p.`name`
FROM `Products` AS p
WHERE p.`id` NOT IN (
    SELECT oi.`product_id` FROM `Order_Items` AS oi
)
ORDER BY p.`name`;

-- Завдання 21. Об’єднання вибірок (UNION)
-- Створити спільний список користувачів і категорій.
SELECT u.`name` AS `item_name`, 'User' AS `item_type` FROM `Users` AS u
UNION
SELECT c.`name` AS `item_name`, 'Category' AS `item_type` FROM `Categories` AS c
ORDER BY `item_type`, `item_name`;
