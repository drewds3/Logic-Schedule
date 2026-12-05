% -----------------------------------------------------------------------------
% Dominio de prueba con 24 asignaturas (6 por año escolar) que tiene solución.
%
% 4 años escolares × 6 asignaturas = 24 asignaturas totales.
% Cada asignatura tiene frecuencia 3 (3 bloques semanales) = 72 slots totales.
% Cada asignatura tiene un único profesor con disponibilidad completa
% (lunes a viernes, bloques 1-6), por lo que siempre hay solución.
%
% Prioridad:
%   primero  -> mañana (bloques 1-3)
%   tercero  -> mañana (bloques 1-3)
%   segundo  -> tarde  (bloques 4-6)
%   cuarto   -> tarde  (bloques 4-6)
%
% Diseñado para verificar que el motor escala correctamente con 24 asignaturas
% y respeta todas las restricciones duras (mismo año, almuerzo, profesor, aula,
% disponibilidad, máximo 2 por día).
% -----------------------------------------------------------------------------

:- discontiguous asignatura/3, anio_escolar/2, profesor/2, disponibilidad/3.

dia(lunes). dia(martes). dia(miércoles). dia(jueves). dia(viernes).

bloque(1, "09:15", "10:35").
bloque(2, "10:40", "12:00").
bloque(3, "12:05", "13:25").
bloque(4, "13:30", "14:50").
bloque(5, "14:55", "16:15").
bloque(6, "16:20", "17:40").

% =============================================================================
% Año 1: PRIMERO (prioridad mañana)
% =============================================================================
asignatura(asig_1_1, "1ro A", 3).
asignatura(asig_1_2, "1ro B", 3).
asignatura(asig_1_3, "1ro C", 3).
asignatura(asig_1_4, "1ro D", 3).
asignatura(asig_1_5, "1ro E", 3).
asignatura(asig_1_6, "1ro F", 3).

anio_escolar(asig_1_1, primero). anio_escolar(asig_1_2, primero).
anio_escolar(asig_1_3, primero). anio_escolar(asig_1_4, primero).
anio_escolar(asig_1_5, primero). anio_escolar(asig_1_6, primero).

profesor(prof_1_1, asig_1_1). profesor(prof_1_2, asig_1_2).
profesor(prof_1_3, asig_1_3). profesor(prof_1_4, asig_1_4).
profesor(prof_1_5, asig_1_5). profesor(prof_1_6, asig_1_6).

% Disponibilidad completa (lunes-viernes, bloques 1-6)
disponibilidad(prof_1_1, lunes, 1). disponibilidad(prof_1_1, lunes, 2). disponibilidad(prof_1_1, lunes, 3).
disponibilidad(prof_1_1, lunes, 4). disponibilidad(prof_1_1, lunes, 5). disponibilidad(prof_1_1, lunes, 6).
disponibilidad(prof_1_1, martes, 1). disponibilidad(prof_1_1, martes, 2). disponibilidad(prof_1_1, martes, 3).
disponibilidad(prof_1_1, martes, 4). disponibilidad(prof_1_1, martes, 5). disponibilidad(prof_1_1, martes, 6).
disponibilidad(prof_1_1, miércoles, 1). disponibilidad(prof_1_1, miércoles, 2). disponibilidad(prof_1_1, miércoles, 3).
disponibilidad(prof_1_1, miércoles, 4). disponibilidad(prof_1_1, miércoles, 5). disponibilidad(prof_1_1, miércoles, 6).
disponibilidad(prof_1_1, jueves, 1). disponibilidad(prof_1_1, jueves, 2). disponibilidad(prof_1_1, jueves, 3).
disponibilidad(prof_1_1, jueves, 4). disponibilidad(prof_1_1, jueves, 5). disponibilidad(prof_1_1, jueves, 6).
disponibilidad(prof_1_1, viernes, 1). disponibilidad(prof_1_1, viernes, 2). disponibilidad(prof_1_1, viernes, 3).
disponibilidad(prof_1_1, viernes, 4). disponibilidad(prof_1_1, viernes, 5). disponibilidad(prof_1_1, viernes, 6).

disponibilidad(prof_1_2, lunes, 1). disponibilidad(prof_1_2, lunes, 2). disponibilidad(prof_1_2, lunes, 3).
disponibilidad(prof_1_2, lunes, 4). disponibilidad(prof_1_2, lunes, 5). disponibilidad(prof_1_2, lunes, 6).
disponibilidad(prof_1_2, martes, 1). disponibilidad(prof_1_2, martes, 2). disponibilidad(prof_1_2, martes, 3).
disponibilidad(prof_1_2, martes, 4). disponibilidad(prof_1_2, martes, 5). disponibilidad(prof_1_2, martes, 6).
disponibilidad(prof_1_2, miércoles, 1). disponibilidad(prof_1_2, miércoles, 2). disponibilidad(prof_1_2, miércoles, 3).
disponibilidad(prof_1_2, miércoles, 4). disponibilidad(prof_1_2, miércoles, 5). disponibilidad(prof_1_2, miércoles, 6).
disponibilidad(prof_1_2, jueves, 1). disponibilidad(prof_1_2, jueves, 2). disponibilidad(prof_1_2, jueves, 3).
disponibilidad(prof_1_2, jueves, 4). disponibilidad(prof_1_2, jueves, 5). disponibilidad(prof_1_2, jueves, 6).
disponibilidad(prof_1_2, viernes, 1). disponibilidad(prof_1_2, viernes, 2). disponibilidad(prof_1_2, viernes, 3).
disponibilidad(prof_1_2, viernes, 4). disponibilidad(prof_1_2, viernes, 5). disponibilidad(prof_1_2, viernes, 6).

disponibilidad(prof_1_3, lunes, 1). disponibilidad(prof_1_3, lunes, 2). disponibilidad(prof_1_3, lunes, 3).
disponibilidad(prof_1_3, lunes, 4). disponibilidad(prof_1_3, lunes, 5). disponibilidad(prof_1_3, lunes, 6).
disponibilidad(prof_1_3, martes, 1). disponibilidad(prof_1_3, martes, 2). disponibilidad(prof_1_3, martes, 3).
disponibilidad(prof_1_3, martes, 4). disponibilidad(prof_1_3, martes, 5). disponibilidad(prof_1_3, martes, 6).
disponibilidad(prof_1_3, miércoles, 1). disponibilidad(prof_1_3, miércoles, 2). disponibilidad(prof_1_3, miércoles, 3).
disponibilidad(prof_1_3, miércoles, 4). disponibilidad(prof_1_3, miércoles, 5). disponibilidad(prof_1_3, miércoles, 6).
disponibilidad(prof_1_3, jueves, 1). disponibilidad(prof_1_3, jueves, 2). disponibilidad(prof_1_3, jueves, 3).
disponibilidad(prof_1_3, jueves, 4). disponibilidad(prof_1_3, jueves, 5). disponibilidad(prof_1_3, jueves, 6).
disponibilidad(prof_1_3, viernes, 1). disponibilidad(prof_1_3, viernes, 2). disponibilidad(prof_1_3, viernes, 3).
disponibilidad(prof_1_3, viernes, 4). disponibilidad(prof_1_3, viernes, 5). disponibilidad(prof_1_3, viernes, 6).

disponibilidad(prof_1_4, lunes, 1). disponibilidad(prof_1_4, lunes, 2). disponibilidad(prof_1_4, lunes, 3).
disponibilidad(prof_1_4, lunes, 4). disponibilidad(prof_1_4, lunes, 5). disponibilidad(prof_1_4, lunes, 6).
disponibilidad(prof_1_4, martes, 1). disponibilidad(prof_1_4, martes, 2). disponibilidad(prof_1_4, martes, 3).
disponibilidad(prof_1_4, martes, 4). disponibilidad(prof_1_4, martes, 5). disponibilidad(prof_1_4, martes, 6).
disponibilidad(prof_1_4, miércoles, 1). disponibilidad(prof_1_4, miércoles, 2). disponibilidad(prof_1_4, miércoles, 3).
disponibilidad(prof_1_4, miércoles, 4). disponibilidad(prof_1_4, miércoles, 5). disponibilidad(prof_1_4, miércoles, 6).
disponibilidad(prof_1_4, jueves, 1). disponibilidad(prof_1_4, jueves, 2). disponibilidad(prof_1_4, jueves, 3).
disponibilidad(prof_1_4, jueves, 4). disponibilidad(prof_1_4, jueves, 5). disponibilidad(prof_1_4, jueves, 6).
disponibilidad(prof_1_4, viernes, 1). disponibilidad(prof_1_4, viernes, 2). disponibilidad(prof_1_4, viernes, 3).
disponibilidad(prof_1_4, viernes, 4). disponibilidad(prof_1_4, viernes, 5). disponibilidad(prof_1_4, viernes, 6).

disponibilidad(prof_1_5, lunes, 1). disponibilidad(prof_1_5, lunes, 2). disponibilidad(prof_1_5, lunes, 3).
disponibilidad(prof_1_5, lunes, 4). disponibilidad(prof_1_5, lunes, 5). disponibilidad(prof_1_5, lunes, 6).
disponibilidad(prof_1_5, martes, 1). disponibilidad(prof_1_5, martes, 2). disponibilidad(prof_1_5, martes, 3).
disponibilidad(prof_1_5, martes, 4). disponibilidad(prof_1_5, martes, 5). disponibilidad(prof_1_5, martes, 6).
disponibilidad(prof_1_5, miércoles, 1). disponibilidad(prof_1_5, miércoles, 2). disponibilidad(prof_1_5, miércoles, 3).
disponibilidad(prof_1_5, miércoles, 4). disponibilidad(prof_1_5, miércoles, 5). disponibilidad(prof_1_5, miércoles, 6).
disponibilidad(prof_1_5, jueves, 1). disponibilidad(prof_1_5, jueves, 2). disponibilidad(prof_1_5, jueves, 3).
disponibilidad(prof_1_5, jueves, 4). disponibilidad(prof_1_5, jueves, 5). disponibilidad(prof_1_5, jueves, 6).
disponibilidad(prof_1_5, viernes, 1). disponibilidad(prof_1_5, viernes, 2). disponibilidad(prof_1_5, viernes, 3).
disponibilidad(prof_1_5, viernes, 4). disponibilidad(prof_1_5, viernes, 5). disponibilidad(prof_1_5, viernes, 6).

disponibilidad(prof_1_6, lunes, 1). disponibilidad(prof_1_6, lunes, 2). disponibilidad(prof_1_6, lunes, 3).
disponibilidad(prof_1_6, lunes, 4). disponibilidad(prof_1_6, lunes, 5). disponibilidad(prof_1_6, lunes, 6).
disponibilidad(prof_1_6, martes, 1). disponibilidad(prof_1_6, martes, 2). disponibilidad(prof_1_6, martes, 3).
disponibilidad(prof_1_6, martes, 4). disponibilidad(prof_1_6, martes, 5). disponibilidad(prof_1_6, martes, 6).
disponibilidad(prof_1_6, miércoles, 1). disponibilidad(prof_1_6, miércoles, 2). disponibilidad(prof_1_6, miércoles, 3).
disponibilidad(prof_1_6, miércoles, 4). disponibilidad(prof_1_6, miércoles, 5). disponibilidad(prof_1_6, miércoles, 6).
disponibilidad(prof_1_6, jueves, 1). disponibilidad(prof_1_6, jueves, 2). disponibilidad(prof_1_6, jueves, 3).
disponibilidad(prof_1_6, jueves, 4). disponibilidad(prof_1_6, jueves, 5). disponibilidad(prof_1_6, jueves, 6).
disponibilidad(prof_1_6, viernes, 1). disponibilidad(prof_1_6, viernes, 2). disponibilidad(prof_1_6, viernes, 3).
disponibilidad(prof_1_6, viernes, 4). disponibilidad(prof_1_6, viernes, 5). disponibilidad(prof_1_6, viernes, 6).

% =============================================================================
% Año 2: SEGUNDO (prioridad tarde)
% =============================================================================
asignatura(asig_2_1, "2do A", 3).
asignatura(asig_2_2, "2do B", 3).
asignatura(asig_2_3, "2do C", 3).
asignatura(asig_2_4, "2do D", 3).
asignatura(asig_2_5, "2do E", 3).
asignatura(asig_2_6, "2do F", 3).

anio_escolar(asig_2_1, segundo). anio_escolar(asig_2_2, segundo).
anio_escolar(asig_2_3, segundo). anio_escolar(asig_2_4, segundo).
anio_escolar(asig_2_5, segundo). anio_escolar(asig_2_6, segundo).

profesor(prof_2_1, asig_2_1). profesor(prof_2_2, asig_2_2).
profesor(prof_2_3, asig_2_3). profesor(prof_2_4, asig_2_4).
profesor(prof_2_5, asig_2_5). profesor(prof_2_6, asig_2_6).

disponibilidad(prof_2_1, lunes, 1). disponibilidad(prof_2_1, lunes, 2). disponibilidad(prof_2_1, lunes, 3).
disponibilidad(prof_2_1, lunes, 4). disponibilidad(prof_2_1, lunes, 5). disponibilidad(prof_2_1, lunes, 6).
disponibilidad(prof_2_1, martes, 1). disponibilidad(prof_2_1, martes, 2). disponibilidad(prof_2_1, martes, 3).
disponibilidad(prof_2_1, martes, 4). disponibilidad(prof_2_1, martes, 5). disponibilidad(prof_2_1, martes, 6).
disponibilidad(prof_2_1, miércoles, 1). disponibilidad(prof_2_1, miércoles, 2). disponibilidad(prof_2_1, miércoles, 3).
disponibilidad(prof_2_1, miércoles, 4). disponibilidad(prof_2_1, miércoles, 5). disponibilidad(prof_2_1, miércoles, 6).
disponibilidad(prof_2_1, jueves, 1). disponibilidad(prof_2_1, jueves, 2). disponibilidad(prof_2_1, jueves, 3).
disponibilidad(prof_2_1, jueves, 4). disponibilidad(prof_2_1, jueves, 5). disponibilidad(prof_2_1, jueves, 6).
disponibilidad(prof_2_1, viernes, 1). disponibilidad(prof_2_1, viernes, 2). disponibilidad(prof_2_1, viernes, 3).
disponibilidad(prof_2_1, viernes, 4). disponibilidad(prof_2_1, viernes, 5). disponibilidad(prof_2_1, viernes, 6).

disponibilidad(prof_2_2, lunes, 1). disponibilidad(prof_2_2, lunes, 2). disponibilidad(prof_2_2, lunes, 3).
disponibilidad(prof_2_2, lunes, 4). disponibilidad(prof_2_2, lunes, 5). disponibilidad(prof_2_2, lunes, 6).
disponibilidad(prof_2_2, martes, 1). disponibilidad(prof_2_2, martes, 2). disponibilidad(prof_2_2, martes, 3).
disponibilidad(prof_2_2, martes, 4). disponibilidad(prof_2_2, martes, 5). disponibilidad(prof_2_2, martes, 6).
disponibilidad(prof_2_2, miércoles, 1). disponibilidad(prof_2_2, miércoles, 2). disponibilidad(prof_2_2, miércoles, 3).
disponibilidad(prof_2_2, miércoles, 4). disponibilidad(prof_2_2, miércoles, 5). disponibilidad(prof_2_2, miércoles, 6).
disponibilidad(prof_2_2, jueves, 1). disponibilidad(prof_2_2, jueves, 2). disponibilidad(prof_2_2, jueves, 3).
disponibilidad(prof_2_2, jueves, 4). disponibilidad(prof_2_2, jueves, 5). disponibilidad(prof_2_2, jueves, 6).
disponibilidad(prof_2_2, viernes, 1). disponibilidad(prof_2_2, viernes, 2). disponibilidad(prof_2_2, viernes, 3).
disponibilidad(prof_2_2, viernes, 4). disponibilidad(prof_2_2, viernes, 5). disponibilidad(prof_2_2, viernes, 6).

disponibilidad(prof_2_3, lunes, 1). disponibilidad(prof_2_3, lunes, 2). disponibilidad(prof_2_3, lunes, 3).
disponibilidad(prof_2_3, lunes, 4). disponibilidad(prof_2_3, lunes, 5). disponibilidad(prof_2_3, lunes, 6).
disponibilidad(prof_2_3, martes, 1). disponibilidad(prof_2_3, martes, 2). disponibilidad(prof_2_3, martes, 3).
disponibilidad(prof_2_3, martes, 4). disponibilidad(prof_2_3, martes, 5). disponibilidad(prof_2_3, martes, 6).
disponibilidad(prof_2_3, miércoles, 1). disponibilidad(prof_2_3, miércoles, 2). disponibilidad(prof_2_3, miércoles, 3).
disponibilidad(prof_2_3, miércoles, 4). disponibilidad(prof_2_3, miércoles, 5). disponibilidad(prof_2_3, miércoles, 6).
disponibilidad(prof_2_3, jueves, 1). disponibilidad(prof_2_3, jueves, 2). disponibilidad(prof_2_3, jueves, 3).
disponibilidad(prof_2_3, jueves, 4). disponibilidad(prof_2_3, jueves, 5). disponibilidad(prof_2_3, jueves, 6).
disponibilidad(prof_2_3, viernes, 1). disponibilidad(prof_2_3, viernes, 2). disponibilidad(prof_2_3, viernes, 3).
disponibilidad(prof_2_3, viernes, 4). disponibilidad(prof_2_3, viernes, 5). disponibilidad(prof_2_3, viernes, 6).

disponibilidad(prof_2_4, lunes, 1). disponibilidad(prof_2_4, lunes, 2). disponibilidad(prof_2_4, lunes, 3).
disponibilidad(prof_2_4, lunes, 4). disponibilidad(prof_2_4, lunes, 5). disponibilidad(prof_2_4, lunes, 6).
disponibilidad(prof_2_4, martes, 1). disponibilidad(prof_2_4, martes, 2). disponibilidad(prof_2_4, martes, 3).
disponibilidad(prof_2_4, martes, 4). disponibilidad(prof_2_4, martes, 5). disponibilidad(prof_2_4, martes, 6).
disponibilidad(prof_2_4, miércoles, 1). disponibilidad(prof_2_4, miércoles, 2). disponibilidad(prof_2_4, miércoles, 3).
disponibilidad(prof_2_4, miércoles, 4). disponibilidad(prof_2_4, miércoles, 5). disponibilidad(prof_2_4, miércoles, 6).
disponibilidad(prof_2_4, jueves, 1). disponibilidad(prof_2_4, jueves, 2). disponibilidad(prof_2_4, jueves, 3).
disponibilidad(prof_2_4, jueves, 4). disponibilidad(prof_2_4, jueves, 5). disponibilidad(prof_2_4, jueves, 6).
disponibilidad(prof_2_4, viernes, 1). disponibilidad(prof_2_4, viernes, 2). disponibilidad(prof_2_4, viernes, 3).
disponibilidad(prof_2_4, viernes, 4). disponibilidad(prof_2_4, viernes, 5). disponibilidad(prof_2_4, viernes, 6).

disponibilidad(prof_2_5, lunes, 1). disponibilidad(prof_2_5, lunes, 2). disponibilidad(prof_2_5, lunes, 3).
disponibilidad(prof_2_5, lunes, 4). disponibilidad(prof_2_5, lunes, 5). disponibilidad(prof_2_5, lunes, 6).
disponibilidad(prof_2_5, martes, 1). disponibilidad(prof_2_5, martes, 2). disponibilidad(prof_2_5, martes, 3).
disponibilidad(prof_2_5, martes, 4). disponibilidad(prof_2_5, martes, 5). disponibilidad(prof_2_5, martes, 6).
disponibilidad(prof_2_5, miércoles, 1). disponibilidad(prof_2_5, miércoles, 2). disponibilidad(prof_2_5, miércoles, 3).
disponibilidad(prof_2_5, miércoles, 4). disponibilidad(prof_2_5, miércoles, 5). disponibilidad(prof_2_5, miércoles, 6).
disponibilidad(prof_2_5, jueves, 1). disponibilidad(prof_2_5, jueves, 2). disponibilidad(prof_2_5, jueves, 3).
disponibilidad(prof_2_5, jueves, 4). disponibilidad(prof_2_5, jueves, 5). disponibilidad(prof_2_5, jueves, 6).
disponibilidad(prof_2_5, viernes, 1). disponibilidad(prof_2_5, viernes, 2). disponibilidad(prof_2_5, viernes, 3).
disponibilidad(prof_2_5, viernes, 4). disponibilidad(prof_2_5, viernes, 5). disponibilidad(prof_2_5, viernes, 6).

disponibilidad(prof_2_6, lunes, 1). disponibilidad(prof_2_6, lunes, 2). disponibilidad(prof_2_6, lunes, 3).
disponibilidad(prof_2_6, lunes, 4). disponibilidad(prof_2_6, lunes, 5). disponibilidad(prof_2_6, lunes, 6).
disponibilidad(prof_2_6, martes, 1). disponibilidad(prof_2_6, martes, 2). disponibilidad(prof_2_6, martes, 3).
disponibilidad(prof_2_6, martes, 4). disponibilidad(prof_2_6, martes, 5). disponibilidad(prof_2_6, martes, 6).
disponibilidad(prof_2_6, miércoles, 1). disponibilidad(prof_2_6, miércoles, 2). disponibilidad(prof_2_6, miércoles, 3).
disponibilidad(prof_2_6, miércoles, 4). disponibilidad(prof_2_6, miércoles, 5). disponibilidad(prof_2_6, miércoles, 6).
disponibilidad(prof_2_6, jueves, 1). disponibilidad(prof_2_6, jueves, 2). disponibilidad(prof_2_6, jueves, 3).
disponibilidad(prof_2_6, jueves, 4). disponibilidad(prof_2_6, jueves, 5). disponibilidad(prof_2_6, jueves, 6).
disponibilidad(prof_2_6, viernes, 1). disponibilidad(prof_2_6, viernes, 2). disponibilidad(prof_2_6, viernes, 3).
disponibilidad(prof_2_6, viernes, 4). disponibilidad(prof_2_6, viernes, 5). disponibilidad(prof_2_6, viernes, 6).

% =============================================================================
% Año 3: TERCERO (prioridad mañana)
% =============================================================================
asignatura(asig_3_1, "3ro A", 3).
asignatura(asig_3_2, "3ro B", 3).
asignatura(asig_3_3, "3ro C", 3).
asignatura(asig_3_4, "3ro D", 3).
asignatura(asig_3_5, "3ro E", 3).
asignatura(asig_3_6, "3ro F", 3).

anio_escolar(asig_3_1, tercero). anio_escolar(asig_3_2, tercero).
anio_escolar(asig_3_3, tercero). anio_escolar(asig_3_4, tercero).
anio_escolar(asig_3_5, tercero). anio_escolar(asig_3_6, tercero).

profesor(prof_3_1, asig_3_1). profesor(prof_3_2, asig_3_2).
profesor(prof_3_3, asig_3_3). profesor(prof_3_4, asig_3_4).
profesor(prof_3_5, asig_3_5). profesor(prof_3_6, asig_3_6).

disponibilidad(prof_3_1, lunes, 1). disponibilidad(prof_3_1, lunes, 2). disponibilidad(prof_3_1, lunes, 3).
disponibilidad(prof_3_1, lunes, 4). disponibilidad(prof_3_1, lunes, 5). disponibilidad(prof_3_1, lunes, 6).
disponibilidad(prof_3_1, martes, 1). disponibilidad(prof_3_1, martes, 2). disponibilidad(prof_3_1, martes, 3).
disponibilidad(prof_3_1, martes, 4). disponibilidad(prof_3_1, martes, 5). disponibilidad(prof_3_1, martes, 6).
disponibilidad(prof_3_1, miércoles, 1). disponibilidad(prof_3_1, miércoles, 2). disponibilidad(prof_3_1, miércoles, 3).
disponibilidad(prof_3_1, miércoles, 4). disponibilidad(prof_3_1, miércoles, 5). disponibilidad(prof_3_1, miércoles, 6).
disponibilidad(prof_3_1, jueves, 1). disponibilidad(prof_3_1, jueves, 2). disponibilidad(prof_3_1, jueves, 3).
disponibilidad(prof_3_1, jueves, 4). disponibilidad(prof_3_1, jueves, 5). disponibilidad(prof_3_1, jueves, 6).
disponibilidad(prof_3_1, viernes, 1). disponibilidad(prof_3_1, viernes, 2). disponibilidad(prof_3_1, viernes, 3).
disponibilidad(prof_3_1, viernes, 4). disponibilidad(prof_3_1, viernes, 5). disponibilidad(prof_3_1, viernes, 6).

disponibilidad(prof_3_2, lunes, 1). disponibilidad(prof_3_2, lunes, 2). disponibilidad(prof_3_2, lunes, 3).
disponibilidad(prof_3_2, lunes, 4). disponibilidad(prof_3_2, lunes, 5). disponibilidad(prof_3_2, lunes, 6).
disponibilidad(prof_3_2, martes, 1). disponibilidad(prof_3_2, martes, 2). disponibilidad(prof_3_2, martes, 3).
disponibilidad(prof_3_2, martes, 4). disponibilidad(prof_3_2, martes, 5). disponibilidad(prof_3_2, martes, 6).
disponibilidad(prof_3_2, miércoles, 1). disponibilidad(prof_3_2, miércoles, 2). disponibilidad(prof_3_2, miércoles, 3).
disponibilidad(prof_3_2, miércoles, 4). disponibilidad(prof_3_2, miércoles, 5). disponibilidad(prof_3_2, miércoles, 6).
disponibilidad(prof_3_2, jueves, 1). disponibilidad(prof_3_2, jueves, 2). disponibilidad(prof_3_2, jueves, 3).
disponibilidad(prof_3_2, jueves, 4). disponibilidad(prof_3_2, jueves, 5). disponibilidad(prof_3_2, jueves, 6).
disponibilidad(prof_3_2, viernes, 1). disponibilidad(prof_3_2, viernes, 2). disponibilidad(prof_3_2, viernes, 3).
disponibilidad(prof_3_2, viernes, 4). disponibilidad(prof_3_2, viernes, 5). disponibilidad(prof_3_2, viernes, 6).

disponibilidad(prof_3_3, lunes, 1). disponibilidad(prof_3_3, lunes, 2). disponibilidad(prof_3_3, lunes, 3).
disponibilidad(prof_3_3, lunes, 4). disponibilidad(prof_3_3, lunes, 5). disponibilidad(prof_3_3, lunes, 6).
disponibilidad(prof_3_3, martes, 1). disponibilidad(prof_3_3, martes, 2). disponibilidad(prof_3_3, martes, 3).
disponibilidad(prof_3_3, martes, 4). disponibilidad(prof_3_3, martes, 5). disponibilidad(prof_3_3, martes, 6).
disponibilidad(prof_3_3, miércoles, 1). disponibilidad(prof_3_3, miércoles, 2). disponibilidad(prof_3_3, miércoles, 3).
disponibilidad(prof_3_3, miércoles, 4). disponibilidad(prof_3_3, miércoles, 5). disponibilidad(prof_3_3, miércoles, 6).
disponibilidad(prof_3_3, jueves, 1). disponibilidad(prof_3_3, jueves, 2). disponibilidad(prof_3_3, jueves, 3).
disponibilidad(prof_3_3, jueves, 4). disponibilidad(prof_3_3, jueves, 5). disponibilidad(prof_3_3, jueves, 6).
disponibilidad(prof_3_3, viernes, 1). disponibilidad(prof_3_3, viernes, 2). disponibilidad(prof_3_3, viernes, 3).
disponibilidad(prof_3_3, viernes, 4). disponibilidad(prof_3_3, viernes, 5). disponibilidad(prof_3_3, viernes, 6).

disponibilidad(prof_3_4, lunes, 1). disponibilidad(prof_3_4, lunes, 2). disponibilidad(prof_3_4, lunes, 3).
disponibilidad(prof_3_4, lunes, 4). disponibilidad(prof_3_4, lunes, 5). disponibilidad(prof_3_4, lunes, 6).
disponibilidad(prof_3_4, martes, 1). disponibilidad(prof_3_4, martes, 2). disponibilidad(prof_3_4, martes, 3).
disponibilidad(prof_3_4, martes, 4). disponibilidad(prof_3_4, martes, 5). disponibilidad(prof_3_4, martes, 6).
disponibilidad(prof_3_4, miércoles, 1). disponibilidad(prof_3_4, miércoles, 2). disponibilidad(prof_3_4, miércoles, 3).
disponibilidad(prof_3_4, miércoles, 4). disponibilidad(prof_3_4, miércoles, 5). disponibilidad(prof_3_4, miércoles, 6).
disponibilidad(prof_3_4, jueves, 1). disponibilidad(prof_3_4, jueves, 2). disponibilidad(prof_3_4, jueves, 3).
disponibilidad(prof_3_4, jueves, 4). disponibilidad(prof_3_4, jueves, 5). disponibilidad(prof_3_4, jueves, 6).
disponibilidad(prof_3_4, viernes, 1). disponibilidad(prof_3_4, viernes, 2). disponibilidad(prof_3_4, viernes, 3).
disponibilidad(prof_3_4, viernes, 4). disponibilidad(prof_3_4, viernes, 5). disponibilidad(prof_3_4, viernes, 6).

disponibilidad(prof_3_5, lunes, 1). disponibilidad(prof_3_5, lunes, 2). disponibilidad(prof_3_5, lunes, 3).
disponibilidad(prof_3_5, lunes, 4). disponibilidad(prof_3_5, lunes, 5). disponibilidad(prof_3_5, lunes, 6).
disponibilidad(prof_3_5, martes, 1). disponibilidad(prof_3_5, martes, 2). disponibilidad(prof_3_5, martes, 3).
disponibilidad(prof_3_5, martes, 4). disponibilidad(prof_3_5, martes, 5). disponibilidad(prof_3_5, martes, 6).
disponibilidad(prof_3_5, miércoles, 1). disponibilidad(prof_3_5, miércoles, 2). disponibilidad(prof_3_5, miércoles, 3).
disponibilidad(prof_3_5, miércoles, 4). disponibilidad(prof_3_5, miércoles, 5). disponibilidad(prof_3_5, miércoles, 6).
disponibilidad(prof_3_5, jueves, 1). disponibilidad(prof_3_5, jueves, 2). disponibilidad(prof_3_5, jueves, 3).
disponibilidad(prof_3_5, jueves, 4). disponibilidad(prof_3_5, jueves, 5). disponibilidad(prof_3_5, jueves, 6).
disponibilidad(prof_3_5, viernes, 1). disponibilidad(prof_3_5, viernes, 2). disponibilidad(prof_3_5, viernes, 3).
disponibilidad(prof_3_5, viernes, 4). disponibilidad(prof_3_5, viernes, 5). disponibilidad(prof_3_5, viernes, 6).

disponibilidad(prof_3_6, lunes, 1). disponibilidad(prof_3_6, lunes, 2). disponibilidad(prof_3_6, lunes, 3).
disponibilidad(prof_3_6, lunes, 4). disponibilidad(prof_3_6, lunes, 5). disponibilidad(prof_3_6, lunes, 6).
disponibilidad(prof_3_6, martes, 1). disponibilidad(prof_3_6, martes, 2). disponibilidad(prof_3_6, martes, 3).
disponibilidad(prof_3_6, martes, 4). disponibilidad(prof_3_6, martes, 5). disponibilidad(prof_3_6, martes, 6).
disponibilidad(prof_3_6, miércoles, 1). disponibilidad(prof_3_6, miércoles, 2). disponibilidad(prof_3_6, miércoles, 3).
disponibilidad(prof_3_6, miércoles, 4). disponibilidad(prof_3_6, miércoles, 5). disponibilidad(prof_3_6, miércoles, 6).
disponibilidad(prof_3_6, jueves, 1). disponibilidad(prof_3_6, jueves, 2). disponibilidad(prof_3_6, jueves, 3).
disponibilidad(prof_3_6, jueves, 4). disponibilidad(prof_3_6, jueves, 5). disponibilidad(prof_3_6, jueves, 6).
disponibilidad(prof_3_6, viernes, 1). disponibilidad(prof_3_6, viernes, 2). disponibilidad(prof_3_6, viernes, 3).
disponibilidad(prof_3_6, viernes, 4). disponibilidad(prof_3_6, viernes, 5). disponibilidad(prof_3_6, viernes, 6).

% =============================================================================
% Año 4: CUARTO (prioridad tarde)
% =============================================================================
asignatura(asig_4_1, "4to A", 3).
asignatura(asig_4_2, "4to B", 3).
asignatura(asig_4_3, "4to C", 3).
asignatura(asig_4_4, "4to D", 3).
asignatura(asig_4_5, "4to E", 3).
asignatura(asig_4_6, "4to F", 3).

anio_escolar(asig_4_1, cuarto). anio_escolar(asig_4_2, cuarto).
anio_escolar(asig_4_3, cuarto). anio_escolar(asig_4_4, cuarto).
anio_escolar(asig_4_5, cuarto). anio_escolar(asig_4_6, cuarto).

profesor(prof_4_1, asig_4_1). profesor(prof_4_2, asig_4_2).
profesor(prof_4_3, asig_4_3). profesor(prof_4_4, asig_4_4).
profesor(prof_4_5, asig_4_5). profesor(prof_4_6, asig_4_6).

disponibilidad(prof_4_1, lunes, 1). disponibilidad(prof_4_1, lunes, 2). disponibilidad(prof_4_1, lunes, 3).
disponibilidad(prof_4_1, lunes, 4). disponibilidad(prof_4_1, lunes, 5). disponibilidad(prof_4_1, lunes, 6).
disponibilidad(prof_4_1, martes, 1). disponibilidad(prof_4_1, martes, 2). disponibilidad(prof_4_1, martes, 3).
disponibilidad(prof_4_1, martes, 4). disponibilidad(prof_4_1, martes, 5). disponibilidad(prof_4_1, martes, 6).
disponibilidad(prof_4_1, miércoles, 1). disponibilidad(prof_4_1, miércoles, 2). disponibilidad(prof_4_1, miércoles, 3).
disponibilidad(prof_4_1, miércoles, 4). disponibilidad(prof_4_1, miércoles, 5). disponibilidad(prof_4_1, miércoles, 6).
disponibilidad(prof_4_1, jueves, 1). disponibilidad(prof_4_1, jueves, 2). disponibilidad(prof_4_1, jueves, 3).
disponibilidad(prof_4_1, jueves, 4). disponibilidad(prof_4_1, jueves, 5). disponibilidad(prof_4_1, jueves, 6).
disponibilidad(prof_4_1, viernes, 1). disponibilidad(prof_4_1, viernes, 2). disponibilidad(prof_4_1, viernes, 3).
disponibilidad(prof_4_1, viernes, 4). disponibilidad(prof_4_1, viernes, 5). disponibilidad(prof_4_1, viernes, 6).

disponibilidad(prof_4_2, lunes, 1). disponibilidad(prof_4_2, lunes, 2). disponibilidad(prof_4_2, lunes, 3).
disponibilidad(prof_4_2, lunes, 4). disponibilidad(prof_4_2, lunes, 5). disponibilidad(prof_4_2, lunes, 6).
disponibilidad(prof_4_2, martes, 1). disponibilidad(prof_4_2, martes, 2). disponibilidad(prof_4_2, martes, 3).
disponibilidad(prof_4_2, martes, 4). disponibilidad(prof_4_2, martes, 5). disponibilidad(prof_4_2, martes, 6).
disponibilidad(prof_4_2, miércoles, 1). disponibilidad(prof_4_2, miércoles, 2). disponibilidad(prof_4_2, miércoles, 3).
disponibilidad(prof_4_2, miércoles, 4). disponibilidad(prof_4_2, miércoles, 5). disponibilidad(prof_4_2, miércoles, 6).
disponibilidad(prof_4_2, jueves, 1). disponibilidad(prof_4_2, jueves, 2). disponibilidad(prof_4_2, jueves, 3).
disponibilidad(prof_4_2, jueves, 4). disponibilidad(prof_4_2, jueves, 5). disponibilidad(prof_4_2, jueves, 6).
disponibilidad(prof_4_2, viernes, 1). disponibilidad(prof_4_2, viernes, 2). disponibilidad(prof_4_2, viernes, 3).
disponibilidad(prof_4_2, viernes, 4). disponibilidad(prof_4_2, viernes, 5). disponibilidad(prof_4_2, viernes, 6).

disponibilidad(prof_4_3, lunes, 1). disponibilidad(prof_4_3, lunes, 2). disponibilidad(prof_4_3, lunes, 3).
disponibilidad(prof_4_3, lunes, 4). disponibilidad(prof_4_3, lunes, 5). disponibilidad(prof_4_3, lunes, 6).
disponibilidad(prof_4_3, martes, 1). disponibilidad(prof_4_3, martes, 2). disponibilidad(prof_4_3, martes, 3).
disponibilidad(prof_4_3, martes, 4). disponibilidad(prof_4_3, martes, 5). disponibilidad(prof_4_3, martes, 6).
disponibilidad(prof_4_3, miércoles, 1). disponibilidad(prof_4_3, miércoles, 2). disponibilidad(prof_4_3, miércoles, 3).
disponibilidad(prof_4_3, miércoles, 4). disponibilidad(prof_4_3, miércoles, 5). disponibilidad(prof_4_3, miércoles, 6).
disponibilidad(prof_4_3, jueves, 1). disponibilidad(prof_4_3, jueves, 2). disponibilidad(prof_4_3, jueves, 3).
disponibilidad(prof_4_3, jueves, 4). disponibilidad(prof_4_3, jueves, 5). disponibilidad(prof_4_3, jueves, 6).
disponibilidad(prof_4_3, viernes, 1). disponibilidad(prof_4_3, viernes, 2). disponibilidad(prof_4_3, viernes, 3).
disponibilidad(prof_4_3, viernes, 4). disponibilidad(prof_4_3, viernes, 5). disponibilidad(prof_4_3, viernes, 6).

disponibilidad(prof_4_4, lunes, 1). disponibilidad(prof_4_4, lunes, 2). disponibilidad(prof_4_4, lunes, 3).
disponibilidad(prof_4_4, lunes, 4). disponibilidad(prof_4_4, lunes, 5). disponibilidad(prof_4_4, lunes, 6).
disponibilidad(prof_4_4, martes, 1). disponibilidad(prof_4_4, martes, 2). disponibilidad(prof_4_4, martes, 3).
disponibilidad(prof_4_4, martes, 4). disponibilidad(prof_4_4, martes, 5). disponibilidad(prof_4_4, martes, 6).
disponibilidad(prof_4_4, miércoles, 1). disponibilidad(prof_4_4, miércoles, 2). disponibilidad(prof_4_4, miércoles, 3).
disponibilidad(prof_4_4, miércoles, 4). disponibilidad(prof_4_4, miércoles, 5). disponibilidad(prof_4_4, miércoles, 6).
disponibilidad(prof_4_4, jueves, 1). disponibilidad(prof_4_4, jueves, 2). disponibilidad(prof_4_4, jueves, 3).
disponibilidad(prof_4_4, jueves, 4). disponibilidad(prof_4_4, jueves, 5). disponibilidad(prof_4_4, jueves, 6).
disponibilidad(prof_4_4, viernes, 1). disponibilidad(prof_4_4, viernes, 2). disponibilidad(prof_4_4, viernes, 3).
disponibilidad(prof_4_4, viernes, 4). disponibilidad(prof_4_4, viernes, 5). disponibilidad(prof_4_4, viernes, 6).

disponibilidad(prof_4_5, lunes, 1). disponibilidad(prof_4_5, lunes, 2). disponibilidad(prof_4_5, lunes, 3).
disponibilidad(prof_4_5, lunes, 4). disponibilidad(prof_4_5, lunes, 5). disponibilidad(prof_4_5, lunes, 6).
disponibilidad(prof_4_5, martes, 1). disponibilidad(prof_4_5, martes, 2). disponibilidad(prof_4_5, martes, 3).
disponibilidad(prof_4_5, martes, 4). disponibilidad(prof_4_5, martes, 5). disponibilidad(prof_4_5, martes, 6).
disponibilidad(prof_4_5, miércoles, 1). disponibilidad(prof_4_5, miércoles, 2). disponibilidad(prof_4_5, miércoles, 3).
disponibilidad(prof_4_5, miércoles, 4). disponibilidad(prof_4_5, miércoles, 5). disponibilidad(prof_4_5, miércoles, 6).
disponibilidad(prof_4_5, jueves, 1). disponibilidad(prof_4_5, jueves, 2). disponibilidad(prof_4_5, jueves, 3).
disponibilidad(prof_4_5, jueves, 4). disponibilidad(prof_4_5, jueves, 5). disponibilidad(prof_4_5, jueves, 6).
disponibilidad(prof_4_5, viernes, 1). disponibilidad(prof_4_5, viernes, 2). disponibilidad(prof_4_5, viernes, 3).
disponibilidad(prof_4_5, viernes, 4). disponibilidad(prof_4_5, viernes, 5). disponibilidad(prof_4_5, viernes, 6).

disponibilidad(prof_4_6, lunes, 1). disponibilidad(prof_4_6, lunes, 2). disponibilidad(prof_4_6, lunes, 3).
disponibilidad(prof_4_6, lunes, 4). disponibilidad(prof_4_6, lunes, 5). disponibilidad(prof_4_6, lunes, 6).
disponibilidad(prof_4_6, martes, 1). disponibilidad(prof_4_6, martes, 2). disponibilidad(prof_4_6, martes, 3).
disponibilidad(prof_4_6, martes, 4). disponibilidad(prof_4_6, martes, 5). disponibilidad(prof_4_6, martes, 6).
disponibilidad(prof_4_6, miércoles, 1). disponibilidad(prof_4_6, miércoles, 2). disponibilidad(prof_4_6, miércoles, 3).
disponibilidad(prof_4_6, miércoles, 4). disponibilidad(prof_4_6, miércoles, 5). disponibilidad(prof_4_6, miércoles, 6).
disponibilidad(prof_4_6, jueves, 1). disponibilidad(prof_4_6, jueves, 2). disponibilidad(prof_4_6, jueves, 3).
disponibilidad(prof_4_6, jueves, 4). disponibilidad(prof_4_6, jueves, 5). disponibilidad(prof_4_6, jueves, 6).
disponibilidad(prof_4_6, viernes, 1). disponibilidad(prof_4_6, viernes, 2). disponibilidad(prof_4_6, viernes, 3).
disponibilidad(prof_4_6, viernes, 4). disponibilidad(prof_4_6, viernes, 5). disponibilidad(prof_4_6, viernes, 6).

prioridad_anio(primero, manana).
prioridad_anio(tercero, manana).
prioridad_anio(segundo, tarde).
prioridad_anio(cuarto, tarde).

aula(a1). aula(a2). aula(a3). aula(a4). aula(a5).
aula(a6). aula(a7). aula(a8). aula(a9).