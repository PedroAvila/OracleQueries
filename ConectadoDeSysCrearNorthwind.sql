-- 1. Esto evita el error ORA-65096 común en Oracle XE moderno
ALTER SESSION SET "_ORACLE_SCRIPT"=true;

-- 2. Creamos el usuario/esquema
CREATE USER NORTHWIND IDENTIFIED BY Password123;

-- 3. Le asignamos almacenamiento en la base de datos
ALTER USER NORTHWIND QUOTA UNLIMITED ON USERS;

-- 4. Le otorgamos permisos para que el script pueda meter tablas ahí
GRANT CREATE SESSION, CREATE TABLE, CREATE VIEW, CREATE SEQUENCE TO NORTHWIND;

-- 5. Le damos permiso a tu usuario "pedro" para que pueda meter las tablas en NORTHWIND
GRANT CREATE ANY TABLE, COMMENT ANY TABLE TO pedro;