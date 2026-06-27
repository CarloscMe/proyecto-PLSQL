
-- PRIMARY KEY --

ALTER TABLE tbl_empresas ADD CONSTRAINT pk_codempresa PRIMARY KEY(fld_codempresa);

ALTER TABLE tbl_proveedores ADD CONSTRAINT pk_codproveedor PRIMARY KEY(fld_codproveedor);

ALTER TABLE tbl_productos ADD CONSTRAINT pk_codproducto PRIMARY KEY(fld_codproducto);

ALTER TABLE tbl_clientes ADD CONSTRAINT pk_codcliente PRIMARY KEY(fld_codcliente);

ALTER TABLE tbl_empleados ADD CONSTRAINT pk_codempleado PRIMARY KEY(fld_codempleado);

ALTER TABLE tbl_compras ADD CONSTRAINT pk_codcompra PRIMARY KEY(fld_codcompra);

ALTER TABLE tbl_ventas ADD CONSTRAINT pk_codventa PRIMARY KEY(fld_codventa);

-- FOREIGN KEY --

ALTER TABLE tbl_clientes ADD CONSTRAINT fk_codempresa FOREIGN KEY(fld_codempresa) REFERENCES tbl_empresas(fld_codempresa);

ALTER TABLE tbl_compras ADD CONSTRAINT fk_codproveedor FOREIGN KEY(fld_codproveedor) REFERENCES tbl_proveedores(fld_codproveedor);

ALTER TABLE tbl_compras ADD CONSTRAINT fk_codproducto FOREIGN KEY(fld_codproducto) REFERENCES tbl_productos(fld_codproducto);

ALTER TABLE tbl_ventas ADD CONSTRAINT fk_codempleado FOREIGN KEY(fld_codempleado) REFERENCES tbl_empleados(fld_codempleado);

ALTER TABLE tbl_ventas ADD CONSTRAINT fk_codcliente FOREIGN KEY(fld_codcliente) REFERENCES tbl_clientes(fld_codcliente);

ALTER TABLE tbl_ventas ADD CONSTRAINT fk_codproducto_venta FOREIGN KEY(fld_codproducto) REFERENCES tbl_productos(fld_codproducto);

-- UNIQUE --

ALTER TABLE tbl_empresas ADD(
    CONSTRAINT uk_nombre_empr UNIQUE(fld_nombre), CONSTRAINT uk_direccion_empr UNIQUE (fld_direccion),
    CONSTRAINT uk_telefono_empr UNIQUE(fld_telefono)
);

ALTER TABLE tbl_proveedores ADD(
    CONSTRAINT uk_nombre_prov UNIQUE(fld_nombre), CONSTRAINT uk_email_prov UNIQUE (fld_email),
    CONSTRAINT uk_telefono_prov UNIQUE(fld_telefono), CONSTRAINT uk_direccion_prov UNIQUE (fld_direccion)
);

ALTER TABLE tbl_productos ADD(
    CONSTRAINT uk_nombre_prod UNIQUE(fld_nombre)
);

ALTER TABLE tbl_clientes ADD(
    CONSTRAINT uk_nombre_cli UNIQUE(fld_nombre), CONSTRAINT uk_telefono_cli UNIQUE (fld_telefono),
    CONSTRAINT uk_direccion_cli UNIQUE (fld_direccion)
);

ALTER TABLE tbl_empleados ADD(
    CONSTRAINT uk_nombre_empl UNIQUE(fld_nombre), CONSTRAINT uk_apellido_empl UNIQUE (fld_apellido)
);

-- CHECK --

ALTER TABLE tbl_ventas ADD CONSTRAINT chk_cantproducto_ven CHECK (fld_cantproducto > 0);

ALTER TABLE tbl_compras ADD CONSTRAINT chk_cantproducto_com CHECK (fld_cantproducto > 0);

ALTER TABLE tbl_empleados ADD CONSTRAINT chk_salariof CHECK (fld_salariof > 0);

-- NOT NULL --

ALTER TABLE tbl_empresas MODIFY(
    fld_nombre NOT NULL, fld_direccion NOT NULL,
    fld_telefono NOT NULL
    
);

ALTER TABLE tbl_proveedores MODIFY(
    fld_nombre NOT NULL, fld_email NOT NULL,
    fld_telefono NOT NULL, fld_direccion NOT NULL
    
);

ALTER TABLE tbl_productos MODIFY(
    fld_nombre NOT NULL, fld_precio NOT NULL
    
);

ALTER TABLE tbl_clientes MODIFY(
    fld_nombre NOT NULL, fld_codempresa NOT NULL,
    fld_telefono NOT NULL, fld_direccion NOT NULL
    
);

ALTER TABLE tbl_empleados MODIFY(
    fld_nombre NOT NULL, fld_apellido NOT NULL,
    fld_cargo NOT NULL, fld_salariof NOT NULL
    
);

ALTER TABLE tbl_compras MODIFY(
    fld_fechacompra NOT NULL, fld_codproveedor NOT NULL,
    fld_codproducto NOT NULL
);

ALTER TABLE tbl_ventas MODIFY(
    fld_codempleado NOT NULL, fld_codcliente NOT NULL,
    fld_codproducto NOT NULL, fld_fechaventa NOT NULL
    
);

