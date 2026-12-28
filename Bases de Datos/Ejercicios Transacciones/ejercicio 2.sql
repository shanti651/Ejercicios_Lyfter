SET search_path TO ejercicio_transacciones;

DO $$
DECLARE
    -- Variables para almacenar datos durante la ejecución
    v_available_stock INTEGER;
	v_users_exist INTEGER;
	v_bill_id INTEGER;
	
BEGIN
    --1. Validar el stock
    SELECT quantity INTO v_available_stock
    FROM products
    WHERE product_id = '1';
    --2. Validar usuario
    IF v_available_stock IS NULL OR v_available_stock < 1 THEN
      RAISE EXCEPTION 'Stock insuficiente. Abortando transacción.';
    END IF;

	SELECT user_id INTO v_users_exist
    FROM users
    WHERE user_id = '1';
    
    IF v_users_exist IS NULL OR v_available_stock < 1 THEN
      RAISE EXCEPTION 'Usuario inexistente';
    END IF;

    -- 3. Crear factura
    INSERT INTO bills (user_id, status)
    VALUES ('1', 'PAID')
	RETURNING bill_id INTO v_bill_id;

	INSERT INTO bill_items (bill_id, product_id, quantity)
    VALUES (v_bill_id, 1, 1);


    -- 4. Actualizamos el stock inmediatamente
    UPDATE products
    SET quantity = quantity - 1
    WHERE product_id = 1;

    RAISE NOTICE 'Transacción finalizada.';
END $$;

SELECT * FROM bills;
SELECT * FROM bill_items;

