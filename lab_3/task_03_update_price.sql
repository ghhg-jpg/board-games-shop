USE `board_games_shop`;

-- Завдання 3. Зміна ціни товару (UPDATE)
-- Змінити ціну конкретного товару.
UPDATE `Products`
SET `price` = 1150.00
WHERE `name` = 'Carcassonne';

-- Перевірка
SELECT `id`, `name`, `price` FROM `Products` WHERE `name` = 'Carcassonne';
