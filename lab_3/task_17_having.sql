USE `board_games_shop`;

-- Завдання 17. VIP-клієнти (HAVING)
-- Знайти клієнтів із сумою замовлень понад 1000.
SELECT u.`id`, u.`name`, SUM(oi.`quantity` * oi.`price_at_purchase`) AS `total_spent`
FROM `Users` AS u
JOIN `Orders` AS o ON u.`id` = o.`user_id`
JOIN `Order_Items` AS oi ON o.`id` = oi.`order_id`
GROUP BY u.`id`, u.`name`
HAVING SUM(oi.`quantity` * oi.`price_at_purchase`) > 1000
ORDER BY `total_spent` DESC, u.`name`;
