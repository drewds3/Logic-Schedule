% -----------------------------------------------------------------------------
% Días: de lunes a viernes
% Bloques horarios: 6 bloques de 80 minutos con 5 minutos de descanso
% entre ellos, desde las 09:15 hasta las 17:40.
%   Bloque 1: 09:15 - 10:35
%   Bloque 2: 10:40 - 12:00
%   Bloque 3: 12:05 - 13:25
%   Bloque 4: 13:30 - 14:50
%   Bloque 5: 14:55 - 16:15
%   Bloque 6: 16:20 - 17:40
%
% Horario de almuerzo: se modela como restricción de año escolar: dos
% asignaturas de un mismo año no van en bloques 3 y 4 seguidos el mismo día.
%
% Nota: No se consideran exámenes, días festivos ni eventos.
% -----------------------------------------------------------------------------

% dia(+Dia)
dia(lunes).
dia(martes).
dia(miércoles).
dia(jueves).
dia(viernes).

% bloque(+Id, +HoraInicio, +HoraFin)
%   Id: número de bloque (1..6).
%   HoraInicio: hora de inicio como cadena "HH:MM".
%   HoraFin: hora de fin como cadena "HH:MM".
bloque(1, "09:15", "10:35").
bloque(2, "10:40", "12:00").
bloque(3, "12:05", "13:25").
bloque(4, "13:30", "14:50").
bloque(5, "14:55", "16:15").
bloque(6, "16:20", "17:40").

% -----------------------------------------------------------------------------
% Ejemplos de consultas desde consola (SWI-Prolog):
%
%   ?- dia(lunes).
%   true.
%
%   ?- bloque(3, Inicio, Fin).
%   Inicio = "12:05", Fin = "13:25".
% -----------------------------------------------------------------------------
