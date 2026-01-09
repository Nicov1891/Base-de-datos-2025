//1

db.createCollection("ChatsConPacientes");
db.createCollection("MultimediaConsultas");
db.createCollection("EncuestasBienestar");

//2
db.Pacientes.insertMany([
  { id: 1, nombre: "Federico Blanco", obraSocial: "CAMEC" },
  { id: 2, nombre: "Lucía Martínez", obraSocial: "Asociación Española" },
  { id: 3, nombre: "Bruno Castro", obraSocial: "MedicaUruguay" }
]);

db.Profesionales.insertMany([
  { id: 1, nombre: "Dra. Mariana Olivera", especialidad: "Cardiología" },
  { id: 2, nombre: "Dr. Pablo Rodríguez", especialidad: "Dermatología" }
]);

db.Turnos.insertMany([
  { id_turno: 1, fecha: "2025-09-01T09:00:00", paciente_id: 1, profesional_id: 1, estado: "Realizado" },
  { id_turno: 4, fecha: "2025-09-04T15:30:00", paciente_id: 4, profesional_id: 1, estado: "Agendado" },
  { id_turno: 5, fecha: "2025-09-05T10:15:00", paciente_id: 1, profesional_id: 2, estado: "Realizado" }
]);

db.Consultas.insertMany([
  {
    id_consulta: 500,
    turno_id: 1,
    diagnostico: "Dolor de pecho leve",
    fecha: "2025-09-01"
  },
  {
    id_consulta: 501,
    turno_id: 5,
    diagnostico: "Reacción alérgica",
    fecha: "2025-09-05"
  }
]);

db.ChatsConPacientes.insertMany([
  {
    id_chat: 1,
    paciente_id: 1,
    profesional_id: 1,
    fecha: "2025-09-01T23:45:00",
    mensajes: [
      { fecha: "2025-09-01T23:45:00", texto: "Doctora me siento mal" },
      { fecha: "2025-09-01T23:46:00", texto: "¿Qué síntomas tenés?" }
    ]
  },
  {
    id_chat: 2,
    paciente_id: 3,
    profesional_id: 2,
    fecha: "2025-09-02T02:10:00",
    mensajes: [
      { fecha: "2025-09-02T02:10:00", texto: "No puedo dormir" }
    ]
  }
]);


db.MultimediaConsultas.insertMany([
  {
    id_consulta: 500,
    tipo: "imagen",
    archivo_base64: "IMG001",
    descripcion: "ECG paciente"
  },
  {
    id_consulta: 500,
    tipo: "audio",
    archivo_base64: "AUD001",
    descripcion: "Audio del paciente describiendo dolor"
  },
  {
    id_consulta: 501,
    tipo: "video",
    archivo_base64: "VID001",
    descripcion: "Video skin rash"
  }
]);



db.EncuestasBienestar.insertMany([
  {
    paciente_id: 1,
    fecha: new Date("2025-09-10"),
    respuestas: [
      { pregunta: "Satisfacción general", valor: 8 },
      { pregunta: "Estado emocional", valor: 7 }
    ],
    observaciones: "Paciente estable"
  },
  {
    paciente_id: 3,
    fecha: new Date("2025-09-11"),
    respuestas: [
      { pregunta: "Satisfacción general", valor: 6 },
      { pregunta: "Estado emocional", valor: 5 }
    ]
  }
]);


// 3-I


db.MultimediaConsultas.find({
  id_consulta: 500,
  $or: [
    { tipo: "audio" },
    { tipo: "video" }
  ]
});


//3-II


db.ChatsConPacientes.find({
  $or: [
    { fecha: /T23:/ },
    { fecha: /T00:/ },
    { fecha: /T01:/ },
    { fecha: /T02:/ },
    { fecha: /T03:/ },
    { fecha: /T04:/ },
    { fecha: /T05:/ }
  ]
});


//3-III


db.EncuestasBienestar.aggregate([
  { $unwind: "$respuestas" },
  {
    $group: {
      _id: {
        mes: { $month: "$fecha" },
        año: { $year: "$fecha" }
      },
      promedioSatisfaccion: { $avg: "$respuestas.valor" }
    }
  }
]);


//3-IV


db.MultimediaConsultas.find(
  { id_consulta: 500 }
).sort({ tipo: 1, fecha: 1 });

