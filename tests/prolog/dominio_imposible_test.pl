% -----------------------------------------------------------------------------
% Hechos de dominio para tests (caso imposible).
%
% matematicas tiene frecuencia 3 y solo un profesor (prof1) con disponibilidad
% en 2 bloques (lunes 1 y lunes 2). No puede dar 3 clases y el motor no debe
% encontrar solución. Los demás profesores tienen disponibilidad en mañana y
% tarde para que el motor decida según la prioridad.
% -----------------------------------------------------------------------------

dia(lunes). dia(martes). dia(miércoles). dia(jueves). dia(viernes).

bloque(1, "09:15", "10:35").
bloque(2, "10:40", "12:00").
bloque(3, "12:05", "13:25").
bloque(4, "13:30", "14:50").
bloque(5, "14:55", "16:15").
bloque(6, "16:20", "17:40").

asignatura(matematicas, "Matemáticas", 3).
asignatura(historia, "Historia", 2).
asignatura(fisica, "Física", 2).
asignatura(programacion, "Programación", 3).

anio_escolar(matematicas, primero).
anio_escolar(historia, segundo).
anio_escolar(fisica, tercero).
anio_escolar(programacion, cuarto).

prioridad_anio(primero, manana).
prioridad_anio(tercero, manana).
prioridad_anio(segundo, tarde).
prioridad_anio(cuarto, tarde).

profesor(prof1, matematicas).
profesor(prof2, historia).
profesor(prof3, fisica).
profesor(prof4, programacion).
profesor(prof5, programacion).

% prof1 solo tiene 2 bloques disponibles (insuficiente para frecuencia 3)
disponibilidad(prof1, lunes, 1).
disponibilidad(prof1, lunes, 2).

disponibilidad(prof2, lunes, 1). disponibilidad(prof2, lunes, 2). disponibilidad(prof2, lunes, 3).
disponibilidad(prof2, lunes, 4). disponibilidad(prof2, lunes, 5). disponibilidad(prof2, lunes, 6).
disponibilidad(prof2, martes, 1). disponibilidad(prof2, martes, 2). disponibilidad(prof2, martes, 3).
disponibilidad(prof2, martes, 4). disponibilidad(prof2, martes, 5). disponibilidad(prof2, martes, 6).

disponibilidad(prof3, lunes, 4). disponibilidad(prof3, lunes, 5). disponibilidad(prof3, lunes, 6).
disponibilidad(prof3, martes, 1). disponibilidad(prof3, martes, 2). disponibilidad(prof3, martes, 3).
disponibilidad(prof3, miércoles, 4). disponibilidad(prof3, miércoles, 5). disponibilidad(prof3, miércoles, 6).
disponibilidad(prof3, jueves, 1). disponibilidad(prof3, jueves, 2). disponibilidad(prof3, jueves, 3).

disponibilidad(prof4, lunes, 4). disponibilidad(prof4, lunes, 5). disponibilidad(prof4, lunes, 6).
disponibilidad(prof4, martes, 4). disponibilidad(prof4, martes, 5). disponibilidad(prof4, martes, 6).
disponibilidad(prof4, miércoles, 1). disponibilidad(prof4, miércoles, 2). disponibilidad(prof4, miércoles, 3).
disponibilidad(prof4, jueves, 4). disponibilidad(prof4, jueves, 5). disponibilidad(prof4, jueves, 6).

disponibilidad(prof5, lunes, 4). disponibilidad(prof5, lunes, 5). disponibilidad(prof5, lunes, 6).
disponibilidad(prof5, martes, 1). disponibilidad(prof5, martes, 2). disponibilidad(prof5, martes, 3).
disponibilidad(prof5, miércoles, 4). disponibilidad(prof5, miércoles, 5). disponibilidad(prof5, miércoles, 6).
disponibilidad(prof5, jueves, 1). disponibilidad(prof5, jueves, 2). disponibilidad(prof5, jueves, 3).

aula(a1). aula(a2). aula(a3). aula(a4). aula(a5).
aula(a6). aula(a7). aula(a8). aula(a9).
