% -----------------------------------------------------------------------------
% Reglas de esta versión:
%   - Cada profesor imparte una única asignatura (relación 1:1).
%   - Un profesor puede tener disponibilidad restringida en días y bloques.
%   - Una asignatura solo puede asignarse al profesor que la imparte.
% -----------------------------------------------------------------------------

% profesor(+Id, +Asignatura)
%   Id: identificador único del profesor (átomo).
%   Asignatura: id de la asignatura que imparte (debe existir en asignaturas.pl).
%   Relación 1:1 en esta versión.
profesor(prof1, matematicas).
profesor(prof2, historia).
profesor(prof3, fisica).
profesor(prof4, programacion).
profesor(prof5, biologia).
profesor(prof6, quimica).

% disponibilidad(+Profesor, +Dia, +Bloque)
%   Profesor: id del profesor.
%   Dia: día lectivo (debe estar en dia/1).
%   Bloque: número de bloque (1..6, debe estar en bloque/3).
%   Indica que el profesor PUEDE dar clase en ese día y bloque.
%   Si no existe un hecho para un (profesor, día, bloque), se entiende que
%   el profesor NO está disponible en ese momento.
%
% Hechos de ejemplo (plantilla).

% Primero (prof1, prof2, prof5) comparten disponibilidad en bloques 1-3
disponibilidad(prof1, lunes, 1). disponibilidad(prof1, lunes, 2). disponibilidad(prof1, lunes, 3).
disponibilidad(prof1, martes, 1). disponibilidad(prof1, martes, 2). disponibilidad(prof1, martes, 3).
disponibilidad(prof1, miércoles, 1). disponibilidad(prof1, miércoles, 2). disponibilidad(prof1, miércoles, 3).

disponibilidad(prof2, lunes, 1). disponibilidad(prof2, lunes, 2).
disponibilidad(prof2, martes, 1). disponibilidad(prof2, martes, 2).
disponibilidad(prof2, miércoles, 1). disponibilidad(prof2, miércoles, 2).

disponibilidad(prof5, lunes, 1). disponibilidad(prof5, lunes, 2).
disponibilidad(prof5, martes, 1). disponibilidad(prof5, martes, 2).
disponibilidad(prof5, miércoles, 1). disponibilidad(prof5, miércoles, 2).

% Segundo (prof3, prof4, prof6) comparten disponibilidad en bloques 4-6
disponibilidad(prof3, lunes, 4). disponibilidad(prof3, lunes, 5). disponibilidad(prof3, lunes, 6).
disponibilidad(prof3, martes, 4). disponibilidad(prof3, martes, 5). disponibilidad(prof3, martes, 6).
disponibilidad(prof3, miércoles, 4). disponibilidad(prof3, miércoles, 5). disponibilidad(prof3, miércoles, 6).

disponibilidad(prof4, lunes, 4). disponibilidad(prof4, lunes, 5). disponibilidad(prof4, lunes, 6).
disponibilidad(prof4, martes, 4). disponibilidad(prof4, martes, 5). disponibilidad(prof4, martes, 6).
disponibilidad(prof4, miércoles, 4). disponibilidad(prof4, miércoles, 5). disponibilidad(prof4, miércoles, 6).

disponibilidad(prof6, lunes, 4). disponibilidad(prof6, lunes, 5).
disponibilidad(prof6, martes, 4). disponibilidad(prof6, martes, 5).
disponibilidad(prof6, miércoles, 4). disponibilidad(prof6, miércoles, 5).

% -----------------------------------------------------------------------------
% Ejemplos de consultas desde consola:
%
%   ?- profesor(prof1, Asignatura).
%   Asignatura = matematicas.
%
%   ?- disponibilidad(prof1, lunes, B).
%   B = 1 ;
%   B = 2 ;
%   false.
% -----------------------------------------------------------------------------
