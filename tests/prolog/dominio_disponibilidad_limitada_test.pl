% -----------------------------------------------------------------------------
% Dominio con disponibilidad muy limitada: profesores con pocos bloques
% disponibles, obligando al motor a encajar piezas como un rompecabezas.
% Demuestra que el motor puede resolver asignaciones ajustadas.
% -----------------------------------------------------------------------------

dia(lunes). dia(martes). dia(miércoles). dia(jueves). dia(viernes).

bloque(1, "09:15", "10:35").
bloque(2, "10:40", "12:00").
bloque(3, "12:05", "13:25").
bloque(4, "13:30", "14:50").
bloque(5, "14:55", "16:15").
bloque(6, "16:20", "17:40").

asignatura(x1, "X 1", 2).
asignatura(x2, "X 2", 2).
asignatura(x3, "X 3", 1).

% Año escolar por asignatura
anio_escolar(x1, primero).
anio_escolar(x2, primero).
anio_escolar(x3, segundo).

profesor(px1, x1). profesor(px2, x2). profesor(px3, x3).

% px1 solo lunes 1 y martes 1 (2 bloques, necesita 2) -> obligado
disponibilidad(px1, lunes, 1).
disponibilidad(px1, martes, 1).

% px2 solo lunes 2 y miércoles 2 (2 bloques, necesita 2) -> obligado
disponibilidad(px2, lunes, 2).
disponibilidad(px2, miércoles, 2).

% px3 solo jueves 3 y viernes 4 (2 bloques, necesita 1) -> elige uno
disponibilidad(px3, jueves, 3).
disponibilidad(px3, viernes, 4).

aula(u1). aula(u2). aula(u3).
