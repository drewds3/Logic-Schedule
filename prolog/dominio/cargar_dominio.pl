% -----------------------------------------------------------------------------
% Carga todos los módulos de dominio del proyecto Logic Schedule.
%
% Uso desde consola SWI-Prolog, ejecutando desde la raíz del proyecto:
%
%   ?- [prolog/dominio/cargar_dominio].
%
% Tras cargar, están disponibles los predicados:
%   dia/1, bloque/3, asignatura/3, profesor/2, disponibilidad/3, aula/1,
%   anio_escolar/2, prioridad_anio/2.
%
% Las rutas son relativas al directorio de trabajo (raíz del repositorio).
% -----------------------------------------------------------------------------

:- consult(prolog/dominio/calendario).
:- consult(prolog/dominio/asignaturas).
:- consult(prolog/dominio/profesores).
:- consult(prolog/dominio/aulas).

% -----------------------------------------------------------------------------
% Ejemplo de uso completo:
%
%   ?- [prolog/dominio/cargar_dominio].
%   ?- dia(lunes), bloque(1, I, F), asignatura(matematicas, N, Frecuencia).
% -----------------------------------------------------------------------------
