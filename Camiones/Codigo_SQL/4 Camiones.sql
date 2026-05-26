/*
4. Camiones
*/

CREATE TABLE camion (
    matricula VARCHAR(20) PRIMARY KEY,
    modelo    VARCHAR(100) NOT NULL,
    tipo      VARCHAR(50) NOT NULL,
    potencia  VARCHAR(50) NOT NULL
);

CREATE TABLE camionero (
    id_camionero       VARCHAR(10) PRIMARY KEY,
    nombre             VARCHAR(100) NOT NULL,
    apellido           VARCHAR(100) NOT NULL,
    numero_existencias INT DEFAULT 0,
    precio             DECIMAL(10,2) NOT NULL
);

CREATE TABLE camion_camionero (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    codigo_camion VARCHAR(20),
    codigo_camionero VARCHAR(10),
    FOREIGN KEY (codigo_camion)    REFERENCES camion(matricula),
    FOREIGN KEY (codigo_camionero) REFERENCES camionero(id_camionero)
);

CREATE TABLE provincia (
    id_provincia VARCHAR(10) PRIMARY KEY,
    telefono     VARCHAR(15) NOT NULL
);

CREATE TABLE paquete (
    id_paquete       VARCHAR(10) PRIMARY KEY,
    descripcion      TEXT,
    destino          VARCHAR(150) NOT NULL,
    codigo_camionero VARCHAR(10),
    codigo_provincia VARCHAR(10),
    FOREIGN KEY (codigo_camionero) REFERENCES camionero(id_camionero),
    FOREIGN KEY (codigo_provincia) REFERENCES provincia(id_provincia) 
);

