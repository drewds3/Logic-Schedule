% -----------------------------------------------------------------------------
% Dominio de estrés: 12 asignaturas con disponibilidad variada. Los profesores
% tienen disponibilidad tanto en mañana (bloques 1-3) como en tarde (bloques
% 4-6) para que el motor decida dónde colocar cada asignatura según la
% prioridad de su año escolar.
% -----------------------------------------------------------------------------

dia(lunes). dia(martes). dia(miércoles). dia(jueves). dia(viernes).

bloque(1, "09:15", "10:35").
bloque(2, "10:40", "12:00").
bloque(3, "12:05", "13:25").
bloque(4, "13:30", "14:50").
bloque(5, "14:55", "16:15").
bloque(6, "16:20", "17:40").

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

anio_escolar(asig1, primero).
anio_escolar(asig2, primero).
anio_escolar(asig3, primero).
anio_escolar(asig4, segundo).
anio_escolar(asig5, segundo).
anio_escolar(asig6, segundo).
anio_escolar(asig7, tercero).
anio_escolar(asig8, tercero).
anio_escolar(asig9, tercero).
anio_escolar(asig10, cuarto).
anio_escolar(asig11, cuarto).
anio_escolar(asig12, cuarto).

prioridad_anio(primero, manana).
prioridad_anio(tercero, manana).
prioridad_anio(segundo, tarde).
prioridad_anio(cuarto, tarde).

profesor(p1, asig1). profesor(p2, asig2). profesor(p3, asig3).
profesor(p4, asig4). profesor(p5, asig5). profesor(p6, asig6).
profesor(p7, asig7). profesor(p8, asig8). profesor(p9, asig9).
profesor(p10, asig10). profesor(p11, asig11). profesor(p12, asig12).

% Disponibilidad en mañana y tarde para todos los profesores
disponibilidad(p1, lunes, 1). disponibilidad(p1, lunes, 2). disponibilidad(p1, lunes, 3).
disponibilidad(p1, lunes, 4). disponibilidad(p1, lunes, 5). disponibilidad(p1, lunes, 6).
disponibilidad(p1, martes, 1). disponibilidad(p1, martes, 2). disponibilidad(p1, martes, 3).
disponibilidad(p1, miércoles, 1). disponibilidad(p1, miércoles, 2). disponibilidad(p1, miércoles, 3).
disponibilidad(p1, jueves, 4). disponibilidad(p1, jueves, 5). disponibilidad(p1, jueves, 6).

disponibilidad(p2, lunes, 1). disponibilidad(p2, lunes, 2). disponibilidad(p2, lunes, 3).
disponibilidad(p2, martes, 4). disponibilidad(p2, martes, 5). disponibilidad(p2, martes, 6).
disponibilidad(p2, miércoles, 1). disponibilidad(p2, miércoles, 2). disponibilidad(p2, miércoles, 3).
disponibilidad(p2, jueves, 1). disponibilidad(p2, jueves, 2). disponibilidad(p2, jueves, 3).
disponibilidad(p2, viernes, 4). disponibilidad(p2, viernes, 5). disponibilidad(p2, viernes, 6).

disponibilidad(p3, lunes, 1). disponibilidad(p3, lunes, 3). disponibilidad(p3, lunes, 4).
disponibilidad(p3, martes, 2). disponibilidad(p3, martes, 3). disponibilidad(p3, martes, 5).
disponibilidad(p3, miércoles, 1). disponibilidad(p3, miércoles, 4). disponibilidad(p3, miércoles, 6).
disponibilidad(p3, jueves, 2). disponibilidad(p3, jueves, 3). disponibilidad(p3, jueves, 5).

disponibilidad(p4, lunes, 4). disponibilidad(p4, lunes, 5). disponibilidad(p4, lunes, 6).
disponibilidad(p4, martes, 1). disponibilidad(p4, martes, 2). disponibilidad(p4, martes, 3).
disponibilidad(p4, miércoles, 4). disponibilidad(p4, miércoles, 5). disponibilidad(p4, miércoles, 6).
disponibilidad(p4, jueves, 1). disponibilidad(p4, jueves, 2). disponibilidad(p4, jueves, 3).

disponibilidad(p5, lunes, 4). disponibilidad(p5, lunes, 5). disponibilidad(p5, lunes, 6).
disponibilidad(p5, martes, 1). disponibilidad(p5, martes, 2). disponibilidad(p5, martes, 3).
disponibilidad(p5, miércoles, 4). disponibilidad(p5, miércoles, 5). disponibilidad(p5, miércoles, 6).
disponibilidad(p5, jueves, 1). disponibilidad(p5, jueves, 2). disponibilidad(p5, jueves, 3).

disponibilidad(p6, lunes, 4). disponibilidad(p6, lunes, 5). disponibilidad(p6, lunes, 6).
disponibilidad(p6, martes, 4). disponibilidad(p6, martes, 5). disponibilidad(p6, martes, 6).
disponibilidad(p6, miércoles, 1). disponibilidad(p6, miércoles, 2). disponibilidad(p6, miércoles, 3).
disponibilidad(p6, jueves, 1). disponibilidad(p6, jueves, 2). disponibilidad(p6, jueves, 3).
disponibilidad(p6, viernes, 4). disponibilidad(p6, viernes, 5). disponibilidad(p6, viernes, 6).

disponibilidad(p7, lunes, 1). disponibilidad(p7, lunes, 2). disponibilidad(p7, lunes, 3).
disponibilidad(p7, lunes, 4). disponibilidad(p7, lunes, 5). disponibilidad(p7, lunes, 6).
disponibilidad(p7, martes, 1). disponibilidad(p7, martes, 2). disponibilidad(p7, martes, 3).
disponibilidad(p7, miércoles, 4). disponibilidad(p7, miércoles, 5). disponibilidad(p7, miércoles, 6).
disponibilidad(p7, jueves, 1). disponibilidad(p7, jueves, 2). disponibilidad(p7, jueves, 3).

disponibilidad(p8, lunes, 1). disponibilidad(p8, lunes, 3). disponibilidad(p8, lunes, 4).
disponibilidad(p8, martes, 2). disponibilidad(p8, martes, 5). disponibilidad(p8, martes, 6).
disponibilidad(p8, miércoles, 1). disponibilidad(p8, miércoles, 3). disponibilidad(p8, miércoles, 4).
disponibilidad(p8, jueves, 2). disponibilidad(p8, jueves, 5). disponibilidad(p8, jueves, 6).

disponibilidad(p9, lunes, 2). disponibilidad(p9, lunes, 3). disponibilidad(p9, lunes, 4).
disponibilidad(p9, martes, 1). disponibilidad(p9, martes, 2). disponibilidad(p9, martes, 3).
disponibilidad(p9, miércoles, 4). disponibilidad(p9, miércoles, 5). disponibilidad(p9, miércoles, 6).
disponibilidad(p9, jueves, 1). disponibilidad(p9, jueves, 2). disponibilidad(p9, jueves, 3).

disponibilidad(p10, lunes, 4). disponibilidad(p10, lunes, 5). disponibilidad(p10, lunes, 6).
disponibilidad(p10, martes, 1). disponibilidad(p10, martes, 2). disponibilidad(p10, martes, 3).
disponibilidad(p10, miércoles, 4). disponibilidad(p10, miércoles, 5). disponibilidad(p10, miércoles, 6).
disponibilidad(p10, jueves, 1). disponibilidad(p10, jueves, 2). disponibilidad(p10, jueves, 3).
disponibilidad(p10, viernes, 4). disponibilidad(p10, viernes, 5). disponibilidad(p10, viernes, 6).

disponibilidad(p11, lunes, 4). disponibilidad(p11, lunes, 5). disponibilidad(p11, lunes, 6).
disponibilidad(p11, martes, 4). disponibilidad(p11, martes, 5). disponibilidad(p11, martes, 6).
disponibilidad(p11, miércoles, 1). disponibilidad(p11, miércoles, 2). disponibilidad(p11, miércoles, 3).
disponibilidad(p11, jueves, 1). disponibilidad(p11, jueves, 2). disponibilidad(p11, jueves, 3).

disponibilidad(p12, lunes, 4). disponibilidad(p12, lunes, 5). disponibilidad(p12, lunes, 6).
disponibilidad(p12, martes, 1). disponibilidad(p12, martes, 2). disponibilidad(p12, martes, 3).
disponibilidad(p12, miércoles, 4). disponibilidad(p12, miércoles, 5). disponibilidad(p12, miércoles, 6).
disponibilidad(p12, jueves, 1). disponibilidad(p12, jueves, 2). disponibilidad(p12, jueves, 3).

aula(a1). aula(a2). aula(a3). aula(a4). aula(a5).
aula(a6). aula(a7). aula(a8). aula(a9).
