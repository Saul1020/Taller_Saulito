USE u484426513_ywypu;

CREATE TABLE Usuarios (
    IdUsuario INT NOT NULL AUTO_INCREMENT,
    IdComercio INT NOT NULL,
    IdNetUser CHAR(36) NULL,
    Nombres VARCHAR(100) NOT NULL,
    PrimerApellido VARCHAR(100) NOT NULL,
    SegundoApellido VARCHAR(100) NOT NULL,
    Identificacion VARCHAR(10) NOT NULL,
    CorreoElectronico VARCHAR(200) NOT NULL,
    FechaDeRegistro DATETIME NOT NULL,
    FechaDeModificacion DATETIME NULL,
    Estado TINYINT(1) NOT NULL,

    PRIMARY KEY (IdUsuario),

    CONSTRAINT fk_usuarios_comercio
        FOREIGN KEY (IdComercio) REFERENCES Comercios(IdComercio),

    CONSTRAINT uq_identificacion_usuario
        UNIQUE (Identificacion)
);
