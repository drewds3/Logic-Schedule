% -----------------------------------------------------------------------------
% El usuario de la app introduce entre 1 y 24 asignaturas. Para cada una
% elige una frecuencia semanal de 1 a 3 (cuántas veces se da por semana).
% -----------------------------------------------------------------------------

% asignatura(+Id, +Nombre, +FrecuenciaSemanal)
%   Id: identificador único de la asignatura (átomo).
%   Nombre: nombre legible de la asignatura (cadena).
%   FrecuenciaSemanal: número entero entre 1 y 3, indica cuántos bloques
%   por semana necesita esta asignatura.
%
% Hechos de ejemplo (plantilla). Se han de reemplazar por los datos que
% introduzca el usuario desde la aplicación.
asignatura(matematicas, "Matemáticas", 3).
asignatura(historia, "Historia", 2).
asignatura(fisica, "Física", 2).
asignatura(programacion, "Programación", 3).

% -----------------------------------------------------------------------------
% Ejemplos de consultas desde consola:
%
%   ?- asignatura(matematicas, Nombre, Frecuencia).
%   Nombre = "Matemáticas", Frecuencia = 3.
%
%   ?- asignatura(Id, _, F), F = 3.
%   Id = matematicas ;
%   Id = programacion.
% -----------------------------------------------------------------------------
