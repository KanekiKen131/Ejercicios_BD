/*
2. Tienda Informatica
*/

CREATE TABLE producto (
    id_producto        VARCHAR(10) PRIMARY KEY,
    descripcion        VARCHAR(100) NOT NULL,
    precio             DECIMAL(10,2) NOT NULL,
    numero_existencias INT DEFAULT 0
);

CREATE TABLE cliente (
    id_cliente VARCHAR(10) PRIMARY KEY,
    nombre     VARCHAR(50) NOT NULL,
    apellido   VARCHAR(50) NOT NULL,
    telefono   VARCHAR(15)
);

CREATE TABLE compra (
    id_compra       VARCHAR(10) PRIMARY KEY,
    fecha           DATE NOT NULL,
    codigo_producto VARCHAR(10),
    codigo_cliente  VARCHAR(10),
    FOREIGN KEY (codigo_producto) REFERENCES producto(id_producto),
    FOREIGN KEY (codigo_cliente)  REFERENCES cliente(id_cliente)
);

CREATE TABLE proveedor (
    id_proveedor        VARCHAR(10) PRIMARY KEY,
    nombres             VARCHAR(50) NOT NULL,
    apellidos           VARCHAR(50) NOT NULL,
    telefono            VARCHAR(15),
    direccion_provincia VARCHAR(100)
);

CREATE TABLE compra_proveedor (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    codigo_compra   VARCHAR(10),
    codigo_proveedor VARCHAR(10),
    FOREIGN KEY (codigo_compra)    REFERENCES compra(id_compra),
    FOREIGN KEY (codigo_proveedor) REFERENCES proveedor(id_proveedor)
);

