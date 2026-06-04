--~
--modulo1 - creacion de la base de datos
--~

--crear una base de datos llamada HospitalDB.
CREATE DATABASE HospitalDB;

--mostrar todas las bases de datos existentes.
SHOW DATABASES;

--seleccionar HospitalDB para trabajar.
USE HospitalDB;

--crear la tabla Pacientes. (La PK se define en el módulo 2)
CREATE TABLE Pacientes (
    id_paciente INT,
    nombre VARCHAR(50),
    correo VARCHAR(50),
    edad INT,
    fecha_registro DATE
);

--crear la tabla Medicos. (La PK se define en el módulo 2)
CREATE TABLE Medicos (
    id_medico INT,
    nombre VARCHAR(50),
    correo VARCHAR(50),
    salario DECIMAL(10,2),
    id_especialidad INT
);

--crear la tabla Especialidades.
CREATE TABLE Especialidades (
    id_especialidad INT PRIMARY KEY,
    nombre_especialidad VARCHAR(50)
);

--crear la tabla Citas.
CREATE TABLE Citas (
    id_cita INT PRIMARY KEY,
    fecha_cita DATETIME,
    id_paciente INT,
    id_medico INT
);

--crear la tabla Habitaciones.
CREATE TABLE Habitaciones (
    id_habitacion INT PRIMARY KEY,
    numero_habitacion VARCHAR(10),
    id_paciente INT
);

--crear la tabla Tratamientos.
CREATE TABLE Tratamientos (
    id_tratamiento INT PRIMARY KEY,
    descripcion VARCHAR(255),
    estado VARCHAR(50),
    id_paciente INT
);

--crear la tabla Medicamentos.
CREATE TABLE Medicamentos (
    id_medicamento INT PRIMARY KEY,
    nombre_medicamento VARCHAR(100),
    fecha_vencimiento DATE,
    id_tratamiento INT
);

--~
--modulo dos - restricciones
--~

--definir PRIMARY KEY en Pacientes.
ALTER TABLE Pacientes ADD PRIMARY KEY (id_paciente);

--definir PRIMARY KEY en Médicos.
ALTER TABLE Medicos ADD PRIMARY KEY (id_medico);

--agregar NOT NULL al nombre del paciente.
ALTER TABLE Pacientes MODIFY nombre VARCHAR(50) NOT NULL;

--agregar NOT NULL al nombre del médico.
ALTER TABLE Medicos MODIFY nombre VARCHAR(50) NOT NULL;

--crear una restricción UNIQUE para el correo del paciente.
ALTER TABLE Pacientes ADD CONSTRAINT uk_correo_paciente UNIQUE (correo);

--crear una restricción UNIQUE para el correo del médico.
ALTER TABLE Medicos ADD CONSTRAINT uk_correo_medico UNIQUE (correo);

--agregar CHECK para edad mayor o igual a 0.
ALTER TABLE Pacientes ADD CONSTRAINT chk_edad CHECK (edad >= 0);

--agregar CHECK para salario del médico mayor que 0.
ALTER TABLE Medicos ADD CONSTRAINT chk_salario CHECK (salario > 0);

--agregar DEFAULT para fecha de registro.
ALTER TABLE Pacientes ALTER COLUMN fecha_registro SET DEFAULT (CURRENT_DATE);

--crear FOREIGN KEY entre Médicos y Especialidades.
ALTER TABLE Medicos ADD CONSTRAINT fk_med_esp FOREIGN KEY (id_especialidad) REFERENCES Especialidades(id_especialidad);

--crear FOREIGN KEY entre Citas y Pacientes.
ALTER TABLE Citas ADD CONSTRAINT fk_cit_pac FOREIGN KEY (id_paciente) REFERENCES Pacientes(id_paciente);

--crear FOREIGN KEY entre Citas y Médicos.
ALTER TABLE Citas ADD CONSTRAINT fk_cit_med FOREIGN KEY (id_medico) REFERENCES Medicos(id_medico);

--crear FOREIGN KEY entre Tratamientos y Pacientes.
ALTER TABLE Tratamientos ADD CONSTRAINT fk_tra_pac FOREIGN KEY (id_paciente) REFERENCES Pacientes(id_paciente);

--crear FOREIGN KEY entre Medicamentos y Tratamientos.
ALTER TABLE Medicamentos ADD CONSTRAINT fk_med_tra FOREIGN KEY (id_tratamiento) REFERENCES Tratamientos(id_tratamiento);

--crear FOREIGN KEY entre Habitaciones y Pacientes.
ALTER TABLE Habitaciones ADD CONSTRAINT fk_hab_pac FOREIGN KEY (id_paciente) REFERENCES Pacientes(id_paciente);

--~
-- modulo tres - modificacion de estructuras
--~

--agregar columna teléfono a Pacientes.
ALTER TABLE Pacientes ADD telefono VARCHAR(15);

--agregar columna dirección a Pacientes.
ALTER TABLE Pacientes ADD direccion VARCHAR(100);

--agregar columna género (Asumido en Pacientes).
ALTER TABLE Pacientes ADD genero VARCHAR(15);

--agregar columna tipo_sangre (Asumido en Pacientes).
ALTER TABLE Pacientes ADD tipo_sangre VARCHAR(5);

--agregar columna fecha_nacimiento (Asumido en Pacientes).
ALTER TABLE Pacientes ADD fecha_nacimiento DATE;

--modificar tamaño del campo nombre.
ALTER TABLE Pacientes MODIFY nombre VARCHAR(100) NOT NULL;

-- modificar tamaño del campo dirección.
ALTER TABLE Pacientes MODIFY direccion VARCHAR(200);

--agregar columna experiencia a Médicos.
ALTER TABLE Medicos ADD experiencia INT;

--agregar columna turno.
ALTER TABLE Medicos ADD turno VARCHAR(20);

--agregar columna observaciones.
ALTER TABLE Medicos ADD observaciones TEXT;

--eliminar columna observaciones.
ALTER TABLE Medicos DROP COLUMN observaciones;

--agregar columna estado a Citas.
ALTER TABLE Citas ADD estado VARCHAR(20);

--agregar columna costo_consulta.
ALTER TABLE Citas ADD costo_consulta DECIMAL(10,2);

--modificar tipo de dato del costo.
ALTER TABLE Citas MODIFY costo_consulta DECIMAL(12,2);

--agregar columna disponibilidad a Habitaciones.
ALTER TABLE Habitaciones ADD disponibilidad BOOLEAN;

--~
--modulo cuatro - eliminacion de objetos
--~

--pre-requisitos temporales para los ejercicios de DROP:
CREATE TABLE TablaTemporal (id INT);
CREATE TABLE TablaPruebas (id INT);
CREATE TABLE MedicamentosPrueba (id INT);
CREATE DATABASE HospitalPruebasDB;

--eliminar una tabla temporal.
DROP TABLE TablaTemporal;

--eliminar una restricción CHECK.
ALTER TABLE Pacientes DROP CHECK chk_edad;

--eliminar una restricción UNIQUE.
ALTER TABLE Pacientes DROP INDEX uk_correo_paciente;

--eliminar una columna.
ALTER TABLE Pacientes DROP COLUMN genero;

--eliminar una tabla de pruebas.
DROP TABLE TablaPruebas;

-- 46. Crear y eliminar una tabla Auditoria.
CREATE TABLE Auditoria (id_log INT);
DROP TABLE Auditoria;

--crear y eliminar una tabla Logs.
CREATE TABLE Logs (id_log INT);
DROP TABLE Logs;

--eliminar una FOREIGN KEY.
ALTER TABLE Habitaciones DROP FOREIGN KEY fk_hab_pac;

--eliminar una tabla MedicamentosPrueba.
DROP TABLE MedicamentosPrueba;

--eliminar una base de datos de pruebas.
DROP DATABASE HospitalPruebasDB;

--~
--modulo cinco - insert
--~

--insertar 5 especialidades médicas.
INSERT INTO Especialidades (id_especialidad, nombre_especialidad) VALUES 
(1, 'Cardiología'), (2, 'Pediatría'), (3, 'Neurología'), (4, 'Dermatología'), (5, 'Oncología');

--insertar 10 médicos.
INSERT INTO Medicos (id_medico, nombre, correo, salario, id_especialidad, experiencia, turno) VALUES 
(1, 'Dra. Ana López', 'ana@hospital.com', 5000, 1, 10, 'Matutino'),
(2, 'Dr. Luis Pérez', 'luis@hospital.com', 4500, 2, 8, 'Vespertino'),
(3, 'Dra. Carmen Solis', 'carmen@hospital.com', 6000, 3, 15, 'Nocturno'),
(4, 'Dr. Jorge Ruiz', 'jorge@hospital.com', 4800, 4, 5, 'Matutino'),
(5, 'Dra. Marta Gómez', 'marta@hospital.com', 5500, 5, 12, 'Vespertino'),
(6, 'Dr. Pablo Vega', 'pablo@hospital.com', 5200, 1, 9, 'Matutino'),
(7, 'Dra. Lucia Cruz', 'lucia@hospital.com', 4700, 2, 7, 'Nocturno'),
(8, 'Dr. Raúl Ortiz', 'raul@hospital.com', 5900, 3, 14, 'Vespertino'),
(9, 'Dra. Elena Silva', 'elena@hospital.com', 4900, 4, 6, 'Matutino'),
(10, 'Dr. Pedro Blanco', 'pedro@hospital.com', 5800, 5, 11, 'Nocturno');

--insertar 20 pacientes (abreviado por practicidad en el bloque, se insertan los básicos).
INSERT INTO Pacientes (id_paciente, nombre, correo, edad, telefono, tipo_sangre) VALUES 
(1, 'Juan Perez', 'juan@mail.com', 30, '88881111', 'O+'), (2, 'Maria Gomez', 'maria@mail.com', 25, '88882222', 'A+'),
(3, 'Carlos Lopez', 'carlos@mail.com', 40, '88883333', 'B-'), (4, 'Laura Vega', 'laura@mail.com', 35, '88884444', 'O-'),
(5, 'Luis Ruiz', 'luis.r@mail.com', 50, '88885555', 'AB+'), (6, 'Ana Silva', 'ana.s@mail.com', 28, '88886666', 'O+'),
(7, 'Diego Cruz', 'diego@mail.com', 60, '88887777', 'A-'), (8, 'Sofia Ortiz', 'sofia@mail.com', 22, '88888888', 'B+'),
(9, 'Jose Blanco', 'jose@mail.com', 45, '88889999', 'O+'), (10, 'Paula Luna', 'paula@mail.com', 33, '88880000', 'A+'),
(11, 'Mario Paz', 'mario@mail.com', 55, '77771111', 'O-'), (12, 'Rosa Gil', 'rosa@mail.com', 29, '77772222', 'B-'),
(13, 'David Soto', 'david@mail.com', 38, '77773333', 'AB-'), (14, 'Sara Rivas', 'sara@mail.com', 42, '77774444', 'O+'),
(15, 'Hugo Mora', 'hugo@mail.com', 31, '77775555', 'A+'), (16, 'Ines Toro', 'ines@mail.com', 26, '77776666', 'B+'),
(17, 'Alex Pino', 'alex@mail.com', 48, '77777777', 'O+'), (18, 'Eva Muro', 'eva@mail.com', 37, '77778888', 'A-'),
(19, 'Igor Vera', 'igor@mail.com', 52, '77779999', 'O-'), (20, 'Luz Caro', 'luz@mail.com', 41, '77770000', 'AB+');

--insertar 15 citas.
INSERT INTO Citas (id_cita, fecha_cita, id_paciente, id_medico, estado, costo_consulta) VALUES 
(1, '2026-06-10 09:00', 1, 1, 'Programada', 100), (2, '2026-06-10 10:00', 2, 2, 'Programada', 100),
(3, '2026-06-11 08:00', 3, 3, 'Programada', 150), (4, '2026-06-11 09:30', 4, 4, 'Completada', 120),
(5, '2026-06-12 11:00', 5, 5, 'Cancelada', 0), (6, '2026-06-12 14:00', 6, 1, 'Programada', 100),
(7, '2026-06-13 15:00', 7, 2, 'Programada', 100), (8, '2026-06-13 16:30', 8, 3, 'Programada', 150),
(9, '2026-06-14 09:00', 9, 4, 'Programada', 120), (10, '2026-06-14 10:00', 10, 5, 'Completada', 180),
(11, '2026-06-15 08:30', 11, 6, 'Programada', 100), (12, '2026-06-15 11:00', 12, 7, 'Programada', 100),
(13, '2026-06-16 14:00', 13, 8, 'Cancelada', 0), (14, '2026-06-16 15:30', 14, 9, 'Programada', 120),
(15, '2026-06-17 09:00', 15, 10, 'Programada', 180);

--insertar 10 habitaciones.
INSERT INTO Habitaciones (id_habitacion, numero_habitacion, id_paciente, disponibilidad) VALUES 
(1, '101', 1, FALSE), (2, '102', 2, FALSE), (3, '103', NULL, TRUE), (4, '104', NULL, TRUE), (5, '105', 5, FALSE),
(6, '201', NULL, TRUE), (7, '202', 7, FALSE), (8, '203', NULL, TRUE), (9, '204', NULL, TRUE), (10, '205', 10, FALSE);

--insertar 10 tratamientos.
INSERT INTO Tratamientos (id_tratamiento, descripcion, estado, id_paciente) VALUES 
(1, 'Terapia física', 'Activo', 1), (2, 'Rehabilitación cardíaca', 'Activo', 3), 
(3, 'Quimioterapia', 'Activo', 5), (4, 'Control de asma', 'Finalizado', 2), 
(5, 'Tratamiento dermatológico', 'Activo', 4), (6, 'Control diabético', 'Activo', 7), 
(7, 'Terapia ocupacional', 'Finalizado', 8), (8, 'Monitoreo neurológico', 'Activo', 9), 
(9, 'Fisioterapia intensiva', 'Finalizado', 10), (10, 'Tratamiento de prueba', 'Activo', 6);

--insertar 20 medicamentos.
INSERT INTO Medicamentos (id_medicamento, nombre_medicamento, fecha_vencimiento, id_tratamiento) VALUES 
(1, 'Paracetamol 500mg', '2027-01-01', 1), (2, 'Ibuprofeno 400mg', '2027-02-01', 1),
(3, 'Aspirina 100mg', '2028-05-01', 2), (4, 'Loratadina 10mg', '2026-08-01', 4),
(5, 'Amoxicilina 500mg', '2025-12-01', 5), (6, 'Metformina 850mg', '2027-10-01', 6),
(7, 'Insulina Glargina', '2026-11-01', 6), (8, 'Salbutamol Inhalador', '2027-03-01', 4),
(9, 'Omeprazol 20mg', '2028-01-01', 8), (10, 'Losartan 50mg', '2027-07-01', 2),
(11, 'Diclofenaco 50mg', '2025-05-01', 1), (12, 'Clonazepam 2mg', '2027-04-01', 8),
(13, 'Atorvastatina 20mg', '2028-02-01', 2), (14, 'Ciprofloxacino 500mg', '2026-09-01', 5),
(15, 'Azitromicina 500mg', '2025-10-01', 5), (16, 'Tramadol 50mg', '2027-06-01', 3),
(17, 'Ketorolaco 10mg', '2026-12-01', 9), (18, 'Complejo B', '2028-08-01', 7),
(19, 'Vitamina C', '2027-11-01', 7), (20, 'Medicamento Prueba', '2025-01-01', 10);

--insertar pacientes con todos los campos.
INSERT INTO Pacientes (id_paciente, nombre, correo, edad, fecha_registro, telefono, direccion, tipo_sangre, fecha_nacimiento) 
VALUES (21, 'Teresa Silva', 'teresa@mail.com', 27, '2026-06-01', '88885566', 'Calle Central 123', 'A+', '1999-05-15');

--insertar médicos especialistas.
INSERT INTO Medicos (id_medico, nombre, correo, salario, id_especialidad) VALUES 
(11, 'Dr. Tomas Mora', 'tomas@hospital.com', 7000, 1);

--insertar citas con fecha actual.
INSERT INTO Citas (id_cita, fecha_cita, id_paciente, id_medico, estado) 
VALUES (16, CURRENT_TIMESTAMP, 1, 2, 'Programada');

--insertar citas futuras.
INSERT INTO Citas (id_cita, fecha_cita, id_paciente, id_medico, estado) 
VALUES (17, '2026-12-01 10:00:00', 2, 3, 'Programada');

--insertar habitaciones ocupadas.
INSERT INTO Habitaciones (id_habitacion, numero_habitacion, id_paciente, disponibilidad) 
VALUES (11, '301', 3, FALSE);

--insertar habitaciones disponibles.
INSERT INTO Habitaciones (id_habitacion, numero_habitacion, id_paciente, disponibilidad) 
VALUES (12, '302', NULL, TRUE);

--insertar tratamientos activos.
INSERT INTO Tratamientos (id_tratamiento, descripcion, estado, id_paciente) 
VALUES (11, 'Terapia respiratoria', 'Activo', 4);

--insertar tratamientos finalizados.
INSERT INTO Tratamientos (id_tratamiento, descripcion, estado, id_paciente) 
VALUES (12, 'Tratamiento dental', 'Finalizado', 5);

--~
-- modulo seis - update
--~

--actualizar teléfono de un paciente.
UPDATE Pacientes SET telefono = '22223333' WHERE id_paciente = 1;

--actualizar dirección de un paciente.
UPDATE Pacientes SET direccion = 'Residencial Los Robles' WHERE id_paciente = 2;

--actualizar salario de un médico.
UPDATE Medicos SET salario = 5500.00 WHERE id_medico = 1;

--actualizar turno de un médico.
UPDATE Medicos SET turno = 'Nocturno' WHERE id_medico = 2;

--cambiar estado de una cita.
UPDATE Citas SET estado = 'Completada' WHERE id_cita = 1;

--actualizar costo de consulta.
UPDATE Citas SET costo_consulta = 200.00 WHERE id_cita = 2;

--actualizar nombre de especialidad.
UPDATE Especialidades SET nombre_especialidad = 'Cardiología Avanzada' WHERE id_especialidad = 1;

--actualizar disponibilidad de habitación.
UPDATE Habitaciones SET disponibilidad = TRUE, id_paciente = NULL WHERE id_habitacion = 1;

--actualizar tratamiento activo.
UPDATE Tratamientos SET estado = 'En Pausa' WHERE id_tratamiento = 1;

--actualizar medicamento.
UPDATE Medicamentos SET nombre_medicamento = 'Paracetamol 750mg' WHERE id_medicamento = 1;

--actualizar correo de paciente.
UPDATE Pacientes SET correo = 'juan.nuevo@mail.com' WHERE id_paciente = 1;

--actualizar correo de médico.
UPDATE Medicos SET correo = 'ana.nueva@hospital.com' WHERE id_medico = 1;

--actualizar fecha de cita.
UPDATE Citas SET fecha_cita = '2026-07-15 11:00:00' WHERE id_cita = 3;

--actualizar experiencia del médico.
UPDATE Medicos SET experiencia = 12 WHERE id_medico = 1;

--actualizar tipo de sangre.
UPDATE Pacientes SET tipo_sangre = 'O-' WHERE id_paciente = 2;

--~
--modulo siete - delete
--~

--eliminar un paciente específico.
DELETE FROM Pacientes WHERE id_paciente = 20;

--eliminar una cita.
DELETE FROM Citas WHERE id_cita = 15;

--eliminar un medicamento.
DELETE FROM Medicamentos WHERE id_medicamento = 20;

--eliminar una habitación.
DELETE FROM Habitaciones WHERE id_habitacion = 10;

--eliminar un tratamiento.
DELETE FROM Tratamientos WHERE id_tratamiento = 10;

--eliminar citas canceladas.
DELETE FROM Citas WHERE estado = 'Cancelada';

--eliminar pacientes sin citas.
DELETE FROM Pacientes WHERE id_paciente NOT IN (SELECT DISTINCT id_paciente FROM Citas);

--eliminar habitaciones vacías.
DELETE FROM Habitaciones WHERE disponibilidad = TRUE;

--eliminar medicamentos vencidos.
DELETE FROM Medicamentos WHERE fecha_vencimiento < CURRENT_DATE;

--eliminar registros de prueba.
DELETE FROM Pacientes WHERE nombre LIKE '%Prueba%';

--~
-- modulo ocho - consultas select
--~

--mostrar todos los pacientes.
SELECT * FROM Pacientes;

--mostrar todos los médicos.
SELECT * FROM Medicos;

--mostrar todas las especialidades.
SELECT * FROM Especialidades;

--mostrar todas las citas.
SELECT * FROM Citas;

--mostrar pacientes ordenados por apellido (o nombre en este caso).
SELECT * FROM Pacientes ORDER BY nombre ASC;

--mostrar médicos ordenados por salario.
SELECT * FROM Medicos ORDER BY salario DESC;

--mostrar citas del día actual.
SELECT * FROM Citas WHERE DATE(fecha_cita) = CURRENT_DATE;

--mostrar habitaciones disponibles.
SELECT * FROM Habitaciones WHERE disponibilidad = TRUE;

--mostrar cantidad de pacientes registrados.
SELECT COUNT(*) AS cantidad_pacientes FROM Pacientes;

--mostrar cantidad de citas por médico.
SELECT id_medico, COUNT(*) AS cantidad_citas FROM Citas GROUP BY id_medico;
