-- SCRIPT DATOS BASICOS, NO USAR INSERT SE DEBE AGREGAR CON PROCEDIMIENTO ALMACENADO

-- GRABAR

EXEC SP_EMPRESAS_GRABAR('12345','SANTA CRUZ','CALLE 24 #34 64',3458905647)

BEGIN

SP_EMPRESAS_GRABAR('12345','santa cruz','calle 56 #24 26',3458905647);

END;

-- MODIFICAR 

EXEC SP_EMPRESAS_MODIFICAR('12345','CARNECOL','25 #35 65',3557803452)

-- ELIMINAR

EXEC SP_EMPRESAS_ELIMINAR('12345')

-- CONSULTAR

DECLARE 
nombre varchar2(150);
direccion varchar2(60);
telefono varchar2(10);
begin
SP_EMPRESAS_CONSULTAR('12345',nombre,direccion,telefono);
dbms_output.put_line('nombre: ' || nombre ||'direccion: '|| direccion ||'telefono: '||telefono);
END;

