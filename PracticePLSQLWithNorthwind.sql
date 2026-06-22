
SELECT * FROM NORTHWIND.CATEGORIES C;
SELECT * FROM NORTHWIND.CUSTOMERS C;
SELECT * FROM NORTHWIND.ORDERS O;

-- #####################  %TYPE ###########################

DECLARE
	v_nombre NORTHWIND.CATEGORIES.CATEGORY_NAME%TYPE;
BEGIN
	SELECT CATEGORY_NAME INTO v_nombre
	FROM NORTHWIND.CATEGORIES WHERE CATEGORY_ID =1;

	DBMS_OUTPUT.PUT_LINE('La categoría es : ' || v_nombre);
END;

DECLARE
	v_contact_name NORTHWIND.CUSTOMERS.CONTACT_NAME%TYPE;
	v_company_name NORTHWIND.CUSTOMERS.COMPANY_NAME%TYPE;
	v_customer_code NORTHWIND.CUSTOMERS.CUSTOMER_CODE%TYPE := 'ANATR';
BEGIN
	SELECT CONTACT_NAME, COMPANY_NAME
	INTO v_contact_name, v_company_name
	FROM NORTHWIND.CUSTOMERS
	WHERE CUSTOMER_CODE = v_customer_code;

	DBMS_OUTPUT.PUT_LINE('Cliente: ' || v_company_name);
	DBMS_OUTPUT.PUT_LINE('Contacto: ' || v_contact_name);
	
END;

-- #####################  %CURSORES ###########################

DECLARE

	CURSOR c_clientes IS  
		SELECT CUSTOMER_CODE, COMPANY_NAME, CITY, COUNTRY, PHONE 
		FROM NORTHWIND.CUSTOMERS
		WHERE COUNTRY = 'Mexico';
	
	v_code NORTHWIND.CUSTOMERS.CUSTOMER_CODE%TYPE;
	v_company NORTHWIND.CUSTOMERS.COMPANY_NAME%TYPE;
	v_city NORTHWIND.CUSTOMERS.CITY%TYPE;
	v_country NORTHWIND.CUSTOMERS.COUNTRY%TYPE;
	v_phone NORTHWIND.CUSTOMERS.PHONE%TYPE;

BEGIN
	OPEN c_clientes;
		LOOP 
			FETCH c_clientes INTO v_code, v_company, v_city, v_country, v_phone;

			EXIT WHEN c_clientes%NOTFOUND;
			
			DBMS_OUTPUT.PUT_LINE(v_code || ' - ' || v_company || '(' || v_city || ')' || ' - ' || v_phone);
			
		END LOOP;
	CLOSE c_clientes;
	
END;

DECLARE
	CURSOR c_clientes IS
        SELECT customer_code, company_name, city, country, phone
        FROM   NORTHWIND.CUSTOMERS
        WHERE  country = 'Mexico';

BEGIN
	FOR fila IN c_clientes LOOP
        DBMS_OUTPUT.PUT_LINE(fila.customer_code || ' - ' || fila.company_name 
                             || ' (' || fila.city || ') - ' || fila.phone);
    END LOOP;
	
END;

DECLARE
	CURSOR c_pedidos (p_customer_id NORTHWIND.ORDERS.CUSTOMER_ID%TYPE) IS 
		SELECT ORDER_ID, ORDER_DATE, FREIGHT
		FROM NORTHWIND.ORDERS
		WHERE CUSTOMER_ID = p_customer_id;
BEGIN
	FOR pedido IN c_pedidos(999) LOOP 
		DBMS_OUTPUT.PUT_LINE('Pedido # ' || pedido.ORDER_ID
							|| ' - Fecha: ' || pedido.ORDER_DATE
							|| ' - Flete: ' || pedido.FREIGHT);
	END LOOP;
	DBMS_OUTPUT.PUT_LINE('Fin del bloque, todo corrió sin problema');
END;



DECLARE
    v_contact_name NORTHWIND.CUSTOMERS.CONTACT_NAME%TYPE;
    v_company_name NORTHWIND.CUSTOMERS.COMPANY_NAME%TYPE;
BEGIN
    SELECT contact_name, company_name
    INTO   v_contact_name, v_company_name
    FROM   NORTHWIND.CUSTOMERS
    WHERE  customer_code = 'ANATR';  -- código que no existe

    DBMS_OUTPUT.PUT_LINE('Cliente: ' || v_company_name);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('No se encontró ningún cliente con ese código.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Ocurrió un error inesperado: ' || SQLERRM);
END;
