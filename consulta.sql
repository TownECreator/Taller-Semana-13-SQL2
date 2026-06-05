-- Crear la base de datos académica
CREATE DATABASE GestionAcademicaUIDE;
GO

-- Habilitar el contexto de la base de datos recién creada
USE GestionAcademicaUIDE;
GO

-- Crear tabla Estudiantes
CREATE TABLE Estudiantes (
    id_estudiante INT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    carrera VARCHAR(100),
    promedio DECIMAL(3,2) NOT NULL,
    estado VARCHAR(20) NOT NULL
);

-- Crear tabla Profesores
CREATE TABLE Profesores (
    id_profesor INT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    departamento VARCHAR(50) NOT NULL,
    titulo VARCHAR(100) NOT NULL
);

-- Crear tabla Materias
CREATE TABLE Materias (
    id_materia INT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    creditos INT NOT NULL,
    departamento VARCHAR(50) NOT NULL
);

-- Crear tabla Departamentos
CREATE TABLE Departamentos (
    id_departamento INT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    facultad VARCHAR(50) NOT NULL
);

-- Crear tabla Inscripciones (Con restricciones de Integridad Referencial)
CREATE TABLE Inscripciones (
    id_inscripcion INT PRIMARY KEY,
    id_estudiante INT FOREIGN KEY REFERENCES Estudiantes(id_estudiante),
    id_materia INT FOREIGN KEY REFERENCES Materias(id_materia),
    nota_final DECIMAL(3,2) NOT NULL,
    semestre VARCHAR(20) NOT NULL
);
GO


-- =============================================================================
-- PARTE 2: INSERCIÓN MASIVA DE DATOS DE PRUEBA (DML)
-- =============================================================================

-- Insertar datos en la tabla Estudiantes
INSERT INTO Estudiantes (id_estudiante, nombre, apellido, fecha_nacimiento, carrera, promedio, estado) VALUES
(1, 'Juan', 'Pérez', '1998-01-15', 'Ingeniería en Sistemas', 3.5, 'activo'),
(2, 'María', 'López', '2000-03-20', 'Ingeniería Civil', 3.8, 'activo'),
(3, 'Carlos', 'Gómez', '1999-11-05', 'Ingeniería Industrial', 3.2, 'activo'),
(4, 'Ana', 'Rodríguez', '2001-05-12', 'Ingeniería en Sistemas', 3.7, 'activo'),
(5, 'Daniel', 'Martínez', '1999-09-25', 'Ingeniería Industrial', 3.2, 'activo'),
(6, 'Sofía', 'González', '2002-02-08', 'Ingeniería Civil', 3.9, 'activo'),
(7, 'Laura', 'Vargas', '2003-07-18', 'Ingeniería en Sistemas', 3.9, 'activo'),
(8, 'Diego', 'Torres', '2002-11-03', 'Ingeniería Civil', 3.6, 'activo'),
(9, 'Andrea', 'Morales', '2001-04-22', 'Ingeniería Industrial', 3.3, 'activo'),
(10, 'Pablo', 'Ruiz', '2000-08-15', 'Ingeniería en Sistemas', 3.5, 'activo'),
(11, 'Valentina', 'Castro', '2003-01-29', 'Ingeniería Civil', 3.8, 'activo'),
(12, 'Mateo', 'Suárez', '2002-06-11', 'Ingeniería Industrial', 3.1, 'activo'),
(13, 'Camila', 'Ramírez', '2001-10-25', 'Ingeniería en Sistemas', 3.7, 'activo'),
(14, 'Sebastián', 'Jiménez', '2000-03-12', 'Ingeniería Civil', 3.4, 'activo'),
(15, 'Mariana', 'Hernández', '1999-09-25', 'Ingeniería Industrial', 3.2, 'activo'),
(16, 'Nicolás', 'Gómez', '2003-02-08', 'Ingeniería en Sistemas', 3.9, 'activo'),
(17, 'Sofía', 'López', '2002-07-18', 'Ingeniería Civil', 3.6, 'activo'),
(18, 'Lucas', 'Pérez', '2001-11-03', 'Ingeniería Industrial', 3.3, 'activo'),
(19, 'Camila', 'Martínez', '2000-04-22', 'Ingeniería en Sistemas', 3.5, 'activo'),
(20, 'Mateo', 'Rodríguez', '2003-01-29', 'Ingeniería Civil', 3.8, 'activo');

-- Insertar datos en la tabla Profesores
INSERT INTO Profesores (id_profesor, nombre, apellido, departamento, titulo) VALUES
(101, 'Ana', 'García', 'Computación', 'Doctor en Informática'),
(102, 'Pedro', 'Rodríguez', 'Civil', 'Magister en Ingeniería'),
(103, 'Laura', 'Martínez', 'Industrial', 'Doctor en Administración'),
(104, 'Carlos', 'Hernández', 'Computación', 'Magister en Ciencias de la Computación'),
(105, 'María', 'Sánchez', 'Civil', 'Doctora en Ingeniería Civil'),
(106, 'Juan', 'López', 'Industrial', 'Magister en Administración de Empresas'),
(107, 'Javier', 'Santos', 'Computación', 'Doctor en Inteligencia Artificial'),
(108, 'María', 'Fernández', 'Civil', 'Magister en Estructuras'),
(109, 'Carlos', 'Díaz', 'Industrial', 'Especialista en Logística'),
(110, 'Ana', 'Moreno', 'Computación', 'Magister en Ingeniería de Software'),
(111, 'Pedro', 'Gómez', 'Civil', 'Doctor en Geotecnia'),
(112, 'Laura', 'Pérez', 'Industrial', 'Especialista en Gestión de Calidad');

-- Insertar datos en la tabla Materias
INSERT INTO Materias (id_materia, nombre, creditos, departamento) VALUES
(201, 'Bases de Datos', 4, 'Computación'),
(202, 'Cálculo', 3, 'Matemáticas'),
(203, 'Resistencia de Materiales', 3, 'Civil'),
(204, 'Álgebra Lineal', 3, 'Matemáticas'),
(205, 'Programación Orientada a Objetos', 4, 'Computación'),
(206, 'Mecánica de Suelos', 3, 'Civil'),
(207, 'Arquitectura de Computadoras', 4, 'Computación'),
(208, 'Estadística', 3, 'Matemáticas'),
(209, 'Hidráulica', 3, 'Civil'),
(210, 'Investigación de Operaciones', 3, 'Industrial'),
(211, 'Teoría de Lenguajes', 3, 'Computación'),
(212, 'Mecánica de Fluidos', 3, 'Civil');

-- Insertar datos en la tabla Departamentos
INSERT INTO Departamentos (id_departamento, nombre, facultad) VALUES
(301, 'Computación', 'Ingeniería'),
(302, 'Civil', 'Ingeniería'),
(303, 'Industrial', 'Ingeniería'),
(304, 'Electrónica', 'Ingeniería'),
(305, 'Química', 'Ciencias'),
(306, 'Biología', 'Ciencias'),
(307, 'Mecánica', 'Ingeniería'),
(308, 'Electrónica', 'Ingeniería'),
(309, 'Bioquímica', 'Ciencias'),
(310, 'Física', 'Ciencias');

-- Insertar datos en la tabla Inscripciones
INSERT INTO Inscripciones (id_inscripcion, id_estudiante, id_materia, nota_final, semestre) VALUES
(401, 1, 201, 3.8, '2023-1'),
(402, 2, 203, 4.0, '2023-1'),
(403, 3, 201, 3.5, '2023-1'),
(404, 1, 204, 3.5, '2023-1'),
(405, 2, 205, 4.0, '2023-1'),
(406, 3, 206, 3.2, '2023-2'),
(407, 7, 207, 3.9, '2023-1'),
(408, 8, 209, 3.6, '2023-1'),
(409, 9, 210, 3.3, '2023-2'),
(410, 10, 207, 3.5, '2023-1'),
(411, 11, 209, 3.8, '2023-1'),
(412, 12, 210, 3.1, '2023-2'),
(413, 1, 207, 3.7, '2023-2'),
(414, 2, 209, 3.9, '2023-2'),
(415, 3, 210, 3.2, '2023-1'),
(416, 4, 207, 3.5, '2023-2'),
(417, 5, 209, 3.8, '2023-1'),
(418, 6, 210, 3.1, '2023-2'),
(419, 7, 211, 4.0, '2023-1'),
(420, 8, 212, 3.6, '2023-2'),
(421, 9, 207, 3.3, '2023-1'),
(422, 10, 209, 3.5, '2023-2'),
(423, 11, 210, 3.8, '2023-1'),
(424, 12, 211, 3.1, '2023-2'),
(425, 13, 212, 3.7, '2023-1'),
(426, 14, 207, 3.4, '2023-2'),
(427, 15, 209, 3.2, '2023-1'),
(428, 16, 210, 3.9, '2023-2'),
(429, 17, 211, 3.6, '2023-1'),
(430, 18, 212, 3.3, '2023-2'),
(431, 19, 207, 3.5, '2023-1'),
(432, 20, 209, 3.8, '2023-2');
GO


-- =============================================================================
-- PARTE 3: RESOLUCIÓN DE CONSULTAS SOLICITADAS
-- =============================================================================

-- -----------------------------------------------------------------------------
-- Literal 1: Actualizar al estudiante Mateo Rodríguez que su carrera sea NULL
-- Concepto Avanzado: Asignación explícita de incertidumbre (NULL) sobre una tupla.
-- -----------------------------------------------------------------------------
UPDATE Estudiantes
SET Estudiantes.carrera = NULL
WHERE Estudiantes.nombre = 'Mateo' 
  AND Estudiantes.apellido = 'Rodríguez';


-- -----------------------------------------------------------------------------
-- Literal 2: Mostrar los estudiantes que tienen al menos una inscripción.
-- Concepto Avanzado: Puertas lógicas correlacionadas utilizando la función EXISTS.
-- -----------------------------------------------------------------------------
SELECT Estudiantes.id_estudiante, Estudiantes.nombre, Estudiantes.apellido, Estudiantes.carrera
FROM Estudiantes
WHERE EXISTS (
    SELECT 1 
    FROM Inscripciones 
    WHERE Inscripciones.id_estudiante = Estudiantes.id_estudiante
);


-- -----------------------------------------------------------------------------
-- Literal 3: Mostrar estudiantes junto con las materias que cursan.
-- Concepto Avanzado: Fusión de múltiples dimensiones mediante la cláusula INNER JOIN.
-- -----------------------------------------------------------------------------
SELECT Estudiantes.nombre, Estudiantes.apellido, Materias.nombre AS nombre_materia
FROM Estudiantes
INNER JOIN Inscripciones ON Estudiantes.id_estudiante = Inscripciones.id_estudiante
INNER JOIN Materias ON Inscripciones.id_materia = Materias.id_materia;


-- -----------------------------------------------------------------------------
-- Literal 4: Mostrar todos los estudiantes, incluso aquellos que no tengan inscripciones.
-- Concepto Avanzado: Uso de LEFT OUTER JOIN para preservar las entidades del conjunto izquierdo.
-- -----------------------------------------------------------------------------
SELECT Estudiantes.nombre, Estudiantes.apellido, Inscripciones.id_inscripcion, Inscripciones.semestre
FROM Estudiantes
LEFT OUTER JOIN Inscripciones ON Estudiantes.id_estudiante = Inscripciones.id_estudiante;


-- -----------------------------------------------------------------------------
-- Literal 5: Cantidad de estudiantes por carrera.
-- Concepto Avanzado: Pipeline arquitectónico completo (Agrupación GROUP BY + Función COUNT).
-- -----------------------------------------------------------------------------
SELECT Estudiantes.carrera, COUNT(Estudiantes.id_estudiante) AS Cantidad_Estudiantes
FROM Estudiantes
GROUP BY Estudiantes.carrera;


-- -----------------------------------------------------------------------------
-- Literal 6: Promedio de notas finales por materia.
-- Concepto Avanzado: Función Agregada AVG (Descarte automático de nulos matemáticos).
-- -----------------------------------------------------------------------------
SELECT Materias.nombre AS nombre_materia, AVG(Inscripciones.nota_final) AS Promedio_Notas
FROM Materias
INNER JOIN Inscripciones ON Materias.id_materia = Inscripciones.id_materia
GROUP BY Materias.nombre;

-- =============================================================================
-- FIN DEL ARCHIVO DE ENTREGA REQUERIDO
-- =============================================================================
