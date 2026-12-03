% -----------------------------------------------------------------------------
% El usuario de la app introduce entre 1 y 24 asignaturas. Para cada una
% elige una frecuencia semanal de 1 a 3 (cuántas veces se da por semana)
% y el año escolar al que pertenece.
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
asignatura(biologia, "Biología", 2).
asignatura(quimica, "Química", 1).

% anio_escolar(+Asignatura, +Anio)
%   Asignatura: id de la asignatura (debe existir en asignatura/3).
%   Anio: año escolar al que pertenece la asignatura (átomo, ej. primero,
%   segundo). De momento hay un solo grupo por año escolar.
anio_escolar(matematicas, primero).
anio_escolar(historia, primero).
anio_escolar(biologia, primero).
anio_escolar(fisica, segundo).
anio_escolar(programacion, segundo).
anio_escolar(quimica, segundo).

% -----------------------------------------------------------------------------
% Ejemplos de consultas desde consola:
%
%   ?- asignatura(matematicas, Nombre, Frecuencia).
%   Nombre = "Matemáticas", Frecuencia = 3.
%
%   ?- anio_escolar(matematicas, Anio).
%   Anio = primero.
%
%   ?- asignatura(Id, _, F), F = 3.
%   Id = matematicas ;
%   Id = programacion.
% -----------------------------------------------------------------------------
