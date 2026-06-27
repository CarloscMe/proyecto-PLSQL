-- SCRIPT DE PROCEDIMIENTOS --

--------------------------------- PROCEDIMIENTOS TBL_EMPRESAS ---------------------------------------

    CREATE OR REPLACE PROCEDURE SP_EMPRESAS_GRABAR(
        P_CODEMPRESA IN VARCHAR2,P_NOMBRE IN VARCHAR2,P_DIRECCION IN VARCHAR2,
        P_TELEFONO IN VARCHAR2) IS
    BEGIN
        begin
            INSERT INTO TBL_EMPRESAS (FLD_CODEMPRESA,FLD_NOMBRE
                ,FLD_DIRECCION,FLD_TELEFONO) VALUES (
                P_CODEMPRESA,P_NOMBRE,P_DIRECCION,P_TELEFONO);
            COMMIT;
                dbms_output.put_line('El registro fue grabado con éxito');
        exception
            WHEN DUP_VAL_ON_INDEX THEN
                dbms_output.put_line('El registro ya existe, verifique');
            WHEN VALUE_ERROR THEN
                dbms_output.put_line('Hay un dato errado en la insercion');
            WHEN OTHERS THEN
                dbms_output.put_line('El registro ya existe, verfifique');
        end;
    END SP_EMPRESAS_GRABAR;
/
    CREATE OR REPLACE PROCEDURE SP_EMPRESAS_MODIFICAR(
        P_CODEMPRESA IN VARCHAR2,P_NOMBRE IN VARCHAR2,P_DIRECCION IN VARCHAR2,
        P_TELEFONO IN VARCHAR2) IS
    BEGIN
        begin
            UPDATE TBL_EMPRESAS SET
                FLD_NOMBRE = P_NOMBRE,FLD_DIRECCION = P_DIRECCION
                ,FLD_TELEFONO = P_TELEFONO
                WHERE FLD_CODEMPRESA = P_CODEMPRESA;
            COMMIT;
                dbms_output.put_line('El registro fue modificado con éxito');
        exception
            WHEN NO_DATA_FOUND THEN
                dbms_output.put_line('El registro no existe');
            WHEN VALUE_ERROR THEN
                dbms_output.put_line('Hay un dato errado en la insercion');
            WHEN OTHERS THEN
                dbms_output.put_line('El registro ya existe, verfifique');
        end;
    END SP_EMPRESAS_MODIFICAR;
/
    CREATE OR REPLACE PROCEDURE SP_EMPRESAS_ELIMINAR(
        P_CODEMPRESA IN VARCHAR2) IS
    BEGIN
        begin
            DELETE FROM TBL_EMPRESAS WHERE FLD_CODEMPRESA = P_CODEMPRESA;
            COMMIT;
                dbms_output.put_line('El registro fue eliminado con éxito');
        exception
            WHEN NO_DATA_FOUND THEN
                dbms_output.put_line('El registro no existe');
            WHEN OTHERS THEN
                dbms_output.put_line('El registro ya existe, verfifique');
        end;
    END SP_EMPRESAS_ELIMINAR;
/   
    CREATE OR REPLACE PROCEDURE SP_EMPRESAS_CONSULTAR(
        P_CODEMPRESA IN VARCHAR2,P_NOMBRE OUT VARCHAR2,P_DIRECCION OUT VARCHAR2,P_TELEFONO OUT VARCHAR2) IS
    BEGIN
        begin
            SELECT FLD_NOMBRE,FLD_DIRECCION,FLD_TELEFONO
            INTO P_NOMBRE,P_DIRECCION,P_TELEFONO
            FROM TBL_EMPRESAS
            WHERE FLD_CODEMPRESA = P_CODEMPRESA;
        exception
            WHEN no_data_found THEN
                dbms_output.put_line('El registro no existe');
            WHEN too_many_rows THEN
                dbms_output.put_line('La información está duplicada');
            WHEN OTHERS THEN
                dbms_output.put_line('Hay un error en la consulta,verifique');
        end;
    END SP_EMPRESAS_CONSULTAR;
/
--------------------------------- PROCEDIMIENTOS TBL_PROVEEDORES ---------------------------------------

    CREATE OR REPLACE PROCEDURE SP_PROVEEDORES_GRABAR(
        P_CODPROVEEDOR IN VARCHAR2,P_NOMBRE IN VARCHAR2,P_EMAIL IN VARCHAR2,
        P_TELEFONO IN VARCHAR2,P_DIRECCION IN VARCHAR2) IS
    BEGIN
        begin
            INSERT INTO TBL_PROVEEDORES (FLD_CODPROVEEDOR,FLD_NOMBRE,FLD_EMAIL
                ,FLD_TELEFONO,FLD_DIRECCION) VALUES (
                P_CODPROVEEDOR,P_NOMBRE,P_EMAIL,P_TELEFONO,P_DIRECCION);
            COMMIT;
                dbms_output.put_line('El registro fue grabado con éxito');
        exception
            WHEN DUP_VAL_ON_INDEX THEN
                dbms_output.put_line('El registro ya existe, verifique');
            WHEN VALUE_ERROR THEN
                dbms_output.put_line('Hay un dato errado en la insercion');
            WHEN OTHERS THEN
                dbms_output.put_line('El registro ya existe, verfifique');
        end;
    END SP_PROVEEDORES_GRABAR;
/
    CREATE OR REPLACE PROCEDURE SP_PROVEEDORES_MODIFICAR(
        P_CODPROVEEDOR IN VARCHAR2,P_NOMBRE IN VARCHAR2,P_EMAIL IN VARCHAR2,
        P_TELEFONO IN VARCHAR2,P_DIRECCION IN VARCHAR2) IS
    BEGIN
        begin
            UPDATE TBL_PROVEEDORES SET
                FLD_NOMBRE = P_NOMBRE,FLD_EMAIL = P_EMAIL,FLD_TELEFONO = P_TELEFONO
                ,FLD_DIRECCION = P_DIRECCION
                WHERE FLD_CODPROVEEDOR = P_CODPROVEEDOR;
            COMMIT;
                dbms_output.put_line('El registro fue modificado con éxito');
        exception
            WHEN NO_DATA_FOUND THEN
                dbms_output.put_line('El registro no existe');
            WHEN VALUE_ERROR THEN
                dbms_output.put_line('Hay un dato errado en la insercion');
            WHEN OTHERS THEN
                dbms_output.put_line('El registro ya existe, verfifique');
        end;
    END SP_PROVEEDORES_MODIFICAR;
/
    CREATE OR REPLACE PROCEDURE SP_PROVEEDORES_ELIMINAR(
        P_CODPROVEEDOR IN VARCHAR2) IS
    BEGIN
        begin
            DELETE FROM TBL_PROVEEDORES WHERE FLD_CODPROVEEDOR = P_CODPROVEEDOR;
            COMMIT;
                dbms_output.put_line('El registro fue eliminado con éxito');
        exception
            WHEN NO_DATA_FOUND THEN
                dbms_output.put_line('El registro no existe');
            WHEN OTHERS THEN
                dbms_output.put_line('El registro ya existe, verfifique');
        end;
    END SP_PROVEEDORES_ELIMINAR;
/   
    CREATE OR REPLACE PROCEDURE SP_PROVEEDORES_CONSULTAR(
        P_CODPROVEEDOR IN VARCHAR2,P_NOMBRE OUT VARCHAR2,P_EMAIL OUT VARCHAR2,
        P_TELEFONO OUT VARCHAR2,P_DIRECCION OUT VARCHAR2) IS
    BEGIN
        begin
            SELECT FLD_NOMBRE,FLD_EMAIL,FLD_TELEFONO,FLD_DIRECCION
            INTO P_NOMBRE,P_EMAIL,P_TELEFONO,P_DIRECCION
            FROM TBL_PROVEEDORES
            WHERE FLD_CODPROVEEDOR = P_CODPROVEEDOR;
        exception
            WHEN no_data_found THEN
                dbms_output.put_line('El registro no existe');
            WHEN too_many_rows THEN
                dbms_output.put_line('La información está duplicada');
            WHEN OTHERS THEN
                dbms_output.put_line('Hay un error en la consulta,verifique');
        end;
    END SP_PROVEEDORES_CONSULTAR;
/
    
--------------------------------- PROCEDIMIENTOS TBL_PRODUCTOS ---------------------------------------

    CREATE OR REPLACE PROCEDURE SP_PRODUCTOS_GRABAR(
        P_CODPRODUCTO IN VARCHAR2,P_NOMBRE IN VARCHAR2,P_PRECIO IN NUMBER) IS
    BEGIN
        begin
            INSERT INTO TBL_PRODUCTOS (FLD_CODPRODUCTO,FLD_NOMBRE
                ,FLD_PRECIO) VALUES (
                P_CODPRODUCTO,P_NOMBRE,P_PRECIO);
            COMMIT;
                dbms_output.put_line('El registro fue grabado con éxito');
        exception
            WHEN DUP_VAL_ON_INDEX THEN
                dbms_output.put_line('El registro ya existe, verifique');
            WHEN VALUE_ERROR THEN
                dbms_output.put_line('Hay un dato errado en la insercion');
            WHEN OTHERS THEN
                dbms_output.put_line('El registro ya existe, verfifique');
        end;
    END SP_PRODUCTOS_GRABAR;
/
    CREATE OR REPLACE PROCEDURE SP_PRODUCTOS_MODIFICAR(
        P_CODPRODUCTO IN VARCHAR2,P_NOMBRE IN VARCHAR2,P_PRECIO IN NUMBER) IS
    BEGIN
        begin
            UPDATE TBL_PRODUCTOS SET
                FLD_NOMBRE = P_NOMBRE,FLD_PRECIO = P_PRECIO
                WHERE FLD_CODPRODUCTO = P_CODPRODUCTO;
            COMMIT;
                dbms_output.put_line('El registro fue modificado con éxito');
        exception
            WHEN NO_DATA_FOUND THEN
                dbms_output.put_line('El registro no existe');
            WHEN VALUE_ERROR THEN
                dbms_output.put_line('Hay un dato errado en la insercion');
            WHEN OTHERS THEN
                dbms_output.put_line('El registro ya existe, verfifique');
        end;
    END SP_PRODUCTOS_MODIFICAR;
/
    CREATE OR REPLACE PROCEDURE SP_PRODUCTOS_ELIMINAR(
        P_CODPRODUCTO IN VARCHAR2) IS
    BEGIN
        begin
            DELETE FROM TBL_PRODUCTOS WHERE FLD_CODPRODUCTO = P_CODPRODUCTO;
            COMMIT;
                dbms_output.put_line('El registro fue eliminado con éxito');
        exception
            WHEN NO_DATA_FOUND THEN
                dbms_output.put_line('El registro no existe');
            WHEN OTHERS THEN
                dbms_output.put_line('El registro ya existe, verfifique');
        end;
    END SP_PRODUCTOS_ELIMINAR;
/   
    CREATE OR REPLACE PROCEDURE SP_PRODUCTOS_CONSULTAR(
        P_CODPRODUCTO IN VARCHAR2,P_NOMBRE OUT VARCHAR2,P_PRECIO OUT NUMBER) IS
    BEGIN
        begin
            SELECT FLD_NOMBRE,FLD_PRECIO
            INTO P_NOMBRE,P_PRECIO
            FROM TBL_PRODUCTOS
            WHERE FLD_CODPRODUCTO = P_CODPRODUCTO;
        exception
            WHEN no_data_found THEN
                dbms_output.put_line('El registro no existe');
            WHEN too_many_rows THEN
                dbms_output.put_line('La información está duplicada');
            WHEN OTHERS THEN
                dbms_output.put_line('Hay un error en la consulta,verifique');
        end;
    END SP_PRODUCTOS_CONSULTAR;
/
    
--------------------------------- PROCEDIMIENTOS TBL_CLIENTES ---------------------------------------

    CREATE OR REPLACE PROCEDURE SP_CLIENTES_GRABAR(
        P_CODCLIENTE IN VARCHAR2,P_NOMBRE IN VARCHAR2,P_CODEMPRESA IN VARCHAR2,
        P_TELEFONO IN VARCHAR2,P_DIRECCION IN VARCHAR2) IS
    BEGIN
        begin
            INSERT INTO TBL_CLIENTES (FLD_CODCLIENTE,FLD_NOMBRE,FLD_CODEMPRESA
                ,FLD_TELEFONO,FLD_DIRECCION) VALUES (
                P_CODCLIENTE,P_NOMBRE,P_CODEMPRESA,P_TELEFONO,P_DIRECCION);
            COMMIT;
                dbms_output.put_line('El registro fue grabado con éxito');
        exception
            WHEN DUP_VAL_ON_INDEX THEN
                dbms_output.put_line('El registro ya existe, verifique');
            WHEN VALUE_ERROR THEN
                dbms_output.put_line('Hay un dato errado en la insercion');
            WHEN OTHERS THEN
                dbms_output.put_line('El registro ya existe, verfifique');
        end;
    END SP_CLIENTES_GRABAR;
/
    CREATE OR REPLACE PROCEDURE SP_CLIENTES_MODIFICAR(
        P_CODCLIENTE IN VARCHAR2,P_NOMBRE IN VARCHAR2,P_CODEMPRESA IN VARCHAR2,
        P_TELEFONO IN VARCHAR2,P_DIRECCION IN VARCHAR2) IS
    BEGIN
        begin
            UPDATE TBL_CLIENTES SET
                FLD_NOMBRE = P_NOMBRE,FLD_CODEMPRESA = P_CODEMPRESA,FLD_TELEFONO = P_TELEFONO
                ,FLD_DIRECCION = P_DIRECCION
                WHERE FLD_CODCLIENTE = P_CODCLIENTE;
            COMMIT;
                dbms_output.put_line('El registro fue modificado con éxito');
        exception
            WHEN NO_DATA_FOUND THEN
                dbms_output.put_line('El registro no existe');
            WHEN VALUE_ERROR THEN
                dbms_output.put_line('Hay un dato errado en la insercion');
            WHEN OTHERS THEN
                dbms_output.put_line('El registro ya existe, verfifique');
        end;
    END SP_CLIENTES_MODIFICAR;
/
    CREATE OR REPLACE PROCEDURE SP_CLIENTES_ELIMINAR(
        P_CODCLIENTE IN VARCHAR2) IS
    BEGIN
        begin
            DELETE FROM TBL_CLIENTES WHERE FLD_CODCLIENTE = P_CODCLIENTE;
            COMMIT;
                dbms_output.put_line('El registro fue eliminado con éxito');
        exception
            WHEN NO_DATA_FOUND THEN
                dbms_output.put_line('El registro no existe');
            WHEN OTHERS THEN
                dbms_output.put_line('El registro ya existe, verfifique');
        end;
    END SP_CLIENTES_ELIMINAR;
/   
    CREATE OR REPLACE PROCEDURE SP_CLIENTES_CONSULTAR(
        P_CODCLIENTE IN VARCHAR2,P_NOMBRE OUT VARCHAR2,P_CODEMPRESA OUT VARCHAR2,
        P_TELEFONO OUT VARCHAR2,P_DIRECCION OUT VARCHAR2) IS
    BEGIN
        begin
            SELECT FLD_NOMBRE,FLD_CODEMPRESA,FLD_TELEFONO,FLD_DIRECCION
            INTO P_NOMBRE,P_CODEMPRESA,P_TELEFONO,P_DIRECCION
            FROM TBL_CLIENTES
            WHERE FLD_CODCLIENTE = P_CODCLIENTE;
        exception
            WHEN no_data_found THEN
                dbms_output.put_line('El registro no existe');
            WHEN too_many_rows THEN
                dbms_output.put_line('La información está duplicada');
            WHEN OTHERS THEN
                dbms_output.put_line('Hay un error en la consulta,verifique');
        end;
    END SP_CLIENTES_CONSULTAR;
/
    
--------------------------------- PROCEDIMIENTOS TBL_EMPLEADOS ---------------------------------------

   CREATE OR REPLACE PROCEDURE SP_EMPLEADOS_GRABAR(
        P_CODEMPLEADO IN VARCHAR2,P_NOMBRE IN VARCHAR2,P_APELLIDO IN VARCHAR2,
        P_CARGO IN VARCHAR2,P_SALARIOF IN NUMBER) IS
    BEGIN
        begin
            INSERT INTO TBL_EMPLEADOS (FLD_CODEMPLEADO,FLD_NOMBRE,FLD_APELLIDO
                ,FLD_CARGO,FLD_SALARIOF) VALUES (
                P_CODEMPLEADO,P_NOMBRE,P_APELLIDO,P_CARGO,P_SALARIOF);
            COMMIT;
                dbms_output.put_line('El registro fue grabado con éxito');
        exception
            WHEN DUP_VAL_ON_INDEX THEN
                dbms_output.put_line('El registro ya existe, verifique');
            WHEN VALUE_ERROR THEN
                dbms_output.put_line('Hay un dato errado en la insercion');
            WHEN OTHERS THEN
                dbms_output.put_line('El registro ya existe, verfifique');
        end;
    END SP_EMPLEADOS_GRABAR;
/
    CREATE OR REPLACE PROCEDURE SP_EMPLEADOS_MODIFICAR(
        P_CODEMPLEADO IN VARCHAR2,P_NOMBRE IN VARCHAR2,P_APELLIDO IN VARCHAR2,
        P_CARGO IN VARCHAR2,P_SALARIOF IN NUMBER) IS
    BEGIN
        begin
            UPDATE TBL_EMPLEADOS SET
                FLD_NOMBRE = P_NOMBRE,FLD_APELLIDO = P_APELLIDO,FLD_CARGO = P_CARGO
                ,FLD_SALARIOF = P_SALARIOF
                WHERE FLD_CODEMPLEADO = P_CODEMPLEADO;
            COMMIT;
                dbms_output.put_line('El registro fue modificado con éxito');
        exception
            WHEN NO_DATA_FOUND THEN
                dbms_output.put_line('El registro no existe');
            WHEN VALUE_ERROR THEN
                dbms_output.put_line('Hay un dato errado en la insercion');
            WHEN OTHERS THEN
                dbms_output.put_line('El registro ya existe, verfifique');
        end;
    END SP_EMPLEADOS_MODIFICAR;
/
    CREATE OR REPLACE PROCEDURE SP_EMPLEADOS_ELIMINAR(
        P_CODEMPLEADO IN VARCHAR2) IS
    BEGIN
        begin
            DELETE FROM TBL_EMPLEADOS WHERE FLD_CODEMPLEADO = P_CODEMPLEADO;
            COMMIT;
                dbms_output.put_line('El registro fue eliminado con éxito');
        exception
            WHEN NO_DATA_FOUND THEN
                dbms_output.put_line('El registro no existe');
            WHEN OTHERS THEN
                dbms_output.put_line('El registro ya existe, verfifique');
        end;
    END SP_EMPLEADOS_ELIMINAR;
/   
    CREATE OR REPLACE PROCEDURE SP_EMPLEADOS_CONSULTAR(
        P_CODEMPLEADO IN VARCHAR2,P_NOMBRE OUT VARCHAR2,P_APELLIDO OUT VARCHAR2,
        P_CARGO OUT VARCHAR2,P_SALARIOF OUT NUMBER) IS
    BEGIN
        begin
            SELECT FLD_NOMBRE,FLD_APELLIDO,FLD_CARGO,FLD_SALARIOF
            INTO P_NOMBRE,P_APELLIDO,P_CARGO,P_SALARIOF
            FROM TBL_EMPLEADOS
            WHERE FLD_CODEMPLEADO = P_CODEMPLEADO;
        exception
            WHEN no_data_found THEN
                dbms_output.put_line('El registro no existe');
            WHEN too_many_rows THEN
                dbms_output.put_line('La información está duplicada');
            WHEN OTHERS THEN
                dbms_output.put_line('Hay un error en la consulta,verifique');
        end;
    END SP_EMPLEADOS_CONSULTAR;
/ 
    
--------------------------------- PROCEDIMIENTOS TBL_COMPRAS ---------------------------------------

    CREATE OR REPLACE PROCEDURE SP_COMPRAS_GRABAR(
        P_CODCOMPRA IN VARCHAR2,P_FECHACOMPRA IN DATE,P_CODPROVEEDOR IN VARCHAR2,
        P_CODPRODUCTO IN VARCHAR2,P_CANTPRODUCTO IN NUMBER) IS
    BEGIN
        begin
            INSERT INTO TBL_COMPRAS (FLD_CODCOMPRA,FLD_FECHACOMPRA,FLD_CODPROVEEDOR
                ,FLD_CODPRODUCTO,FLD_CANTPRODUCTO) VALUES (
                P_CODCOMPRA,P_FECHACOMPRA,P_CODPROVEEDOR,P_CODPRODUCTO,P_CANTPRODUCTO);
            COMMIT;
                dbms_output.put_line('El registro fue grabado con éxito');
        exception
            WHEN DUP_VAL_ON_INDEX THEN
                dbms_output.put_line('El registro ya existe, verifique');
            WHEN VALUE_ERROR THEN
                dbms_output.put_line('Hay un dato errado en la insercion');
            WHEN OTHERS THEN
                dbms_output.put_line('El registro ya existe, verfifique');
        end;
    END SP_COMPRAS_GRABAR;
/
    CREATE OR REPLACE PROCEDURE SP_COMPRAS_MODIFICAR(
        P_CODCOMPRA IN VARCHAR2,P_FECHACOMPRA IN DATE,P_CODPROVEEDOR IN VARCHAR2,
        P_CODPRODUCTO IN VARCHAR2,P_CANTPRODUCTO IN NUMBER) IS
    BEGIN
        begin
            UPDATE TBL_COMPRAS SET
                FLD_FECHACOMPRA = P_FECHACOMPRA,FLD_CODPROVEEDOR = P_CODPROVEEDOR,FLD_CODPRODUCTO = P_CODPRODUCTO
                ,FLD_CANTPRODUCTO = P_CANTPRODUCTO
                WHERE FLD_CODCOMPRA = P_CODCOMPRA;
            COMMIT;
                dbms_output.put_line('El registro fue modificado con éxito');
        exception
            WHEN NO_DATA_FOUND THEN
                dbms_output.put_line('El registro no existe');
            WHEN VALUE_ERROR THEN
                dbms_output.put_line('Hay un dato errado en la insercion');
            WHEN OTHERS THEN
                dbms_output.put_line('El registro ya existe, verfifique');
        end;
    END SP_COMPRAS_MODIFICAR;
/
    CREATE OR REPLACE PROCEDURE SP_COMPRAS_ELIMINAR(
        P_CODCOMPRA IN VARCHAR2) IS
    BEGIN
        begin
            DELETE FROM TBL_COMPRAS WHERE FLD_CODCOMPRA = P_CODCOMPRA;
            COMMIT;
                dbms_output.put_line('El registro fue eliminado con éxito');
        exception
            WHEN NO_DATA_FOUND THEN
                dbms_output.put_line('El registro no existe');
            WHEN OTHERS THEN
                dbms_output.put_line('El registro ya existe, verfifique');
        end;
    END SP_COMPRAS_ELIMINAR;
/   
    CREATE OR REPLACE PROCEDURE SP_COMPRAS_CONSULTAR(
        P_CODCOMPRA IN VARCHAR2,P_FECHACOMPRA OUT DATE,P_CODPROVEEDOR OUT VARCHAR2,
        P_CODPRODUCTO OUT VARCHAR2,P_CANTPRODUCTO OUT NUMBER) IS
    BEGIN
        begin
            SELECT FLD_FECHACOMPRA,FLD_CODPROVEEDOR,FLD_CODPRODUCTO,FLD_CANTPRODUCTO
            INTO P_FECHACOMPRA,P_CODPROVEEDOR,P_CODPRODUCTO,P_CANTPRODUCTO
            FROM TBL_COMPRAS
            WHERE FLD_CODCOMPRA = P_CODCOMPRA;
        exception
            WHEN no_data_found THEN
                dbms_output.put_line('El registro no existe');
            WHEN too_many_rows THEN
                dbms_output.put_line('La información está duplicada');
            WHEN OTHERS THEN
                dbms_output.put_line('Hay un error en la consulta,verifique');
        end;
    END SP_COMPRAS_CONSULTAR;
/
    
--------------------------------- PROCEDIMIENTOS TBL_VENTAS ---------------------------------------

    CREATE OR REPLACE PROCEDURE SP_VENTAS_GRABAR(
        P_CODVENTA IN VARCHAR2,P_CODEMPLEADO IN VARCHAR2,P_CODCLIENTE IN VARCHAR2,
        P_CODPRODUCTO IN VARCHAR2,P_CANTPRODUCTO IN NUMBER,P_FECHAVENTA IN DATE) IS
    BEGIN
        begin
            INSERT INTO TBL_VENTAS (FLD_CODVENTA,FLD_CODEMPLEADO,FLD_CODCLIENTE
                ,FLD_CODPRODUCTO,FLD_CANTPRODUCTO,FLD_FECHAVENTA) VALUES (
                P_CODVENTA,P_CODEMPLEADO,P_CODCLIENTE,P_CODPRODUCTO,P_CANTPRODUCTO,P_FECHAVENTA);
            COMMIT;
                dbms_output.put_line('El registro fue grabado con éxito');
        exception
            WHEN DUP_VAL_ON_INDEX THEN
                dbms_output.put_line('El registro ya existe, verifique');
            WHEN VALUE_ERROR THEN
                dbms_output.put_line('Hay un dato errado en la insercion');
            WHEN OTHERS THEN
                dbms_output.put_line('El registro ya existe, verfifique');
        end;
    END SP_VENTAS_GRABAR;
/
    CREATE OR REPLACE PROCEDURE SP_VENTAS_MODIFICAR(
        P_CODVENTA IN VARCHAR2,P_CODEMPLEADO IN VARCHAR2,P_CODCLIENTE IN VARCHAR2,
        P_CODPRODUCTO IN VARCHAR2,P_CANTPRODUCTO IN NUMBER,P_FECHAVENTA IN DATE) IS
    BEGIN
        begin
            UPDATE TBL_VENTAS SET
                FLD_CODEMPLEADO = P_CODEMPLEADO,FLD_CODCLIENTE = P_CODCLIENTE,FLD_CODPRODUCTO = P_CODPRODUCTO
                ,FLD_CANTPRODUCTO = P_CANTPRODUCTO,FLD_FECHAVENTA = P_FECHAVENTA
                WHERE FLD_CODVENTA = P_CODVENTA;
            COMMIT;
                dbms_output.put_line('El registro fue modificado con éxito');
        exception
            WHEN NO_DATA_FOUND THEN
                dbms_output.put_line('El registro no existe');
            WHEN VALUE_ERROR THEN
                dbms_output.put_line('Hay un dato errado en la insercion');
            WHEN OTHERS THEN
                dbms_output.put_line('El registro ya existe, verfifique');
        end;
    END SP_VENTAS_MODIFICAR;
/
    CREATE OR REPLACE PROCEDURE SP_VENTAS_ELIMINAR(
        P_CODVENTA IN VARCHAR2) IS
    BEGIN
        begin
            DELETE FROM TBL_VENTAS WHERE FLD_CODVENTA = P_CODVENTA;
            COMMIT;
                dbms_output.put_line('El registro fue eliminado con éxito');
        exception
            WHEN NO_DATA_FOUND THEN
                dbms_output.put_line('El registro no existe');
            WHEN OTHERS THEN
                dbms_output.put_line('El registro ya existe, verfifique');
        end;
    END SP_VENTAS_ELIMINAR;
/   
    CREATE OR REPLACE PROCEDURE SP_VENTAS_CONSULTAR(
        P_CODVENTA IN VARCHAR2,P_CODEMPLEADO OUT VARCHAR2,P_CODCLIENTE OUT VARCHAR2,
        P_CODPRODUCTO OUT VARCHAR2,P_CANTPRODUCTO OUT NUMBER,P_FECHAVENTA OUT DATE) IS
    BEGIN
        begin
            SELECT FLD_CODEMPLEADO,FLD_CODCLIENTE,FLD_CODPRODUCTO,FLD_CANTPRODUCTO,FLD_FECHAVENTA
            INTO P_CODEMPLEADO,P_CODCLIENTE,P_CODPRODUCTO,P_CANTPRODUCTO,P_FECHAVENTA
            FROM TBL_VENTAS
            WHERE FLD_CODVENTA = P_CODVENTA;
        exception
            WHEN no_data_found THEN
                dbms_output.put_line('El registro no existe');
            WHEN too_many_rows THEN
                dbms_output.put_line('La información está duplicada');
            WHEN OTHERS THEN
                dbms_output.put_line('Hay un error en la consulta,verifique');
        end;
    END SP_VENTAS_CONSULTAR;
/
