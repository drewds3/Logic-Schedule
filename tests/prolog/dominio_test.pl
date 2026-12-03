% -----------------------------------------------------------------------------
% Hechos de dominio para los tests del generador (caso válido).
% Equivalente a los datos de ejemplo de prolog/dominio/.
% -----------------------------------------------------------------------------

% Días lectivos
dia(lunes).
dia(martes).
dia(miércoles).
dia(jueves).
dia(viernes).

% Bloques horarios (80 min + 5 min descanso, 09:15 - 17:40)
bloque(1, "09:15", "10:35").
bloque(2, "10:40", "12:00").
bloque(3, "12:05", "13:25").
bloque(4, "13:30", "14:50").
bloque(5, "14:55", "16:15").
bloque(6, "16:20", "17:40").

% Asignaturas (id, nombre, frecuencia semanal 1..3)
asignatura(matematicas, "Matemáticas", 3).
asignatura(historia, "Historia", 2).
asignatura(fisica, "Física", 2).
asignatura(programacion, "Programación", 3).

% Año escolar por asignatura
anio_escolar(matematicas, primero).
anio_escolar(historia, primero).
anio_escolar(fisica, segundo).
anio_escolar(programacion, segundo).

% Profesores (id, asignatura que imparte) — relación 1:1
profesor(prof1, matematicas).
profesor(prof2, historia).
profesor(prof3, fisica).
profesor(prof4, programacion).

% Disponibilidad (suficiente para cubrir todas las frecuencias)
disponibilidad(prof1, lunes, 1).
disponibilidad(prof1, lunes, 2).
disponibilidad(prof1, martes, 3).
disponibilidad(prof1, miércoles, 4).
disponibilidad(prof1, jueves, 5).
disponibilidad(prof1, viernes, 6).

disponibilidad(prof2, lunes, 1).
disponibilidad(prof2, martes, 2).
disponibilidad(prof2, miércoles, 3).
disponibilidad(prof2, jueves, 4).
disponibilidad(prof2, viernes, 5).

disponibilidad(prof3, lunes, 2).
disponibilidad(prof3, martes, 3).
disponibilidad(prof3, miércoles, 4).
disponibilidad(prof3, jueves, 5).
disponibilidad(prof3, viernes, 6).

disponibilidad(prof4, lunes, 1).
disponibilidad(prof4, martes, 2).
disponibilidad(prof4, miércoles, 3).
disponibilidad(prof4, jueves, 4).
disponibilidad(prof4, viernes, 5).

% Aulas (1..9)
aula(a1). aula(a2). aula(a3). aula(a4). aula(a5).
aula(a6). aula(a7). aula(a8). aula(a9).
