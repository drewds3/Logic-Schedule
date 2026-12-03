% -----------------------------------------------------------------------------
% Dominio con conflictos: varios profesores comparten disponibilidad en los
% mismos bloques, obligando al motor a hacer backtracking intenso para encontrar
% una combinación donde no choquen profesor ni aula.
% -----------------------------------------------------------------------------

dia(lunes). dia(martes). dia(miércoles). dia(jueves). dia(viernes).

bloque(1, "09:15", "10:35").
bloque(2, "10:40", "12:00").
bloque(3, "12:05", "13:25").
bloque(4, "13:30", "14:50").
bloque(5, "14:55", "16:15").
bloque(6, "16:20", "17:40").

% 5 asignaturas, todas con frecuencia 2 (10 asignaciones totales)
asignatura(a1, "A 1", 2).
asignatura(a2, "A 2", 2).
asignatura(a3, "A 3", 2).
asignatura(a4, "A 4", 2).
asignatura(a5, "A 5", 2).

% Año escolar por asignatura (2 de primero, 2 de segundo, 1 de tercero)
anio_escolar(a1, primero).
anio_escolar(a2, primero).
anio_escolar(a3, segundo).
anio_escolar(a4, segundo).
anio_escolar(a5, tercero).

% Un profesor por asignatura
profesor(pa1, a1). profesor(pa2, a2). profesor(pa3, a3).
profesor(pa4, a4). profesor(pa5, a5).

% Disponibilidad variada por profesor (cada uno tiene 4 bloques disponibles,
% comparten algunos bloques entre ellos para forzar backtracking)
disponibilidad(pa1, lunes, 1). disponibilidad(pa1, lunes, 2).
disponibilidad(pa1, martes, 1). disponibilidad(pa1, martes, 2).

disponibilidad(pa2, lunes, 1). disponibilidad(pa2, lunes, 3).
disponibilidad(pa2, martes, 1). disponibilidad(pa2, martes, 3).

disponibilidad(pa3, lunes, 2). disponibilidad(pa3, lunes, 4).
disponibilidad(pa3, martes, 2). disponibilidad(pa3, martes, 4).

disponibilidad(pa4, lunes, 3). disponibilidad(pa4, lunes, 4).
disponibilidad(pa4, martes, 3). disponibilidad(pa4, martes, 4).

disponibilidad(pa5, lunes, 5). disponibilidad(pa5, lunes, 6).
disponibilidad(pa5, martes, 5). disponibilidad(pa5, martes, 6).

% 4 aulas para 5 profesores -> conflicto de aula
aula(aula1). aula(aula2). aula(aula3). aula(aula4).
