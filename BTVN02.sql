use rikkeiclinicdb;

DELIMITER //

CREATE PROCEDURE add_inventory(IN p_item_id INT, IN p_quantity INT)
BEGIN
    UPDATE inventory
    SET stock_quantity = stock_quantity + p_quantity
    WHERE item_id = p_item_id;
END //

DELIMITER ;

-- Phần A: Phân tích
call add_inventory(10, -500);
-- Mất hàng vì nó là số âm 
-- Nó sẽ lấy id và số lg sản phẩm có sẵn sau đó cộng số lg sản phẩm thêm vào
-- Nếu là âm thì có nghĩa là nó trừ ra

-- Phần B: Sửa chữa mã nguồn
drop procedure add_inventory;

DELIMITER //

CREATE PROCEDURE add_inventory(IN p_item_id INT, IN p_quantity INT)
BEGIN
	if p_quantity > 0 then
		UPDATE inventory
		SET stock_quantity = stock_quantity + p_quantity
		WHERE item_id = p_item_id;
	else 
		select "Số lượng vật tư nhập kho bắt buộc phải lớn hơn 0" as ERROR;
	end if;
END //

call add_inventory(10, 500);
