USE `board_games_shop`;

-- Завдання 19. Усі користувачі та їхні замовлення (LEFT JOIN)
-- Показати всіх користувачів, зокрема без замовлень.
SELECT u.`name` AS `customer_name`, o.`id` AS `order_id`
FROM `Users` AS u
LEFT JOIN `Orders` AS o ON u.`id` = o.`user_id`
ORDER BY u.`name`;
