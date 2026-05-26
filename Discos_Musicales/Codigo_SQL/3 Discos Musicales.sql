/*
3. Discos Musicales
*/

CREATE TABLE cantante (
    id_cantante VARCHAR(10) PRIMARY KEY,
    nombre      VARCHAR(100) NOT NULL,
    pais        VARCHAR(100) NOT NULL
);

CREATE TABLE disco (
    id_disco       VARCHAR(10) PRIMARY KEY,
    titulo         VARCHAR(150) NOT NULL,
    precio         DECIMAL(10,2) NOT NULL,
    genero_musical VARCHAR(80),
    codigo_cantante VARCHAR(10),
    FOREIGN KEY (codigo_cantante) REFERENCES cantante(id_cantante)
);

CREATE TABLE cancion (
    id_cancion VARCHAR(10) PRIMARY KEY,
    nombre     VARCHAR(150) NOT NULL,
    posicion   INT DEFAULT 1
);

CREATE TABLE disco_cancion (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    codigo_disco  VARCHAR(10),
    codigo_cancion VARCHAR(10),
    FOREIGN KEY (codigo_disco)   REFERENCES disco(id_disco),
    FOREIGN KEY (codigo_cancion) REFERENCES cancion(id_cancion)
);

