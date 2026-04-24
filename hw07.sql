-- HW07 — MySQL date/time and JSON functions
-- Table: orders (from the Northwind-style dataset used in previous homeworks)

-- 1. Витягти з атрибута date рік, місяць та число. Вивести id, оригінальний date і три окремі атрибути.
SELECT
    id,
    `date`,
    YEAR(`date`)  AS `year`,
    MONTH(`date`) AS `month`,
    DAY(`date`)   AS `day`
FROM orders;


-- 2. До атрибута date додати один день. Вивести id, оригінальний date та результат.
SELECT
    id,
    `date`                              AS original_date,
    DATE_ADD(`date`, INTERVAL 1 DAY)    AS date_plus_one_day
FROM orders;


-- 3. Відобразити значення атрибута date як кількість секунд з початку відліку (timestamp).
SELECT
    id,
    `date`                 AS original_date,
    UNIX_TIMESTAMP(`date`) AS date_timestamp
FROM orders;


-- 4. Порахувати кількість рядків, де date знаходиться між '1996-07-10 00:00:00' та '1996-10-08 00:00:00'.
SELECT
    COUNT(*) AS rows_in_range
FROM orders
WHERE `date` BETWEEN '1996-07-10 00:00:00' AND '1996-10-08 00:00:00';


-- 5. Вивести id, date та JSON-об'єкт {"id": <id>, "date": <date>} побудований функцією.
SELECT
    id,
    `date`,
    JSON_OBJECT('id', id, 'date', `date`) AS json_row
FROM orders;
