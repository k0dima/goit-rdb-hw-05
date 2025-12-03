-- Видаляємо, якщо існує
DROP FUNCTION IF EXISTS CalculateDivide;

DELIMITER //

-- Створюємо функцію з двома параметрами FLOAT
CREATE FUNCTION CalculateDivide(input_number FLOAT, input_number2 FLOAT)
RETURNS FLOAT
DETERMINISTIC
NO SQL
BEGIN
    DECLARE result FLOAT;
    SET result = input_number / input_number2;
    RETURN result;
END //

DELIMITER ;

-- Застосовуємо до quantity: ділимо на довільне число, напр. 5
SELECT
  *,
  CalculateDivide(od.quantity, 5) AS quantity_divided_by_5
FROM order_details AS od;