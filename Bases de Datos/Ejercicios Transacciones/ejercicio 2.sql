SET search_path TO transactions_exercise;

DO $$
DECLARE
    -- Variables para almacenar datos durante la ejecución
    v_available_stock INTEGER;
	v_users_exist INTEGER;
	v_bill_id INTEGER;
	v_item RECORD;
	
BEGIN
   --1. Validar usuario
	SELECT user_id INTO v_users_exist
    FROM users
    WHERE user_id = '1';
    IF v_users_exist IS NULL THEN
      RAISE EXCEPTION 'Usuario inexistente';
    END IF;

    --2. Crear factura
    INSERT INTO bills (user_id, status)
    VALUES ('1', 'PAID')
	RETURNING bill_id INTO v_bill_id;
	
    --3. Recorrer los múltiples productos y cantidades de la compra
    FOR v_item IN
        SELECT * FROM (VALUES (1, 2), (2, 1)) AS purchase(product_id, quantity)
    LOOP
        -- Validar el stock de cada producto
        SELECT quantity INTO v_available_stock
        FROM products
        WHERE product_id = v_item.product_id;

        IF v_available_stock IS NULL OR v_available_stock < v_item.quantity THEN
            RAISE EXCEPTION 'Stock insuficiente. Abortando transacción.';
        END IF;

        -- Insertar cada producto en el detalle de la factura
        INSERT INTO bill_items (bill_id, product_id, quantity)
        VALUES (v_bill_id, v_item.product_id, v_item.quantity);
		
    -- 4. Actualizamos el stock inmediatamente
        UPDATE products
        SET quantity = quantity - v_item.quantity
        WHERE product_id = v_item.product_id;
    END LOOP;

    RAISE NOTICE 'Transacción finalizada.';
END $$;

SELECT * FROM bills;
SELECT * FROM bill_items;

