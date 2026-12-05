% -----------------------------------------------------------------------------
% Dominio imposible para probar poda por disponibilidad por año.
%
% 12 asignaturas, TODAS del mismo ano escolar (primero), frecuencia 2 cada una
% = 24 slots totales.
%
% La imposibilidad surge del encaje combinatorio:
%   - Todas las asignaturas son del mismo ano, por lo que dos de ellas no pueden
%     coincidir en el mismo dia y bloque (aunque sea en aulas distintas).
%   - Con 2 aulas, esto colapsa a 1 clase efectiva por dia y bloque.
%   - Lunes y martes: 2 dias x 6 bloques x 1 clase efectiva = 12 celdas.
%   - 24 clases no caben en 12 celdas.
%
% Cada profesor tiene 12 bloques disponibles (>= frecuencia 2), así que
% poda_disponibilidad_profesores/0 pasa pero poda_capacidad_anio/0 detecta imposibilidad.
% -----------------------------------------------------------------------------

dia(lunes). dia(martes). dia(miércoles). dia(jueves). dia(viernes).

bloque(1, "09:15", "10:35").
bloque(2, "10:40", "12:00").
bloque(3, "12:05", "13:25").
bloque(4, "13:30", "14:50").
bloque(5, "14:55", "16:15").
bloque(6, "16:20", "17:40").

asignatura(asig1, "Asignatura 1", 2).
asignatura(asig2, "Asignatura 2", 2).
asignatura(asig3, "Asignatura 3", 2).
asignatura(asig4, "Asignatura 4", 2).
asignatura(asig5, "Asignatura 5", 2).
asignatura(asig6, "Asignatura 6", 2).
asignatura(asig7, "Asignatura 7", 2).
asignatura(asig8, "Asignatura 8", 2).
asignatura(asig9, "Asignatura 9", 2).
asignatura(asig10, "Asignatura 10", 2).
asignatura(asig11, "Asignatura 11", 2).
asignatura(asig12, "Asignatura 12", 2).

anio_escolar(asig1, primero). anio_escolar(asig2, primero). anio_escolar(asig3, primero).
anio_escolar(asig4, primero). anio_escolar(asig5, primero). anio_escolar(asig6, primero).
anio_escolar(asig7, primero). anio_escolar(asig8, primero). anio_escolar(asig9, primero).
anio_escolar(asig10, primero). anio_escolar(asig11, primero). anio_escolar(asig12, primero).

prioridad_anio(primero, manana).

profesor(p1, asig1). profesor(p2, asig2). profesor(p3, asig3).
profesor(p4, asig4). profesor(p5, asig5). profesor(p6, asig6).
profesor(p7, asig7). profesor(p8, asig8). profesor(p9, asig9).
profesor(p10, asig10). profesor(p11, asig11). profesor(p12, asig12).

% Cada profesor disponible en lunes y martes, todos los bloques (12 bloques >= frecuencia 2)
disponibilidad(p1, lunes, 1). disponibilidad(p1, lunes, 2). disponibilidad(p1, lunes, 3).
disponibilidad(p1, lunes, 4). disponibilidad(p1, lunes, 5). disponibilidad(p1, lunes, 6).
disponibilidad(p1, martes, 1). disponibilidad(p1, martes, 2). disponibilidad(p1, martes, 3).
disponibilidad(p1, martes, 4). disponibilidad(p1, martes, 5). disponibilidad(p1, martes, 6).

disponibilidad(p2, lunes, 1). disponibilidad(p2, lunes, 2). disponibilidad(p2, lunes, 3).
disponibilidad(p2, lunes, 4). disponibilidad(p2, lunes, 5). disponibilidad(p2, lunes, 6).
disponibilidad(p2, martes, 1). disponibilidad(p2, martes, 2). disponibilidad(p2, martes, 3).
disponibilidad(p2, martes, 4). disponibilidad(p2, martes, 5). disponibilidad(p2, martes, 6).

disponibilidad(p3, lunes, 1). disponibilidad(p3, lunes, 2). disponibilidad(p3, lunes, 3).
disponibilidad(p3, lunes, 4). disponibilidad(p3, lunes, 5). disponibilidad(p3, lunes, 6).
disponibilidad(p3, martes, 1). disponibilidad(p3, martes, 2). disponibilidad(p3, martes, 3).
disponibilidad(p3, martes, 4). disponibilidad(p3, martes, 5). disponibilidad(p3, martes, 6).

disponibilidad(p4, lunes, 1). disponibilidad(p4, lunes, 2). disponibilidad(p4, lunes, 3).
disponibilidad(p4, lunes, 4). disponibilidad(p4, lunes, 5). disponibilidad(p4, lunes, 6).
disponibilidad(p4, martes, 1). disponibilidad(p4, martes, 2). disponibilidad(p4, martes, 3).
disponibilidad(p4, martes, 4). disponibilidad(p4, martes, 5). disponibilidad(p4, martes, 6).

disponibilidad(p5, lunes, 1). disponibilidad(p5, lunes, 2). disponibilidad(p5, lunes, 3).
disponibilidad(p5, lunes, 4). disponibilidad(p5, lunes, 5). disponibilidad(p5, lunes, 6).
disponibilidad(p5, martes, 1). disponibilidad(p5, martes, 2). disponibilidad(p5, martes, 3).
disponibilidad(p5, martes, 4). disponibilidad(p5, martes, 5). disponibilidad(p5, martes, 6).

disponibilidad(p6, lunes, 1). disponibilidad(p6, lunes, 2). disponibilidad(p6, lunes, 3).
disponibilidad(p6, lunes, 4). disponibilidad(p6, lunes, 5). disponibilidad(p6, lunes, 6).
disponibilidad(p6, martes, 1). disponibilidad(p6, martes, 2). disponibilidad(p6, martes, 3).
disponibilidad(p6, martes, 4). disponibilidad(p6, martes, 5). disponibilidad(p6, martes, 6).

disponibilidad(p7, lunes, 1). disponibilidad(p7, lunes, 2). disponibilidad(p7, lunes, 3).
disponibilidad(p7, lunes, 4). disponibilidad(p7, lunes, 5). disponibilidad(p7, lunes, 6).
disponibilidad(p7, martes, 1). disponibilidad(p7, martes, 2). disponibilidad(p7, martes, 3).
disponibilidad(p7, martes, 4). disponibilidad(p7, martes, 5). disponibilidad(p7, martes, 6).

disponibilidad(p8, lunes, 1). disponibilidad(p8, lunes, 2). disponibilidad(p8, lunes, 3).
disponibilidad(p8, lunes, 4). disponibilidad(p8, lunes, 5). disponibilidad(p8, lunes, 6).
disponibilidad(p8, martes, 1). disponibilidad(p8, martes, 2). disponibilidad(p8, martes, 3).
disponibilidad(p8, martes, 4). disponibilidad(p8, martes, 5). disponibilidad(p8, martes, 6).

disponibilidad(p9, lunes, 1). disponibilidad(p9, lunes, 2). disponibilidad(p9, lunes, 3).
disponibilidad(p9, lunes, 4). disponibilidad(p9, lunes, 5). disponibilidad(p9, lunes, 6).
disponibilidad(p9, martes, 1). disponibilidad(p9, martes, 2). disponibilidad(p9, martes, 3).
disponibilidad(p9, martes, 4). disponibilidad(p9, martes, 5). disponibilidad(p9, martes, 6).

disponibilidad(p10, lunes, 1). disponibilidad(p10, lunes, 2). disponibilidad(p10, lunes, 3).
disponibilidad(p10, lunes, 4). disponibilidad(p10, lunes, 5). disponibilidad(p10, lunes, 6).
disponibilidad(p10, martes, 1). disponibilidad(p10, martes, 2). disponibilidad(p10, martes, 3).
disponibilidad(p10, martes, 4). disponibilidad(p10, martes, 5). disponibilidad(p10, martes, 6).

disponibilidad(p11, lunes, 1). disponibilidad(p11, lunes, 2). disponibilidad(p11, lunes, 3).
disponibilidad(p11, lunes, 4). disponibilidad(p11, lunes, 5). disponibilidad(p11, lunes, 6).
disponibilidad(p11, martes, 1). disponibilidad(p11, martes, 2). disponibilidad(p11, martes, 3).
disponibilidad(p11, martes, 4). disponibilidad(p11, martes, 5). disponibilidad(p11, martes, 6).

disponibilidad(p12, lunes, 1). disponibilidad(p12, lunes, 2). disponibilidad(p12, lunes, 3).
disponibilidad(p12, lunes, 4). disponibilidad(p12, lunes, 5). disponibilidad(p12, lunes, 6).
disponibilidad(p12, martes, 1). disponibilidad(p12, martes, 2). disponibilidad(p12, martes, 3).
disponibilidad(p12, martes, 4). disponibilidad(p12, martes, 5). disponibilidad(p12, martes, 6).

aula(a1). aula(a2).