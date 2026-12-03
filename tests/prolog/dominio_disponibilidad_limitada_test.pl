% -----------------------------------------------------------------------------
% Dominio con disponibilidad muy limitada: profesores con pocos bloques
% disponibles, obligando al motor a encajar piezas como un rompecabezas.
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

asignatura(x1, "X 1", 2).
asignatura(x2, "X 2", 2).
asignatura(x3, "X 3", 1).

anio_escolar(x1, primero).
anio_escolar(x2, segundo).
anio_escolar(x3, tercero).

prioridad_anio(primero, manana).
prioridad_anio(tercero, manana).
prioridad_anio(segundo, tarde).

profesor(px1, x1). profesor(px2, x2). profesor(px3, x3).

% px1: disponibilidad en mañana y tarde (bloques 1, 4)
disponibilidad(px1, lunes, 1).
disponibilidad(px1, martes, 4).

% px2: disponibilidad en mañana y tarde (bloques 2, 5)
disponibilidad(px2, lunes, 2).
disponibilidad(px2, miércoles, 5).

% px3: disponibilidad en mañana y tarde (bloques 3, 4)
disponibilidad(px3, jueves, 3).
disponibilidad(px3, viernes, 4).

aula(u1). aula(u2). aula(u3).
