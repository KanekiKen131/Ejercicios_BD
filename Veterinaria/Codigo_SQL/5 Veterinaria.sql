/*
5. Veterinaria
*/

CREATE TABLE propietario (
    cedula_propietario VARCHAR(15) PRIMARY KEY,
    nombres            VARCHAR(100) NOT NULL,
    apellidos          VARCHAR(100) NOT NULL,
    direccion          VARCHAR(200),
    telefonos          VARCHAR(15)
);

CREATE TABLE contacto_emergencia (
    cedula_emergencia  VARCHAR(15) PRIMARY KEY,
    nombre             VARCHAR(100) NOT NULL,
    codigo_propietario VARCHAR(15),
    FOREIGN KEY (codigo_propietario) REFERENCES propietario(cedula_propietario)
);

CREATE TABLE mascota (
    id_mascota         VARCHAR(10) PRIMARY KEY,
    nombre             VARCHAR(100) NOT NULL,
    raza               VARCHAR(50),
    fecha_nacimiento   DATE,
    codigo_propietario VARCHAR(15),
    FOREIGN KEY (codigo_propietario) REFERENCES propietario(cedula_propietario)
);

CREATE TABLE consulta (
    id_consulta VARCHAR(10) PRIMARY KEY,
    diagnostico TEXT,
    fecha       DATE NOT NULL
);

CREATE TABLE mascota_consulta (
    id             INT AUTO_INCREMENT PRIMARY KEY,
    codigo_mascota VARCHAR(10),
    codigo_consulta VARCHAR(10),
    FOREIGN KEY (codigo_mascota)  REFERENCES mascota(id_mascota),
    FOREIGN KEY (codigo_consulta) REFERENCES consulta(id_consulta)
);

CREATE TABLE personal (
    id_personal     VARCHAR(10) PRIMARY KEY,
    cedula_personal VARCHAR(15) NOT NULL,
    nombre          VARCHAR(100) NOT NULL
);

CREATE TABLE veterinario (
    id_personal  VARCHAR(10) PRIMARY KEY,
    fecha_alta   DATE NOT NULL,
    especialidad VARCHAR(100),
    FOREIGN KEY (id_personal) REFERENCES personal(id_personal)
);

CREATE TABLE auxiliar (
    id_personal VARCHAR(10) PRIMARY KEY,
    cotizacion  DECIMAL(10,2) DEFAULT 0.00,
    FOREIGN KEY (id_personal) REFERENCES personal(id_personal)
);

CREATE TABLE personal_consulta (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    codigo_personal VARCHAR(10),
    codigo_consulta VARCHAR(10),
    FOREIGN KEY (codigo_personal) REFERENCES personal(id_personal),
    FOREIGN KEY (codigo_consulta) REFERENCES consulta(id_consulta)
);

