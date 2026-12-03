SELECT r.id, r.client_id, r.tool_id, c.name, t.name, r.deposit
FROM rentals AS r
JOIN clients AS c ON r.client_id = c.id
JOIN tools AS t ON r.tool_id = t.id;
SELECT *
FROM rentals AS r
JOIN clients AS c ON r.client_id = c.id
JOIN tools AS t ON r.tool_id = t.id;

DROP VIEW IF EXISTS v_rent_card;
CREATE VIEW v_rent_card AS
SELECT c.name      AS "Клиент",
       t.name      AS "Инструмент",
       r.rent_date AS "Выдано",
       r.deposit   AS "Залог"
FROM rentals AS r
JOIN clients AS c ON r.client_id = c.id
JOIN tools AS t ON r.tool_id = t.id;
SELECT * FROM v_rent_card;
SELECT * FROM v_rent_card
ORDER BY "Залог" DESC;
DROP VIEW IF EXISTS v_rent_card_order_demo;
CREATE VIEW v_rent_card_order_demo AS
SELECT r.deposit AS "Залог",
       c.name AS "Клиент",
       t.name AS "Инструмент",
       r.rent_date AS "Выдано"
FROM rentals AS r
JOIN clients AS c ON r.client_id = c.id
JOIN tools AS t ON r.tool_id = t.id;
SELECT * FROM v_rent_card_order_demo;
DROP VIEW v_rent_card_order_demo;

SELECT r.id AS "Выдача",
       r.deposit * 100.0 / NULLIF(t.price_per_day, 0) AS pct_raw,
       ROUND(r.deposit * 100.0 / NULLIF(t.price_per_day, 0), 1) AS pct_1,
       CAST(ROUND(r.deposit * 100.0 / NULLIF(t.price_per_day, 0)) AS INTEGER) AS pct_int
FROM rentals AS r
JOIN tools AS t ON r.tool_id = t.id;
SELECT r.id AS "Выдача",
       r.rent_date AS "Дата ISO",
       substr(r.rent_date, 1, 7) AS "Месяц",
       substr(r.rent_date, 9, 2) || '.' ||
       substr(r.rent_date, 6, 2) || '.' ||
       substr(r.rent_date, 1, 4) AS "Дата (ДД.ММ.ГГГГ)"
FROM rentals AS r;
SELECT r.id AS "Выдача",
       r.deposit AS deposit_raw,
       printf('%.2f', r.deposit) AS "Залог (печать)"
FROM rentals AS r;
SELECT c.name || ' — ' || t.name AS who
FROM rentals AS r
JOIN clients AS c ON r.client_id = c.id
JOIN tools AS t ON r.tool_id = t.id;
SELECT r.id AS "Выдача",
       'вернул ' || r.return_date AS status_raw
FROM rentals AS r;
SELECT r.id AS "Выдача",
       CASE WHEN r.return_date IS NULL THEN 'на руках'
            ELSE 'вернул ' || r.return_date END AS "Статус"
FROM rentals AS r;
SELECT c.name || ' · ' || t.name || ' — ' ||
       CASE WHEN r.return_date IS NULL THEN 'на руках'
            ELSE 'вернул ' || r.return_date END AS card
FROM rentals AS r
JOIN clients AS c ON r.client_id = c.id
JOIN tools AS t ON r.tool_id = t.id;
SELECT * FROM v_rent_card;

DROP VIEW v_rent_card;
CREATE VIEW v_rent_card AS
SELECT c.name AS "Клиент",
       t.name AS "Инструмент",
       CASE WHEN r.return_date IS NULL THEN 'на руках'
            ELSE 'вернул ' || r.return_date END AS "Статус",
       r.deposit AS "Залог",
       substr(r.rent_date, 9, 2) || '.' ||
       substr(r.rent_date, 6, 2) || '.' ||
       substr(r.rent_date, 1, 4) AS "Выдано"
FROM rentals AS r
JOIN clients AS c ON r.client_id = c.id
JOIN tools AS t ON r.tool_id = t.id;
SELECT * FROM v_rent_card;
DROP VIEW IF EXISTS v_order_test;
CREATE VIEW v_order_test AS
SELECT r.id AS id, r.deposit AS deposit
FROM rentals AS r
ORDER BY r.deposit ASC;
SELECT * FROM v_order_test ORDER BY deposit DESC;
DROP VIEW v_order_test;

DROP VIEW IF EXISTS v_price_list;
CREATE VIEW v_price_list AS
SELECT t.category AS "Категория",
       t.name AS "Инструмент",
       ROUND(t.price_per_day, 2) AS "Цена за день"
FROM tools AS t;

DROP VIEW IF EXISTS v_client_summary;
CREATE VIEW v_client_summary AS
SELECT c.name AS "Клиент",
       COALESCE(c.phone, 'не указан') AS "Телефон",
       COUNT(r.id) AS "Число выдач",
       COALESCE(SUM(r.deposit), 0) AS "Сумма залогов"
FROM clients AS c
LEFT JOIN rentals AS r ON r.client_id = c.id
GROUP BY c.id, c.name, c.phone;
SELECT * FROM v_price_list;
SELECT * FROM v_rent_card;
SELECT * FROM v_client_summary;
SELECT "Клиент", "Статус", "Залог"
FROM v_rent_card
ORDER BY "Залог" DESC;
