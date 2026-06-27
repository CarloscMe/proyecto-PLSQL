-- SCRIPT DISPARADORES

CREATE OR REPLACE TRIGGER tr_empresas
BEFORE INSERT
ON tbl_empresas
FOR EACH ROW
BEGIN
    :NEW.fld_nombre := UPPER(:NEW.fld_nombre);
END tr_empresas;
/

CREATE OR REPLACE TRIGGER tr_proveedores
BEFORE INSERT
ON tbl_proveedores
FOR EACH ROW
BEGIN
    :NEW.fld_nombre := UPPER(:NEW.fld_nombre);
END tr_proveedores;
/

CREATE OR REPLACE TRIGGER tr_clientes
BEFORE INSERT
ON tbl_clientes
FOR EACH ROW
BEGIN
    :NEW.fld_nombre := UPPER(:NEW.fld_nombre);
END tr_clientes;
/

CREATE OR REPLACE TRIGGER tr_empleados
BEFORE INSERT
ON tbl_empleados
FOR EACH ROW
BEGIN
    :NEW.fld_cargo := UPPER(:NEW.fld_cargo);
END tr_empleados;
/

CREATE OR REPLACE TRIGGER tr_productos
BEFORE INSERT
ON tbl_productos
FOR EACH ROW
BEGIN
    :NEW.fld_nombre := UPPER(:NEW.fld_nombre);
END tr_productos;
/

CREATE OR REPLACE TRIGGER tr_compras
BEFORE INSERT
ON tbl_compras
FOR EACH ROW
BEGIN
    :NEW.fld_fechacompra := SYSDATE;
END tr_compras;
/

CREATE OR REPLACE TRIGGER tr_ventas
BEFORE INSERT
ON tbl_ventas
FOR EACH ROW
BEGIN
    :NEW.fld_fechaventa := SYSDATE;
END tr_ventas;
/