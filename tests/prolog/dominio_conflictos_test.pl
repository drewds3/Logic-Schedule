% -----------------------------------------------------------------------------
% Dominio con conflictos: varios profesores comparten disponibilidad en los
% mismos bloques, obligando al motor a hacer backtracking intenso.
% Los profesores tienen disponibilidad tanto en mañana como en tarde para que
% el motor decida dónde colocar cada asignatura según la prioridad de su año.
% -----------------------------------------------------------------------------

dia(lunes). dia(martes). dia(miércoles). dia(jueves). dia(viernes).

bloque(1, "09:15", "10:35").
bloque(2, "10:40", "12:00").
bloque(3, "12:05", "13:25").
bloque(4, "13:30", "14:50").
bloque(5, "14:55", "16:15").
bloque(6, "16:20", "17:40").

asignatura(a1, "A 1", 2).
asignatura(a2, "A 2", 2).
asignatura(a3, "A 3", 2).
asignatura(a4, "A 4", 2).
asignatura(a5, "A 5", 2).

anio_escolar(a1, primero).
anio_escolar(a2, primero).
anio_escolar(a3, segundo).
anio_escolar(a4, segundo).
anio_escolar(a5, tercero).

prioridad_anio(primero, manana).
prioridad_anio(tercero, manana).
prioridad_anio(segundo, tarde).
prioridad_anio(cuarto, tarde).

profesor(pa1, a1). profesor(pa2, a2). profesor(pa3, a3).
profesor(pa4, a4). profesor(pa5, a5).

% Disponibilidad en mañana y tarde para todos los profesores
disponibilidad(pa1, lunes, 1). disponibilidad(pa1, lunes, 2). disponibilidad(pa1, lunes, 3).
disponibilidad(pa1, lunes, 4). disponibilidad(pa1, lunes, 5). disponibilidad(pa1, lunes, 6).
disponibilidad(pa1, martes, 1). disponibilidad(pa1, martes, 2). disponibilidad(pa1, martes, 3).
disponibilidad(pa1, miércoles, 4). disponibilidad(pa1, miércoles, 5). disponibilidad(pa1, miércoles, 6).

disponibilidad(pa2, lunes, 1). disponibilidad(pa2, lunes, 2). disponibilidad(pa2, lunes, 3).
disponibilidad(pa2, martes, 4). disponibilidad(pa2, martes, 5). disponibilidad(pa2, martes, 6).
disponibilidad(pa2, miércoles, 1). disponibilidad(pa2, miércoles, 2). disponibilidad(pa2, miércoles, 3).
disponibilidad(pa2, jueves, 4). disponibilidad(pa2, jueves, 5). disponibilidad(pa2, jueves, 6).

disponibilidad(pa3, lunes, 1). disponibilidad(pa3, lunes, 2). disponibilidad(pa3, lunes, 3).
disponibilidad(pa3, lunes, 4). disponibilidad(pa3, lunes, 5). disponibilidad(pa3, lunes, 6).
disponibilidad(pa3, martes, 1). disponibilidad(pa3, martes, 2). disponibilidad(pa3, martes, 3).
disponibilidad(pa3, miércoles, 4). disponibilidad(pa3, miércoles, 5). disponibilidad(pa3, miércoles, 6).

disponibilidad(pa4, lunes, 4). disponibilidad(pa4, lunes, 5). disponibilidad(pa4, lunes, 6).
disponibilidad(pa4, martes, 1). disponibilidad(pa4, martes, 2). disponibilidad(pa4, martes, 3).
disponibilidad(pa4, miércoles, 4). disponibilidad(pa4, miércoles, 5). disponibilidad(pa4, miércoles, 6).
disponibilidad(pa4, jueves, 1). disponibilidad(pa4, jueves, 2). disponibilidad(pa4, jueves, 3).

disponibilidad(pa5, lunes, 1). disponibilidad(pa5, lunes, 2). disponibilidad(pa5, lunes, 3).
disponibilidad(pa5, lunes, 4). disponibilidad(pa5, lunes, 5). disponibilidad(pa5, lunes, 6).
disponibilidad(pa5, martes, 1). disponibilidad(pa5, martes, 2). disponibilidad(pa5, martes, 3).
disponibilidad(pa5, miércoles, 4). disponibilidad(pa5, miércoles, 5). disponibilidad(pa5, miércoles, 6).

aula(aula1). aula(aula2). aula(aula3). aula(aula4).
