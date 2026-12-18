USE `board_games_shop`;

-- Завдання 1. Додавання нового користувача (INSERT)
-- Додати одного нового користувача.
INSERT INTO `Users` (`name`, `email`, `password_hash`)
VALUES ('Віктор Павленко', 'viktor.pavlenko@gmail.com', 'hash_u11_k4p9');

-- Завдання 2. Додавання нового товару (INSERT)
-- Додати одну нову настільну гру в наявну категорію.
INSERT INTO `Products` (`name`, `description`, `price`, `stock_quantity`, `category_id`)
VALUES ('Azul', 'Сімейна гра про викладання мозаїки з плиток, 2-4 гравці.', 1450.00, 15, 2);

-- Завдання 3. Зміна ціни товару (UPDATE)
-- Змінити ціну конкретного товару.
UPDATE `Products`
SET `price` = 1150.00
WHERE `name` = 'Carcassonne';

-- Перевірка
SELECT `id`, `name`, `price` FROM `Products` WHERE `name` = 'Carcassonne';

-- Завдання 4. Видалення позиції замовлення (DELETE)
-- Видалити конкретний запис з Order_Items.
DELETE FROM `Order_Items`
WHERE `order_id` = 1 AND `product_id` = 9;

-- Перевірка
SELECT * FROM `Order_Items` WHERE `order_id` = 1;
