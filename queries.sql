-- 1
SELECT
    od.*,
    (
        SELECT o.customer_id
        FROM `goit_rdb_hw_03`.`orders` AS o
        WHERE o.id = od.order_id
    ) AS customer_id
FROM `goit_rdb_hw_03`.`order_details` AS od;

-- 2
SELECT *
FROM `goit_rdb_hw_03`.`order_details` AS od
WHERE od.order_id IN (
    SELECT o.id
    FROM `goit_rdb_hw_03`.`orders` AS o
    WHERE o.shipper_id = 3
);

-- 3
SELECT
    temp.order_id,
    AVG(temp.quantity) AS average_quantity
FROM (
    SELECT
        order_id,
        quantity
    FROM `goit_rdb_hw_03`.`order_details`
    WHERE quantity > 10
) AS temp
GROUP BY temp.order_id;

-- 4
WITH temp AS (
    SELECT
        order_id,
        quantity
    FROM `goit_rdb_hw_03`.`order_details`
    WHERE quantity > 10
)
SELECT
    temp.order_id,
    AVG(temp.quantity) AS average_quantity
FROM temp
GROUP BY temp.order_id;

-- 5
DROP FUNCTION IF EXISTS divide_float;

DELIMITER //

CREATE FUNCTION divide_float(first_number FLOAT, second_number FLOAT)
RETURNS FLOAT
DETERMINISTIC
BEGIN
    RETURN first_number / second_number;
END //

DELIMITER ;

SELECT
    od.id,
    od.order_id,
    od.product_id,
    od.quantity,
    divide_float(od.quantity, 2) AS divided_quantity
FROM `goit_rdb_hw_03`.`order_details` AS od;

