USE `board_games_shop`;

-- Завдання 4. Видалення позиції замовлення (DELETE)
-- Видалити конкретний запис з Order_Items.
DELETE FROM `Order_Items`
WHERE `order_id` = 1 AND `product_id` = 9;

-- Перевірка
SELECT * FROM `Order_Items` WHERE `order_id` = 1;
