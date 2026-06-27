
-- BORRAR TABLAS --

DROP TABLE tbl_compras;
DROP TABLE tbl_ventas;
DROP TABLE tbl_proveedores;
DROP TABLE tbl_productos;
DROP TABLE tbl_clientes;
DROP TABLE tbl_empleados; 
DROP TABLE tbl_empresas;

---------------------------------------
-- nombre: tbl_empresas
-- fecha de creacion: 14-05-2026
-- ultima modificacion: 17-06-2026
---------------------------------------

CREATE TABLE tbl_empresas(
    fld_codempresa VARCHAR2(15),
    fld_nombre VARCHAR2(150),
    fld_direccion VARCHAR2(60),
    fld_telefono VARCHAR2(10)
);

---------------------------------------
-- nombre: tbl_proveedores
-- fecha de creacion: 14-05-2026
-- ultima modificacion: 17-06-2026
---------------------------------------

CREATE TABLE tbl_proveedores(
    fld_codproveedor VARCHAR2(15),
    fld_nombre VARCHAR2(100),
    fld_email VARCHAR2(30),
    fld_telefono VARCHAR2(10),
    fld_direccion VARCHAR2(60)
);

---------------------------------------
-- nombre: tbl_productos
-- fecha de creacion: 11-06-2026
-- ultima modificacion: 17-06-2026
---------------------------------------

CREATE TABLE tbl_productos(
    fld_codproducto VARCHAR2(15),
    fld_nombre VARCHAR2(100),
    fld_precio NUMBER(12)
);

---------------------------------------
-- nombre: tbl_clientes
-- fecha de creacion: 14-05-2026
-- ultima modificacion: 17-06-2026
---------------------------------------

CREATE TABLE tbl_clientes(
    fld_codcliente VARCHAR2(15),
    fld_nombre VARCHAR2(100),
    fld_codempresa VARCHAR2(15),
    fld_telefono VARCHAR2(10),
    fld_direccion VARCHAR2(60)
);

---------------------------------------
-- nombre: tbl_empleados
-- fecha de creacion: 14-05-2026
-- ultima modificacion: 17-06-2026
---------------------------------------

CREATE TABLE tbl_empleados(
    fld_codempleado VARCHAR2(15),
    fld_nombre VARCHAR2(30),
    fld_apellido VARCHAR2(30),
    fld_cargo VARCHAR2(30),
    fld_salariof NUMBER(12)
);

---------------------------------------
-- nombre: tbl_compras
-- fecha de creacion: 14-05-2026
-- ultima modificacion: 17-06-2026
---------------------------------------

CREATE TABLE tbl_compras(
    fld_codcompra VARCHAR2(15),
    fld_fechacompra DATE,
    fld_codproveedor VARCHAR2(15),
    fld_codproducto VARCHAR2(15), 
    fld_cantproducto NUMBER(12)
);  

---------------------------------------
-- nombre: tbl_ventas
-- fecha de creacion: 14-05-2026
-- ultima modificacion: 17-06-2026
---------------------------------------

CREATE TABLE tbl_ventas(
    fld_codventa VARCHAR2(15),
    fld_codempleado VARCHAR2(15),     
    fld_codcliente VARCHAR2(15), 
    fld_codproducto VARCHAR2(15),
    fld_cantproducto NUMBER(12),
    fld_fechaventa DATE
);