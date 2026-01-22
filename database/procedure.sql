USE mexican_restaurant;

DELIMITER //

CREATE PROCEDURE insert_order_item(
    IN p_food_item VARCHAR(255),
    IN p_quantity INT,
    IN p_order_id INT
)
BEGIN
    DECLARE v_item_id INT;
    DECLARE v_price DECIMAL(10,2);

    SELECT item_id, price
    INTO v_item_id, v_price
    FROM food_items
    WHERE name = p_food_item;

    INSERT INTO orders (order_id, item_id, quantity, total_price)
    VALUES (p_order_id, v_item_id, p_quantity, v_price * p_quantity);
END //

DELIMITER ;
