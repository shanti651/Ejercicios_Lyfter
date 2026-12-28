SET search_path TO ejercicio_transacciones;

DO $$
DECLARE

    v_available_bill INTEGER;
	v_bill_id INTEGER;
	
BEGIN

    SELECT bill_id INTO v_available_bill
    FROM bills
    WHERE bill_id = 1;
    
    IF v_available_bill IS NULL THEN
      RAISE EXCEPTION 'No existe la factura';
    END IF;

    UPDATE products
    SET quantity = quantity + 1
    WHERE product_id = 1;

	UPDATE bills
	SET status = 'RETURNED'
	WHERE bill_id = 1;


    RAISE NOTICE 'Transacción finalizada.';
END $$;