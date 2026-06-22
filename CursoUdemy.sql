/*
    Desde SYSTEM, hay que correr estos comandos para habilitar a un usuario
    
    ALTER USER HR ACCOUNT UNLOCK;

    ALTER USER HR IDENTIFIED BY hr;
    
    select user from dual;

    select * from all_tables;
*/


SELECT * FROM departments;

SELECT * FROM employees;

SELECT first_name, salary, salary * 12 as "Salario Anual" FROM employees;




