CREATE FUNCTION FN_ProximosTurnos (@PacienteID int)
RETURNS TABLE
AS
RETURN (
    SELECT t.*
    FROM Turno t
    WHERE t.PacienteID = @PacienteID and
	      t.Estado = 'Agendado'
);