% -----------------------------------------------------------------------------
% Dominio dedicado a probar la prioridad por año escolar.
%
% Los profesores tienen disponibilidad tanto en mañana (bloques 1-3) como en
% tarde (bloques 4-6). La prioridad solo es un orden de preferencia: el motor
% decide dónde colocar cada asignatura, probando primero los bloques preferidos
% del año. Si no cabe, coloca en el otro momento.
% -----------------------------------------------------------------------------

dia(lunes). dia(martes). dia(miércoles). dia(jueves). dia(viernes).

bloque(1, "09:15", "10:35").
bloque(2, "10:40", "12:00").
bloque(3, "12:05", "13:25").
bloque(4, "13:30", "14:50").
bloque(5, "14:55", "16:15").
bloque(6, "16:20", "17:40").

asignatura(asig1ro, "1ro A", 1).
asignatura(asig2do, "2do A", 1).
asignatura(asig3ro, "3ro A", 1).
asignatura(asig4to, "4to A", 1).

anio_escolar(asig1ro, primero).
anio_escolar(asig2do, segundo).
anio_escolar(asig3ro, tercero).
anio_escolar(asig4to, cuarto).

prioridad_anio(primero, manana).
prioridad_anio(tercero, manana).
prioridad_anio(segundo, tarde).
prioridad_anio(cuarto, tarde).

profesor(p1ro, asig1ro).
profesor(p2do, asig2do).
profesor(p3ro, asig3ro).
profesor(p4to, asig4to).

% Disponibilidad en TODOS los bloques (mañana y tarde) para que el motor decida
disponibilidad(p1ro, lunes, 1). disponibilidad(p1ro, lunes, 2). disponibilidad(p1ro, lunes, 3).
disponibilidad(p1ro, lunes, 4). disponibilidad(p1ro, lunes, 5). disponibilidad(p1ro, lunes, 6).
disponibilidad(p1ro, martes, 1). disponibilidad(p1ro, martes, 2). disponibilidad(p1ro, martes, 3).
disponibilidad(p1ro, martes, 4). disponibilidad(p1ro, martes, 5). disponibilidad(p1ro, martes, 6).

disponibilidad(p2do, lunes, 1). disponibilidad(p2do, lunes, 2). disponibilidad(p2do, lunes, 3).
disponibilidad(p2do, lunes, 4). disponibilidad(p2do, lunes, 5). disponibilidad(p2do, lunes, 6).
disponibilidad(p2do, martes, 1). disponibilidad(p2do, martes, 2). disponibilidad(p2do, martes, 3).
disponibilidad(p2do, martes, 4). disponibilidad(p2do, martes, 5). disponibilidad(p2do, martes, 6).

disponibilidad(p3ro, lunes, 1). disponibilidad(p3ro, lunes, 2). disponibilidad(p3ro, lunes, 3).
disponibilidad(p3ro, lunes, 4). disponibilidad(p3ro, lunes, 5). disponibilidad(p3ro, lunes, 6).
disponibilidad(p3ro, martes, 1). disponibilidad(p3ro, martes, 2). disponibilidad(p3ro, martes, 3).
disponibilidad(p3ro, martes, 4). disponibilidad(p3ro, martes, 5). disponibilidad(p3ro, martes, 6).

disponibilidad(p4to, lunes, 1). disponibilidad(p4to, lunes, 2). disponibilidad(p4to, lunes, 3).
disponibilidad(p4to, lunes, 4). disponibilidad(p4to, lunes, 5). disponibilidad(p4to, lunes, 6).
disponibilidad(p4to, martes, 1). disponibilidad(p4to, martes, 2). disponibilidad(p4to, martes, 3).
disponibilidad(p4to, martes, 4). disponibilidad(p4to, martes, 5). disponibilidad(p4to, martes, 6).

aula(a1). aula(a2).
