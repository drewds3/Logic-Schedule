% -----------------------------------------------------------------------------
% Dominio de estrés: 12 asignaturas, cada una con su profesor y disponibilidad
% variada. Demuestra que el motor puede manejar una carga significativa, solo
% con backtracking nativo.
% -----------------------------------------------------------------------------

% Días lectivos
dia(lunes). dia(martes). dia(miércoles). dia(jueves). dia(viernes).

% Bloques horarios (80 min + 5 min descanso, 09:15 - 17:40)
bloque(1, "09:15", "10:35").
bloque(2, "10:40", "12:00").
bloque(3, "12:05", "13:25").
bloque(4, "13:30", "14:50").
bloque(5, "14:55", "16:15").
bloque(6, "16:20", "17:40").

% 12 asignaturas con frecuencias 1, 2 y 3
asignatura(asig1, "Asignatura 1", 3).
asignatura(asig2, "Asignatura 2", 3).
asignatura(asig3, "Asignatura 3", 2).
asignatura(asig4, "Asignatura 4", 2).
asignatura(asig5, "Asignatura 5", 1).
asignatura(asig6, "Asignatura 6", 3).
asignatura(asig7, "Asignatura 7", 2).
asignatura(asig8, "Asignatura 8", 1).
asignatura(asig9, "Asignatura 9", 2).
asignatura(asig10, "Asignatura 10", 3).
asignatura(asig11, "Asignatura 11", 1).
asignatura(asig12, "Asignatura 12", 2).

% Año escolar por asignatura (distribuidas entre primero y segundo)
anio_escolar(asig1, primero).
anio_escolar(asig2, primero).
anio_escolar(asig3, primero).
anio_escolar(asig4, primero).
anio_escolar(asig5, primero).
anio_escolar(asig6, primero).
anio_escolar(asig7, segundo).
anio_escolar(asig8, segundo).
anio_escolar(asig9, segundo).
anio_escolar(asig10, segundo).
anio_escolar(asig11, segundo).
anio_escolar(asig12, segundo).

% Un profesor por asignatura
profesor(p1, asig1). profesor(p2, asig2). profesor(p3, asig3).
profesor(p4, asig4). profesor(p5, asig5). profesor(p6, asig6).
profesor(p7, asig7). profesor(p8, asig8). profesor(p9, asig9).
profesor(p10, asig10). profesor(p11, asig11). profesor(p12, asig12).

% Disponibilidad variada por profesor (cada uno disponible en 3-4 bloques)
disponibilidad(p1, lunes, 1). disponibilidad(p1, lunes, 2).
disponibilidad(p1, martes, 3). disponibilidad(p1, jueves, 1).

disponibilidad(p2, lunes, 3). disponibilidad(p2, martes, 1).
disponibilidad(p2, martes, 2). disponibilidad(p2, miércoles, 4).

disponibilidad(p3, martes, 3). disponibilidad(p3, miércoles, 2).
disponibilidad(p3, jueves, 5). disponibilidad(p3, viernes, 1).

disponibilidad(p4, lunes, 4). disponibilidad(p4, martes, 4).
disponibilidad(p4, miércoles, 1). disponibilidad(p4, jueves, 2).

disponibilidad(p5, lunes, 5). disponibilidad(p5, miércoles, 3).
disponibilidad(p5, viernes, 2).

disponibilidad(p6, lunes, 6). disponibilidad(p6, martes, 5).
disponibilidad(p6, miércoles, 6). disponibilidad(p6, jueves, 3).

disponibilidad(p7, lunes, 2). disponibilidad(p7, martes, 5).
disponibilidad(p7, jueves, 4). disponibilidad(p7, viernes, 3).

disponibilidad(p8, lunes, 3). disponibilidad(p8, miércoles, 5).
disponibilidad(p8, viernes, 4).

disponibilidad(p9, lunes, 4). disponibilidad(p9, martes, 6).
disponibilidad(p9, miércoles, 2). disponibilidad(p9, jueves, 6).

disponibilidad(p10, lunes, 5). disponibilidad(p10, martes, 3).
disponibilidad(p10, miércoles, 4). disponibilidad(p10, jueves, 5).

disponibilidad(p11, lunes, 1). disponibilidad(p11, martes, 4).
disponibilidad(p11, viernes, 6).

disponibilidad(p12, lunes, 6). disponibilidad(p12, martes, 2).
disponibilidad(p12, miércoles, 5). disponibilidad(p12, jueves, 4).

% 9 aulas (máximo permitido en esta versión)
aula(a1). aula(a2). aula(a3). aula(a4). aula(a5).
aula(a6). aula(a7). aula(a8). aula(a9).
