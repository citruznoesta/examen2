-- ============================
-- TABLAS DE DISCORGRAFÍA
-- ============================

CREATE TABLE Pais (
    Id INT PRIMARY KEY IDENTITY,
    Pais NVARCHAR(100) NOT NULL
);

CREATE TABLE Tipo (
    Id INT PRIMARY KEY IDENTITY,
    Tipo NVARCHAR(50) NOT NULL
);

CREATE TABLE Ritmo (
    Id INT PRIMARY KEY IDENTITY,
    Ritmo NVARCHAR(50) NOT NULL
);

CREATE TABLE Interprete (
    Id INT PRIMARY KEY IDENTITY,
    Nombre NVARCHAR(100) NOT NULL,
    IdPais INT NOT NULL,
    IdTipo INT NOT NULL,
    FOREIGN KEY (IdPais) REFERENCES Pais(Id),
    FOREIGN KEY (IdTipo) REFERENCES Tipo(Id)
);

CREATE TABLE Cancion (
    Id INT PRIMARY KEY IDENTITY,
    Titulo NVARCHAR(150) NOT NULL
);

CREATE TABLE Compositor (
    Id INT PRIMARY KEY IDENTITY,
    Nombre NVARCHAR(150) NOT NULL
);

CREATE TABLE Interpretacion (
    IdCancion INT NOT NULL,
    IdInterprete INT NOT NULL,
    IdRitmo INT NOT NULL,
    PRIMARY KEY (IdCancion, IdInterprete, IdRitmo),
    FOREIGN KEY (IdCancion) REFERENCES Cancion(Id),
    FOREIGN KEY (IdInterprete) REFERENCES Interprete(Id),
    FOREIGN KEY (IdRitmo) REFERENCES Ritmo(Id)
);

CREATE TABLE CancionCompositor (
    IdCancion INT NOT NULL,
    IdCompositor INT NOT NULL,
    PRIMARY KEY (IdCancion, IdCompositor),
    FOREIGN KEY (IdCancion) REFERENCES Cancion(Id),
    FOREIGN KEY (IdCompositor) REFERENCES Compositor(Id)
);
