

DECLARE
identificador integer := 50;
nombre varchar2(25) := 'Jose Feliciano';
apodo char(10) := 'joselo';
sueldo number(5) := 30000;
comision decimal(4,2) := 50.20;
fecha_actual DATE := (sysdate);
fecha DATE := to_date('2020/07/09', 'yyyy/mm/dd');
saludo varchar2(50) DEFAULT 'Buenos días a todos';

BEGIN
DBMS_OUTPUT.PUT_LINE('El valor de la variable es: ' || identificador);
DBMS_OUTPUT.PUT_LINE('El nombre del usuario es: ' || nombre);	
DBMS_OUTPUT.PUT_LINE('El apodo del usuario es: ' || apodo);	
DBMS_OUTPUT.PUT_LINE('El sueldo del usuario es: ' || sueldo);
DBMS_OUTPUT.PUT_LINE('La comision a cobrar del usuario es: ' || comision);	
DBMS_OUTPUT.PUT_LINE('La fecha actual es: ' || fecha_actual);	
DBMS_OUTPUT.PUT_LINE('La fecha de contratacion es: ' || fecha);
DBMS_OUTPUT.PUT_LINE(saludo);
END;

-- #####################  CONSTANTES ###########################

DECLARE
mensaje constant varchar2(30) := 'Buenos días a todos';
numero constant number(6) := 30000;

BEGIN
	-- mensaje := 'Adios a todos';
	DBMS_OUTPUT.PUT_LINE(mensaje);
	DBMS_OUTPUT.PUT_LINE(numero);

END;


-- #####################  CONDICIONALES IF ELSE ELSEIF ###########################

DECLARE
	a NUMBER(2) := 46;
	b NUMBER(2) := 20;
BEGIN
	IF a > b THEN 
		DBMS_OUTPUT.PUT_LINE(a || ' es mayor que: ' || b);
ELSE
		DBMS_OUTPUT.PUT_LINE(b || ' es mayor que: ' || a);
END IF;
END;


DECLARE
	numero NUMBER(3) := 100;
BEGIN
	IF(numero = 10) THEN
		DBMS_OUTPUT.PUT_LINE('Valor de número es 10');

ELSIF(numero = 20) THEN
		DBMS_OUTPUT.PUT_LINE('Valor de número es 20');

ELSIF(numero = 30) THEN
		DBMS_OUTPUT.PUT_LINE('Valor de número es 30');
ELSE
	DBMS_OUTPUT.PUT_LINE('Ninguno de los valores fue encontrado');
END IF;
	DBMS_OUTPUT.PUT_LINE('El valor exacto de la variable es: ' || numero);
END;


-- #####################  BUCLES ###########################

DECLARE
valor NUMBER := 10;

BEGIN
	LOOP
		DBMS_OUTPUT.PUT_LINE(valor)	;
		valor := valor + 10;
		IF valor > 50 THEN
			EXIT;
		END IF;
	END LOOP;
	DBMS_OUTPUT.PUT_LINE('Valor final = ' || valor);
END;


-- #####################  STRINGS ###########################

DECLARE
    nombre varchar2(20);
	direccion varchar2(30);
	detalles clob;
	eleccion char(1);
BEGIN
    nombre := 'Pedro Perez';
	direccion := 'Calle primera no 1';
	detalles := 'Este es el detalle de la variable clob que iniciamos en la seccion declarariva, es una variable de gran almacenamiento';
	eleccion := 'y';

IF eleccion = 'y' THEN 
	DBMS_OUTPUT.PUT_LINE(nombre);
	DBMS_OUTPUT.PUT_LINE(direccion);
	DBMS_OUTPUT.PUT_LINE(detalles);
END IF;
END;


DECLARE
	saludo varchar2(12) := 'hola a todos';
BEGIN
	DBMS_OUTPUT.PUT_LINE(upper(saludo));
	DBMS_OUTPUT.PUT_LINE(lower(saludo));
	DBMS_OUTPUT.PUT_LINE(initcap(saludo)); -- Convierte a mayúsculas las primeras letras
	DBMS_OUTPUT.PUT_LINE(substr(saludo, 1, 4));
	DBMS_OUTPUT.PUT_LINE(instr(saludo, 'o'));
END;





























