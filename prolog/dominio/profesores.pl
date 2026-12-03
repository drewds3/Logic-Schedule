% -----------------------------------------------------------------------------
% Reglas de esta versión:
%   - Cada profesor imparte una única asignatura.
%   - Una asignatura puede ser impartida por hasta 3 profesores.
%   - Un profesor puede tener disponibilidad restringida en días y bloques.
%   - Una asignatura solo puede asignarse a uno de los profesores que la imparten.
% -----------------------------------------------------------------------------

% profesor(+Id, +Asignatura)
%   Id: identificador único del profesor (átomo).
%   Asignatura: id de la asignatura que imparte (debe existir en asignaturas.pl).
%   Una asignatura puede tener hasta 3 profesores.
profesor(prof1, matematicas).
profesor(prof7, matematicas).
profesor(prof2, historia).
profesor(prof8, historia).
profesor(prof3, fisica).
profesor(prof9, fisica).
profesor(prof4, programacion).
profesor(prof10, programacion).
profesor(prof5, biologia).
profesor(prof6, quimica).
profesor(prof11, literatura).
profesor(prof12, geografia).

% disponibilidad(+Profesor, +Dia, +Bloque)
%   Profesor: id del profesor.
%   Dia: día lectivo (debe estar en dia/1).
%   Bloque: número de bloque (1..6, debe estar en bloque/3).
%   Indica que el profesor PUEDE dar clase en ese día y bloque.
%
%   Disponibilidad tanto en mañana como en tarde para que el motor aplique la
%     prioridad por año escolar como orden de preferencia, no como restricción.

% matematicas (primero, manana)
disponibilidad(prof1, lunes, 1). disponibilidad(prof1, lunes, 2). disponibilidad(prof1, lunes, 3).
disponibilidad(prof1, lunes, 4). disponibilidad(prof1, lunes, 5). disponibilidad(prof1, lunes, 6).
disponibilidad(prof1, martes, 1). disponibilidad(prof1, martes, 2). disponibilidad(prof1, martes, 3).
disponibilidad(prof1, martes, 4). disponibilidad(prof1, martes, 5). disponibilidad(prof1, martes, 6).
disponibilidad(prof1, miércoles, 1). disponibilidad(prof1, miércoles, 2). disponibilidad(prof1, miércoles, 3).
disponibilidad(prof1, miércoles, 4). disponibilidad(prof1, miércoles, 5). disponibilidad(prof1, miércoles, 6).

disponibilidad(prof7, lunes, 1). disponibilidad(prof7, lunes, 2). disponibilidad(prof7, lunes, 3).
disponibilidad(prof7, martes, 4). disponibilidad(prof7, martes, 5). disponibilidad(prof7, martes, 6).
disponibilidad(prof7, miércoles, 1). disponibilidad(prof7, miércoles, 2). disponibilidad(prof7, miércoles, 3).
disponibilidad(prof7, jueves, 4). disponibilidad(prof7, jueves, 5). disponibilidad(prof7, jueves, 6).

% historia (segundo, tarde)
disponibilidad(prof2, lunes, 1). disponibilidad(prof2, lunes, 2). disponibilidad(prof2, lunes, 3).
disponibilidad(prof2, lunes, 4). disponibilidad(prof2, lunes, 5). disponibilidad(prof2, lunes, 6).
disponibilidad(prof2, martes, 1). disponibilidad(prof2, martes, 2). disponibilidad(prof2, martes, 3).
disponibilidad(prof2, martes, 4). disponibilidad(prof2, martes, 5). disponibilidad(prof2, martes, 6).

disponibilidad(prof8, lunes, 4). disponibilidad(prof8, lunes, 5). disponibilidad(prof8, lunes, 6).
disponibilidad(prof8, martes, 1). disponibilidad(prof8, martes, 2). disponibilidad(prof8, martes, 3).
disponibilidad(prof8, miércoles, 4). disponibilidad(prof8, miércoles, 5). disponibilidad(prof8, miércoles, 6).
disponibilidad(prof8, jueves, 1). disponibilidad(prof8, jueves, 2). disponibilidad(prof8, jueves, 3).

% fisica (tercero, manana)
disponibilidad(prof3, lunes, 1). disponibilidad(prof3, lunes, 2). disponibilidad(prof3, lunes, 3).
disponibilidad(prof3, lunes, 4). disponibilidad(prof3, lunes, 5). disponibilidad(prof3, lunes, 6).
disponibilidad(prof3, martes, 1). disponibilidad(prof3, martes, 2). disponibilidad(prof3, martes, 3).
disponibilidad(prof3, miércoles, 4). disponibilidad(prof3, miércoles, 5). disponibilidad(prof3, miércoles, 6).

disponibilidad(prof9, lunes, 1). disponibilidad(prof9, lunes, 2). disponibilidad(prof9, lunes, 3).
disponibilidad(prof9, martes, 4). disponibilidad(prof9, martes, 5). disponibilidad(prof9, martes, 6).
disponibilidad(prof9, miércoles, 1). disponibilidad(prof9, miércoles, 2). disponibilidad(prof9, miércoles, 3).
disponibilidad(prof9, jueves, 4). disponibilidad(prof9, jueves, 5). disponibilidad(prof9, jueves, 6).

% programacion (cuarto, tarde)
disponibilidad(prof4, lunes, 1). disponibilidad(prof4, lunes, 2). disponibilidad(prof4, lunes, 3).
disponibilidad(prof4, lunes, 4). disponibilidad(prof4, lunes, 5). disponibilidad(prof4, lunes, 6).
disponibilidad(prof4, martes, 1). disponibilidad(prof4, martes, 2). disponibilidad(prof4, martes, 3).
disponibilidad(prof4, miércoles, 4). disponibilidad(prof4, miércoles, 5). disponibilidad(prof4, miércoles, 6).

disponibilidad(prof10, lunes, 4). disponibilidad(prof10, lunes, 5). disponibilidad(prof10, lunes, 6).
disponibilidad(prof10, martes, 1). disponibilidad(prof10, martes, 2). disponibilidad(prof10, martes, 3).
disponibilidad(prof10, miércoles, 4). disponibilidad(prof10, miércoles, 5). disponibilidad(prof10, miércoles, 6).
disponibilidad(prof10, jueves, 1). disponibilidad(prof10, jueves, 2). disponibilidad(prof10, jueves, 3).

% biologia (primero, manana)
disponibilidad(prof5, lunes, 1). disponibilidad(prof5, lunes, 2). disponibilidad(prof5, lunes, 3).
disponibilidad(prof5, martes, 1). disponibilidad(prof5, martes, 2). disponibilidad(prof5, martes, 3).
disponibilidad(prof5, miércoles, 4). disponibilidad(prof5, miércoles, 5). disponibilidad(prof5, miércoles, 6).
disponibilidad(prof5, jueves, 1). disponibilidad(prof5, jueves, 2). disponibilidad(prof5, jueves, 3).

% quimica (segundo, tarde)
disponibilidad(prof6, lunes, 1). disponibilidad(prof6, lunes, 2). disponibilidad(prof6, lunes, 3).
disponibilidad(prof6, lunes, 4). disponibilidad(prof6, lunes, 5). disponibilidad(prof6, lunes, 6).
disponibilidad(prof6, martes, 4). disponibilidad(prof6, martes, 5). disponibilidad(prof6, martes, 6).
disponibilidad(prof6, miércoles, 1). disponibilidad(prof6, miércoles, 2). disponibilidad(prof6, miércoles, 3).

% literatura (tercero, manana)
disponibilidad(prof11, lunes, 1). disponibilidad(prof11, lunes, 2). disponibilidad(prof11, lunes, 3).
disponibilidad(prof11, martes, 4). disponibilidad(prof11, martes, 5). disponibilidad(prof11, martes, 6).
disponibilidad(prof11, miércoles, 1). disponibilidad(prof11, miércoles, 2). disponibilidad(prof11, miércoles, 3).
disponibilidad(prof11, jueves, 4). disponibilidad(prof11, jueves, 5). disponibilidad(prof11, jueves, 6).

% geografia (cuarto, tarde)
disponibilidad(prof12, lunes, 4). disponibilidad(prof12, lunes, 5). disponibilidad(prof12, lunes, 6).
disponibilidad(prof12, martes, 1). disponibilidad(prof12, martes, 2). disponibilidad(prof12, martes, 3).
disponibilidad(prof12, miércoles, 4). disponibilidad(prof12, miércoles, 5). disponibilidad(prof12, miércoles, 6).
disponibilidad(prof12, jueves, 1). disponibilidad(prof12, jueves, 2). disponibilidad(prof12, jueves, 3).

% -----------------------------------------------------------------------------
% Ejemplos de consultas desde consola:
%
%   ?- profesor(prof1, Asignatura).
%   Asignatura = matematicas.
%
%   ?- disponibilidad(prof1, lunes, B).
%   B = 1 ;
%   B = 2 ;
%   B = 3 ;
%   B = 4 ;
%   B = 5 ;
%   B = 6 ;
%   false.
% -----------------------------------------------------------------------------
