-- SCRIPT FUNCIONES

-- FUNCION TBL_COMPRAS --

create or replace function calcular_total_compra(
codcompra VARCHAR, cantidad NUMBER, precio_unitario NUMBER, iva NUMBER) return VARCHAR2
    IS
        subtotal NUMBER;
        monto_iva NUMBER;
        total NUMBER;
        resultado VARCHAR2(200);
    BEGIN
        subtotal := cantidad * precio_unitario;
        monto_iva := subtotal * iva/100;
        total := subtotal + monto_iva;
        resultado := 'Compra '||codcompra||' - Cantidad: '||cantidad||' | Precio unitario: '||precio_unitario||' | Subtotal: '||subtotal||' | IVA ('||iva||'%): '||monto_iva||' | TOTAL: '||total;
    return resultado;
    EXCEPTION
    WHEN OTHERS THEN 
        dbms_output.put_line('error en el calculo del total de la compra');

END calcular_total_compra;
/

-- FUNCION TBL_VENTAS --

create or replace function calcular_venta(
codventa VARCHAR, cantidad NUMBER, precio NUMBER, descuento NUMBER, comision NUMBER) return VARCHAR2
    IS
        subtotal NUMBER;
        descu NUMBER;
        neto NUMBER;
        comision_empleado NUMBER;
        total_pagar NUMBER;
        resultado VARCHAR2(200);
    BEGIN
        subtotal := cantidad * precio;
        descu := subtotal * descuento/100;
        neto := subtotal - descu;
        comision_empleado := neto * comision/100;
        total_pagar := neto;
        resultado := 'Venta '||codventa||' | Cantidad: '||cantidad||' | Precio: '||precio||' | Subtotal: '||subtotal||' | Descuento ('||descuento||'%): '||descu||' | Neto: '||neto||' | Comision empleado ('||comision||'%): '||comision_empleado||' | TOTAL: '||total_pagar;
    return resultado;
    EXCEPTION
    WHEN OTHERS THEN 
        dbms_output.put_line('error en el calculo de la venta');

END calcular_venta;
/

select calcular_total_compra('COM001', 10, 5000, 19) as total_compra from dual;

select calcular_venta('VTA001', 5, 10000, 10, 5) as detalle_venta from dual;