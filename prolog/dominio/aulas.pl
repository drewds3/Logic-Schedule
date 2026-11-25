% -----------------------------------------------------------------------------
% El usuario elige entre 1 y 9 aulas.
% -----------------------------------------------------------------------------

% aula(+Id)
%   Id: identificador único del aula (átomo).
%   En esta versión hay hasta 9 aulas (a1..a9), sin restricciones de capacidad.
aula(a1).
aula(a2).
aula(a3).
aula(a4).
aula(a5).
aula(a6).
aula(a7).
aula(a8).
aula(a9).

% -----------------------------------------------------------------------------
% Ejemplos de consultas desde consola:
%
%   ?- aula(a1).
%   true.
%
%   ?- findall(A, aula(A), Aulas).
%   Aulas = [a1, a2, a3, a4, a5, a6, a7, a8, a9].
% -----------------------------------------------------------------------------
