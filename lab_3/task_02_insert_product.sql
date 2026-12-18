USE `board_games_shop`;

-- Завдання 2. Додавання нового товару (INSERT)
-- Додати одну нову настільну гру в наявну категорію.
INSERT INTO `Products` (`name`, `description`, `price`, `stock_quantity`, `category_id`)
VALUES ('Azul', 'Сімейна гра про викладання мозаїки з плиток, 2-4 гравці.', 1450.00, 15, 2);
