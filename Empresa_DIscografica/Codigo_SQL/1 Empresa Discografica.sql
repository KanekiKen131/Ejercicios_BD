/*
1. Empresa Discografica
*/

CREATE TABLE manager (
    id_manager VARCHAR(10) PRIMARY KEY,
    nombre     VARCHAR(50) NOT NULL
);

CREATE TABLE artista (
    NIF_artista VARCHAR(15) PRIMARY KEY,
    nombre      VARCHAR(50) NOT NULL,
    codigo_manager VARCHAR(10),
    FOREIGN KEY (codigo_manager) REFERENCES manager(id_manager)
);

CREATE TABLE evento (
    id_evento         VARCHAR(10) PRIMARY KEY,
    Numero_asistentes INT DEFAULT 100,
    Fecha_celebracion DATE NOT NULL
);

CREATE TABLE artista_evento (
    id             INT AUTO_INCREMENT PRIMARY KEY,
    codigo_artista VARCHAR(15),
    codigo_evento  VARCHAR(10),
    FOREIGN KEY (codigo_artista) REFERENCES artista(NIF_artista),
    FOREIGN KEY (codigo_evento)  REFERENCES evento(id_evento)
);



