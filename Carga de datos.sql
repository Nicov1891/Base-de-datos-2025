-- PACIENTES
INSERT INTO Paciente (Nombre, FechaNacimiento, Genero, ObraSocial, Email, Telefono) VALUES
('Federico Blanco', '11/02/1991', 'M', 'CAMEC', 'fede.blanco@gmail.com', '099555111'),
('Lucía Martínez', '24/09/1988', 'F', 'Asociación Española', 'lucia.martinez@gmail.com', '092888777'),
('Bruno Castro', '06/12/1995', 'M', 'MedicaUruguay', 'bruno.castro@gmail.com', '093123987'),
('Sofía Cabrera', '17/03/1980', 'F', 'HospitalEvangelico', 'sofia.cabrera@gmail.com', '091741258'),
('Agustina Rivas', '05/10/1999', 'F', 'BlueCross', 'agus.rivas@gmail.com', '097663321'),
('Tomás Silva', '19/01/1986', 'M', 'CAMEC', 'tomas.silva@gmail.com', '094789456'),
('Camila López', '21/04/1993', 'F', 'MedicaUruguay', 'camila.lopez@gmail.com', '098456321'),
('Rodrigo Méndez', '30/11/1979', 'M', 'HospitalBritánico', 'rodrigo.mendez@gmail.com', '097888444');
GO

-- PROFESIONALES
INSERT INTO Profesional (Nombre, Especialidad, Matricula, Honorarios, Activo) VALUES
('Dra. Mariana Olivera', 'Cardiología', 'CAR4455', 2600.00, 1),
('Dr. Pablo Rodríguez', 'Dermatología', 'DER1280', 2300.00, 1),
('Dra. Jimena Figueroa', 'Psicología', 'PSI7788', 2100.00, 1),
('Dr. Enzo Pereira', 'Medicina General', 'MED9981', 1800.00, 1),
('Lic. Valeria Torres', 'Reiki', 'REI5677', 1200.00, 1),
('Dra. Ana Fernández', 'Nutrición', 'NUT4433', 1900.00, 1);
GO

-- TURNOS (DD/MM/YYYY HH:MM)
INSERT INTO Turno (FechaHora, PacienteID, ProfesionalID, Estado) VALUES
('01/09/2025 09:00', 1, 1, 'Realizado'),
('03/09/2025 11:00', 2, 1, 'Realizado'),
('04/09/2025 15:30', 4, 1, 'Agendado'),
('05/09/2025 10:15', 1, 2, 'Realizado'),
('06/09/2025 13:00', 3, 2, 'Realizado'),
('07/09/2025 14:00', 5, 2, 'Realizado'),
('08/09/2025 16:30', 6, 2, 'Realizado'),
('09/09/2025 09:00', 3, 3, 'Realizado'),
('10/09/2025 11:30', 5, 3, 'Realizado'),
('11/09/2025 10:00', 7, 3, 'Realizado'),
('12/09/2025 08:45', 1, 4, 'Realizado'),
('13/09/2025 10:00', 4, 4, 'Realizado'),
('14/09/2025 11:15', 6, 4, 'Realizado'),
('15/09/2025 09:00', 8, 6, 'Realizado'),
('16/09/2025 11:00', 3, 6, 'Agendado'),
('17/09/2025 14:00', 5, 5, 'Agendado');
GO

-- CONSULTAS (DMY)
INSERT INTO Consulta (TurnoID, Diagnostico, Recomendaciones, Receta, Fecha) VALUES
(1,  'Dolor de pecho leve', 'Control periódico y dieta saludable', 'Aspirina 100mg',       '01/09/2025'),
(2,  'Presión alta',        'Ejercicio y menos sal',               'Losartán 50mg',         '03/09/2025'),
(4,  'Reacción alérgica',   'Evitar perfumes y cremas fuertes',    'Crema antihistamínica', '05/09/2025'),
(6,  'Estrés y ansiedad',   'Terapias de relajación y respiración','Té relajante',          '07/09/2025'),
(8,  'Ansiedad leve',       'Ejercicios de respiración y yoga',    'Té relajante natural',  '09/09/2025'),
(9,  'Angustia emocional',  'Sesiones semanales de terapia',       'Ninguna',               '10/09/2025'),
(11, 'Fiebre y tos',        'Hidratación y reposo',                'Paracetamol 500mg',     '12/09/2025'),
(14, 'Dieta alta en azúcares','Reducir dulces y harinas',          'Suplemento de fibra',   '15/09/2025');
GO

-- PRODUCTOS
INSERT INTO Producto (Nombre, Tipo, Stock, Precio, Activo) VALUES
('Té Relajante Natural', 'Natural',       50, 400.00, 1),
('Aceite de Lavanda',    'Natural',       30, 1200.00, 1),
('Multivitamínico VitalPlus','Suplemento',40, 650.00, 1),
('Crema Antialérgica',   'Farmacéutico',  25, 550.00, 1),
('Jarabe Calmante',      'Farmacéutico',  60, 450.00, 1),
('Suplemento de Fibra',  'Suplemento',    20, 900.00, 1),
('Té Verde Detox',       'Natural',       40, 600.00, 1);
GO

-- VENTAS (DMY)
INSERT INTO Venta (FechaVenta, PacienteID, Total) VALUES
('08/09/2025', 3, 7200.00),
('09/09/2025', 5, 5400.00),
('10/09/2025', 1, 4200.00),
('12/09/2025', 4, 3100.00),
('13/09/2025', 2, 5800.00),
('14/09/2025', 6, 2400.00),
('16/09/2025', 7, 9600.00),
('08/01/2024', 5, 4100.00),
('09/05/2024', 3, 3500.00),
('10/02/2024', 1, 1300.00),
('12/09/2024', 4, 3100.00),
('13/02/2024', 2, 5200.00),
('14/05/2024', 6, 4300.00),
('16/06/2024', 7, 1200.00),
('18/04/2024', 7, 4100.00),
('29/02/2024', 7, 3500.00),
('16/04/2024', 7, 1300.00),
('22/05/2024', 6, 3100.00),
('13/02/2024', 6, 5200.00),
('04/06/2024', 6, 4300.00);
GO

SELECT *
FROM Venta

-- DETALLE VENTA
INSERT INTO DetalleVenta (VentaID, ProductoID, Cantidad, PrecioUnitario) VALUES
(1, 2, 6, 1200.00),
(2, 1, 5,  400.00),
(2, 7, 3,  600.00),
(3, 3, 4,  650.00),
(4, 4, 5,  550.00),
(5, 6, 3,  900.00),
(6, 5, 4,  450.00),
(7, 2, 8, 1200.00),
(8, 2, 6, 1200.00),
(9, 1, 5,  400.00),
(10, 7, 3,  600.00),
(11, 3, 4,  650.00),
(12, 4, 5,  550.00),
(13, 6, 3,  900.00),
(14, 5, 4,  450.00),
(17, 5, 5,  1400.00),
(18, 4, 3,  540.00),
(19, 1, 4,  850.00),
(20, 6, 5,  200.00),
(21, 3, 3,  450.00),
(22, 2, 4,  120.00);
GO

-- TERAPIAS
INSERT INTO TerapiasAlternativas (TipoTerapia, Nombre, Descripcion, Costo) VALUES
('Reiki',       'Reiki Energético',      'Canalización de energía para aliviar estrés', 1500.00),
('Acupuntura',  'Acupuntura Tradicional','Agujas en puntos energéticos',                2000.00),
('Fitoterapia', 'Hierbas Curativas',     'Uso de plantas medicinales',                  1000.00),
('Mindfulness', 'Meditación Guiada',     'Ejercicios de respiración consciente',         800.00);
GO

-- TERAPIAS APLICADAS (DMY)
INSERT INTO TerapiasAlternasAplicadas (TerapiaID, PacienteID, ProfesionalID, FechaInicio, Frecuencia, DescripcionTratamientoEspecifico, Costo) VALUES
(1, 3, 5, '08/09/2025', 'Semanal',  'Sesiones de reiki para ansiedad',         1500.00),
(2, 5, 4, '09/09/2025', 'Quincenal','Tratamiento acupuntura para estrés',      2000.00),
(3, 8, 6, '15/09/2025', 'Mensual',  'Infusiones digestivas naturales',         1000.00),
(4, 1, 3, '16/09/2025', 'Semanal',  'Mindfulness para relajación',               800.00);
GO

-- AUDITORÍA (fechas automáticas por DEFAULT)
INSERT INTO AuditoriaTurnosCancelados (TurnoID, PacienteID, ProfesionalID, Motivo) VALUES
(4,  1, 2, 'Intento de eliminación de turno con consulta registrada'),
(7,  5, 2, 'Cancelación fuera de plazo'),
(11, 4, 4, 'Intento de eliminación de turno atendido'),
(14, 8, 6, 'Intento de eliminación errónea por sistema');
GO

