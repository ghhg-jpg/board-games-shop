USE `board_games_shop`;

-- Завдання 16. Витрати клієнтів (GROUP BY + JOIN)
-- Порахувати суму всіх замовлень кожного клієнта.
SELECT u.`id`, u.`name`, SUM(oi.`quantity` * oi.`price_at_purchase`) AS `total_spent`
FROM `Users` AS u
JOIN `Orders` AS o ON u.`id` = o.`user_id`
JOIN `Order_Items` AS oi ON o.`id` = oi.`order_id`
GROUP BY u.`id`, u.`name`
ORDER BY `total_spent` DESC, u.`name`;
