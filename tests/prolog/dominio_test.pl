% -----------------------------------------------------------------------------
% Hechos de dominio para los tests del generador (caso válido).
% Subconjunto inspirado en los datos de ejemplo de prolog/dominio/: cuatro
% asignaturas y profesores renombrados.
% Los profesores tienen disponibilidad tanto en mañana (bloques 1-3) como en
% tarde (bloques 4-6) para que el motor decida dónde colocar cada asignatura
% según la prioridad de su año escolar.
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
profesor(prof2, matematicas).
profesor(prof3, historia).
profesor(prof4, historia).
profesor(prof5, fisica).
profesor(prof6, programacion).
profesor(prof7, programacion).

% Disponibilidad en mañana y tarde para todos los profesores
disponibilidad(prof1, lunes, 1). disponibilidad(prof1, lunes, 2). disponibilidad(prof1, lunes, 3).
disponibilidad(prof1, lunes, 4). disponibilidad(prof1, lunes, 5). disponibilidad(prof1, lunes, 6).
disponibilidad(prof1, martes, 1). disponibilidad(prof1, martes, 2). disponibilidad(prof1, martes, 3).
disponibilidad(prof1, martes, 4). disponibilidad(prof1, martes, 5). disponibilidad(prof1, martes, 6).
disponibilidad(prof1, miércoles, 1). disponibilidad(prof1, miércoles, 2). disponibilidad(prof1, miércoles, 3).
disponibilidad(prof1, miércoles, 4). disponibilidad(prof1, miércoles, 5). disponibilidad(prof1, miércoles, 6).

disponibilidad(prof2, lunes, 1). disponibilidad(prof2, lunes, 2). disponibilidad(prof2, lunes, 3).
disponibilidad(prof2, martes, 4). disponibilidad(prof2, martes, 5). disponibilidad(prof2, martes, 6).
disponibilidad(prof2, miércoles, 1). disponibilidad(prof2, miércoles, 2). disponibilidad(prof2, miércoles, 3).
disponibilidad(prof2, jueves, 4). disponibilidad(prof2, jueves, 5). disponibilidad(prof2, jueves, 6).

disponibilidad(prof3, lunes, 4). disponibilidad(prof3, lunes, 5). disponibilidad(prof3, lunes, 6).
disponibilidad(prof3, martes, 1). disponibilidad(prof3, martes, 2). disponibilidad(prof3, martes, 3).
disponibilidad(prof3, miércoles, 4). disponibilidad(prof3, miércoles, 5). disponibilidad(prof3, miércoles, 6).
disponibilidad(prof3, jueves, 1). disponibilidad(prof3, jueves, 2). disponibilidad(prof3, jueves, 3).

disponibilidad(prof4, lunes, 4). disponibilidad(prof4, lunes, 5). disponibilidad(prof4, lunes, 6).
disponibilidad(prof4, martes, 4). disponibilidad(prof4, martes, 5). disponibilidad(prof4, martes, 6).
disponibilidad(prof4, miércoles, 1). disponibilidad(prof4, miércoles, 2). disponibilidad(prof4, miércoles, 3).
disponibilidad(prof4, jueves, 4). disponibilidad(prof4, jueves, 5). disponibilidad(prof4, jueves, 6).

disponibilidad(prof5, lunes, 1). disponibilidad(prof5, lunes, 2). disponibilidad(prof5, lunes, 3).
disponibilidad(prof5, lunes, 4). disponibilidad(prof5, lunes, 5). disponibilidad(prof5, lunes, 6).
disponibilidad(prof5, martes, 1). disponibilidad(prof5, martes, 2). disponibilidad(prof5, martes, 3).
disponibilidad(prof5, miércoles, 4). disponibilidad(prof5, miércoles, 5). disponibilidad(prof5, miércoles, 6).

disponibilidad(prof6, lunes, 4). disponibilidad(prof6, lunes, 5). disponibilidad(prof6, lunes, 6).
disponibilidad(prof6, martes, 1). disponibilidad(prof6, martes, 2). disponibilidad(prof6, martes, 3).
disponibilidad(prof6, miércoles, 4). disponibilidad(prof6, miércoles, 5). disponibilidad(prof6, miércoles, 6).
disponibilidad(prof6, jueves, 1). disponibilidad(prof6, jueves, 2). disponibilidad(prof6, jueves, 3).
disponibilidad(prof6, viernes, 4). disponibilidad(prof6, viernes, 5). disponibilidad(prof6, viernes, 6).

disponibilidad(prof7, lunes, 4). disponibilidad(prof7, lunes, 5). disponibilidad(prof7, lunes, 6).
disponibilidad(prof7, martes, 1). disponibilidad(prof7, martes, 2). disponibilidad(prof7, martes, 3).
disponibilidad(prof7, miércoles, 4). disponibilidad(prof7, miércoles, 5). disponibilidad(prof7, miércoles, 6).
disponibilidad(prof7, jueves, 4). disponibilidad(prof7, jueves, 5). disponibilidad(prof7, jueves, 6).
disponibilidad(prof7, viernes, 1). disponibilidad(prof7, viernes, 2). disponibilidad(prof7, viernes, 3).

aula(a1). aula(a2). aula(a3). aula(a4). aula(a5).
aula(a6). aula(a7). aula(a8). aula(a9).
