
CREATE VIEW vw_DisponibilidadProfesionales
AS
SELECT p.ProfesionalID, p.Nombre, p.Especialidad,COUNT(CASE WHEN t.Estado IN ('Agendado', 'Realizado') THEN 1 
                                                       END) AS TurnosActivos,
                                                 COUNT(CASE  WHEN t.Estado = 'Agendado' AND YEAR(t.FechaHora) = YEAR(GETDATE())
                                                             THEN 1 
                                                       END) AS TurnosDisponibles,
                                                 COUNT(CASE WHEN t.Estado = 'Realizado' AND YEAR(t.FechaHora) = YEAR(GETDATE()) - 1
                                                            THEN 1
                                                       END) AS TurnosOcupados_AnioAnterior
FROM Profesional p
INNER JOIN Turno t ON t.ProfesionalID = p.ProfesionalID
GROUP BY p.ProfesionalID, p.Nombre, p.Especialidad;
