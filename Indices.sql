--Parte 1-A


--Consulta

CREATE INDEX IDX_TurnoConsulta ON Consulta(TurnoID);

-- DetalleVenta

CREATE INDEX IDX_VentaDetalleVenta ON DetalleVenta(VentaID);
CREATE INDEX IDX_ProductoDetalleVenta ON DetalleVenta(ProductoID);

--TerapiasAlternasAplicadas

CREATE INDEX IDX_TerapiaTerapiasAlternasAplicadas ON TerapiasAlternasAplicadas(TerapiaID);
CREATE INDEX IDX_PacienteTerapiasAlternasAplicadas ON TerapiasAlternasAplicadas(PacienteID);
CREATE INDEX IDX_ProfesionalTerapiasAlternasAplicadas ON TerapiasAlternasAplicadas(ProfesionalID);

--Turno

CREATE INDEX IDX_PacienteTurno ON Turno(PacienteID);
CREATE INDEX IDX_ProfesionalTurno ON Turno(ProfesionalID);

--Venta

CREATE INDEX IDX_PacienteVenta ON Venta(PacienteID);