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

% Un profesor por asignatura
profesor(pa1, a1). profesor(pa2, a2). profesor(pa3, a3).
profesor(pa4, a4). profesor(pa5, a5).

% Todos los profesores disponibles solo en lunes bloque 1 y lunes bloque 2
% (muy restrictivo: obliga a usar martes, miércoles, etc. con backtracking)
disponibilidad(pa1, lunes, 1). disponibilidad(pa1, lunes, 2).
disponibilidad(pa1, martes, 3). disponibilidad(pa1, jueves, 4).

disponibilidad(pa2, lunes, 1). disponibilidad(pa2, lunes, 2).
disponibilidad(pa2, martes, 3). disponibilidad(pa2, jueves, 4).

disponibilidad(pa3, lunes, 1). disponibilidad(pa3, lunes, 2).
disponibilidad(pa3, martes, 3). disponibilidad(pa3, jueves, 4).

disponibilidad(pa4, lunes, 1). disponibilidad(pa4, lunes, 2).
disponibilidad(pa4, martes, 3). disponibilidad(pa4, jueves, 4).

disponibilidad(pa5, lunes, 1). disponibilidad(pa5, lunes, 2).
disponibilidad(pa5, martes, 3). disponibilidad(pa5, jueves, 4).

% Solo 3 aulas para 5 profesores -> más conflicto
aula(aula1). aula(aula2). aula(aula3).
