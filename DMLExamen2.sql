-- ===========================
-- Países
-- ===========================
INSERT INTO Pais (Pais) VALUES
('Colombia'),
('México'),
('Estados Unidos'),
('España'),
('Argentina'),
('Venezuela'),
('Puerto Rico'),
('Cuba');

-- ===========================
-- Tipos
-- ===========================
INSERT INTO Tipo (Tipo) VALUES
('Solista'),
('Grupo');

-- ===========================
-- Ritmos
-- ===========================
INSERT INTO Ritmo (Ritmo) VALUES
('Balada'),
('Salsa'),
('Vallenato'),
('Rock'),
('Pop'),
('Reggaeton');

-- ===========================
-- Intérpretes
-- ===========================
INSERT INTO Interprete (Nombre, IdPais, IdTipo) VALUES
('JUANES', 1, 1),          -- Solista, Colombia
('Shakira', 1, 1),         -- Solista, Colombia
('Carlos Vives', 1, 1),    -- Solista, Colombia
('Maná', 2, 2),            -- Grupo, México
('Marc Anthony', 3, 1),    -- Solista, USA
('Celia Cruz', 8, 1),      -- Solista, Cuba
('Grupo Niche', 1, 2);     -- Grupo, Colombia (nuevo para Salsa)

-- ===========================
-- Canciones
-- ===========================
INSERT INTO Cancion (Titulo) VALUES
('A Dios le Pido'),
('La Camisa Negra'),
('Lluvia'),
('Candilejas'),
('Malaguena');

-- ===========================
-- Compositores
-- ===========================
INSERT INTO Compositor (Nombre) VALUES
('Juan Esteban Aristizabal - JUANES'),
('Shakira Isabel Mebarak - Shakira'),
('Carlos Vives Restrepo - Carlos Vives'),
('Armando Manzanero - Manzanero'),
('Agustín Lara - Lara');

-- ===========================
-- Canción–Compositor
-- ===========================
INSERT INTO CancionCompositor (IdCancion, IdCompositor) VALUES
(1, 1), (2, 1), (3, 2), (4, 4), (5, 5);

-- ===========================
-- Interpretaciones
-- ===========================
INSERT INTO Interpretacion (IdCancion, IdInterprete, IdRitmo) VALUES
(1, 1, 4),   -- JUANES - Rock
(2, 1, 4),   -- JUANES - Rock
(3, 2, 1),   -- Shakira - Balada
(3, 5, 2),   -- Marc Anthony - Salsa
(4, 4, 1),   -- Maná - Balada
(5, 6, 1);   -- Celia Cruz - Balada

-- ===========================
-- Interpretación corregida para Grupo Niche en Salsa
-- ===========================
DECLARE @IdGrupoNiche INT;
SELECT @IdGrupoNiche = Id FROM Interprete WHERE Nombre = 'Grupo Niche';

INSERT INTO Interpretacion (IdCancion, IdInterprete, IdRitmo)
VALUES (3, @IdGrupoNiche, 2);   -- Lluvia - Grupo Niche - Salsa
