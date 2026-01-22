USE mexican_restaurant;

DELIMITER //

CREATE FUNCTION get_total_order_price(p_order_id INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE total DECIMAL(10,2);

    SELECT SUM(total_price)
    INTO total
    FROM orders
    WHERE order_id = p_order_id;

    RETURN IFNULL(total, 0);
END //

DELIMITER ;
