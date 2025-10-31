設問１
SELECT * FROM `users`;

設問２
SELECT * FROM `users`
WHERE `created_at` LIKE '2024%';

設問４
SELECT * FROM `products`;

設問５
SELECT `users`.`name`, `orders`.`order_date`
FROM `users`
INNER JOIN `orders`
ON `users`.`id` = `orders`.`user_id`;

設問６
SELECT `products`.`product_name` AS 商品名,
`products`.`price` AS 単価,
`order_items`.`quantity` AS 数量,
(p.price * oi.quantity) AS 金額
FROM `products` AS p
INNER JOIN `order_items` AS oi
ON p.id = oi.product_id;

設問７
SELECT
u.name AS ユーザー名,
oi.quantity AS 数量
FROM users AS u
INNER JOIN orders AS o
ON u.id = o.user_id
INNER JOIN order_items AS oi
ON o.id = oi.order_id;


設問８
SELECT
u.name AS ユーザー名,
SUM(oi.quantity) AS 総購入金額
FROM users AS u
JOIN orders AS o
ON u.id = o.user_id
JOIN order_items AS oi
ON o.id = oi.order_id
GROUP BY u.name;

設問９
SELECT
u.name AS ユーザー名,
SUM(p.price * oi.quantity) AS 総購入金額
FROM users AS u
JOIN orders AS o
ON u.id = o.user_id
JOIN order_items AS oi
ON o.id = oi.order_id
JOIN products AS p
ON oi.product_id = p.id
GROUP BY u.name
ORDER BY 総購入金額 DESC
LIMIT 1;

設問１０
SELECT
p.product_name AS 商品名,
SUM(oi.quantity) AS 数量
FROM products AS p
JOIN order_items AS oi
ON p.id = oi.product_id
GROUP BY p.product_name;

設問１１
SELECT
u.name AS ユーザー名
FROM users AS u
JOIN orders AS o
ON u.id = o.user_id
WHERE o.user_id < 1;

設問１２
SELECT
order_id
FROM order_items
GROUP BY order_id
HAVING COUNT(DISTINCT product_id) >= 2;

設問１３
SELECT 
u.name AS ユーザー名
FROM users AS u
JOIN orders AS o
ON u.id = o.user_id
JOIN order_items AS oi
ON o.id = oi.order_id
JOIN products AS p
ON oi.product_id = p.id
WHERE p.product_name = 'テレビ';

設問１４
SELECT
o.order_date AS 注文日,
u.name AS ユーザー名,
p.product_name AS 商品名,
oi.quantity AS 数量,
(p.price * oi.quantity) AS 合計金額
FROM order_items AS oi
JOIN orders AS o
ON oi.order_id = o.id
JOIN users AS u
ON o.user_id = u.id
JOIN products AS p
ON oi.product_id = p.id;

設問１５
SELECT
p.product_name,
SUM(oi.quantity) AS 最も購入された商品
FROM products AS p
JOIN order_items AS oi
ON p.id = oi.product_id
GROUP BY p.product_name
ORDER BY total_quantity DESC
LIMIT 1;

設問１６
SELECT
DATE_FORMAT(order_date, '%Y-%m') AS 注文月,
COUNT(*) AS 注文件数
FROM orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY 注文月;

設問１７
SELECT
    p.id,
    p.product_name,
    p.price
FROM products AS p
LEFT JOIN order_items AS oi
    ON p.id = oi.product_id
WHERE oi.product_id IS NULL;

設問１８
CREATE INDEX idx_order_items_product_id
ON order_items (product_id);

設問１９
SELECT
u.name AS ユーザー名,
AVG(p.price * oi.quantity) AS 平均注文金額
FROM users AS u
JOIN orders AS o
ON u.id = o.user_id
JOIN order_items AS oi
ON o.id = oi.order_id
JOIN products AS p
ON p.id = oi.product_id
GROUP BY u.id, u.name;

設問２０
SELECT
u.name AS ユーザー名,
o.order_date AS 最新注文日
FROM users AS u
JOIN orders AS o
ON u.id = o.user_id
WHERE o.order_date = (
SELECT MAX(o2.order_date)
FROM orders AS o2
WHERE o2.user_id = u.id
);

設問２１
INSERT INTO users (id,name,age,gender,created_at) 
VALUES ('6','中村愛','25','female','2025-06-01');

設問２２
INSERT INTO products (id,product_name,price) 
VALUES ('6','エアコン','60000');

設問２３
INSERT INTO orders (id, user_id, order_date)
VALUES ('10', '1', '2025-06-10');

設問２４
INSERT INTO order_items (id, order_id, product_id, quantity)
VALUES ('10', '10', '6', '1');

設問２５
UPDATE `users` SET `age`='24' WHERE name = '田中美咲';

設問２６
UPDATE products SET `price` = `price` * 1.1;

設問２７
UPDATE orders SET `order_date` = '2024-05-01' WHERE `order_date` <= '2024-05-01';

設問２８
ALTER TABLE orders
DROP FOREIGN KEY orders_ibfk_1;

ALTER TABLE orders
ADD CONSTRAINT orders_ibfk_1
FOREIGN KEY (user_id) REFERENCES users(id)
ON DELETE SET NULL;
※明細や注文をそのまま残すように設定

DELETE FROM users WHERE `name` = '高橋健一';

設問２９
DELETE FROM order_items WHERE order_id = 5;

設問３０
DELETE FROM products
WHERE id NOT IN (
SELECT DISTINCT product_id FROM order_items
);


