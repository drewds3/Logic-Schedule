% -----------------------------------------------------------------------------
% Dominio imposible por el máximo de 2 clases por asignatura y día.
%
% Disponibilidad en un solo día (lunes) y tres bloques (1-3); se declaran
% tres días y seis bloques. Una asignatura con frecuencia 3 y un profesor
% disponible en los tres bloques.
%
% Pasa las dos podas estáticas:
%   - 3 opciones >= frecuencia 3;
%   - el año necesita 3 slots y hay 3 celdas alcanzables.
%
% Pero las 3 clases tendrían que caer el mismo día y el límite es 2. El motor
% agota las combinaciones de los tres bloques y devuelve false.
% -----------------------------------------------------------------------------

dia(lunes). dia(martes). dia(miércoles).

bloque(1, "09:15", "10:35").
bloque(2, "10:40", "12:00").
bloque(3, "12:05", "13:25").
bloque(4, "13:30", "14:50").
bloque(5, "14:55", "16:15").
bloque(6, "16:20", "17:40").

asignatura(max_dia, "Máximo por día", 3).

anio_escolar(max_dia, primero).

prioridad_anio(primero, manana).

profesor(prof_max, max_dia).

disponibilidad(prof_max, lunes, 1).
disponibilidad(prof_max, lunes, 2).
disponibilidad(prof_max, lunes, 3).

aula(a1).
