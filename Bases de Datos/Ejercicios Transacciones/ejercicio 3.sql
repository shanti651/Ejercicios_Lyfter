SET search_path TO transactions_exercise;

DO $$
DECLARE

    v_bill_status VARCHAR(20);
    v_item RECORD;
	
BEGIN

    SELECT status INTO v_bill_status
    FROM bills
    WHERE bill_id = 1;
    
    IF v_bill_status IS NULL THEN
      RAISE EXCEPTION 'No existe la factura';
    END IF;


    IF v_bill_status = 'RETURNED' THEN
        RAISE EXCEPTION 'La factura ya fue retornada anteriormente';
    END IF;


    FOR v_item IN
        SELECT product_id, quantity
        FROM bill_items
        WHERE bill_id = 1
    LOOP
        UPDATE products
        SET quantity = quantity + v_item.quantity
        WHERE product_id = v_item.product_id;
    END LOOP;

    UPDATE bills
    SET status = 'RETURNED'
    WHERE bill_id = 1;

    RAISE NOTICE 'Transacción finalizada.';
END $$;

SELECT * FROM products;
SELECT * FROM bills;