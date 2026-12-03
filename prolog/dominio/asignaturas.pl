% -----------------------------------------------------------------------------
% El usuario de la app introduce entre 1 y 24 asignaturas. Para cada una
% elige una frecuencia semanal de 1 a 3 (cuántas veces se da por semana)
% y el año escolar al que pertenece (hasta 4to).
% -----------------------------------------------------------------------------

% asignatura(+Id, +Nombre, +FrecuenciaSemanal)
%   Id: identificador único de la asignatura (átomo).
%   Nombre: nombre legible de la asignatura (cadena).
%   FrecuenciaSemanal: número entero entre 1 y 3, indica cuántos bloques
%   por semana necesita esta asignatura.
%
% Hechos de ejemplo (plantilla).
asignatura(matematicas, "Matemáticas", 3).
asignatura(historia, "Historia", 2).
asignatura(fisica, "Física", 2).
asignatura(programacion, "Programación", 3).
asignatura(biologia, "Biología", 2).
asignatura(quimica, "Química", 1).
asignatura(literatura, "Literatura", 1).
asignatura(geografia, "Geografía", 2).

% anio_escolar(+Asignatura, +Anio)
%   Asignatura: id de la asignatura (debe existir en asignatura/3).
%   Anio: año escolar al que pertenece la asignatura (átomo, ej. primero,
%   segundo, tercero, cuarto). De momento hay un solo grupo por año escolar.
anio_escolar(matematicas, primero).
anio_escolar(historia, segundo).
anio_escolar(fisica, tercero).
anio_escolar(programacion, cuarto).
anio_escolar(biologia, primero).
anio_escolar(quimica, segundo).
anio_escolar(literatura, tercero).
anio_escolar(geografia, cuarto).

% prioridad_anio(+Anio, +Momento)
%   Indica la preferencia de horario del año escolar. No es una restricción
%   dura: si no cabe, el motor genera el horario igual. Es solo un orden de
%   preferencia para el backtracking.
%   Momento: manana (bloques 1-3) o tarde (bloques 4-6).
prioridad_anio(primero, manana).
prioridad_anio(tercero, manana).
prioridad_anio(segundo, tarde).
prioridad_anio(cuarto, tarde).

% -----------------------------------------------------------------------------
% Ejemplos de consultas desde consola:
%
%   ?- asignatura(matematicas, Nombre, Frecuencia).
%   Nombre = "Matemáticas", Frecuencia = 3.
%
%   ?- anio_escolar(matematicas, Anio).
%   Anio = primero.
%
%   ?- prioridad_anio(primero, Momento).
%   Momento = manana.
%
%   ?- asignatura(Id, _, F), F = 3.
%   Id = matematicas ;
%   Id = programacion.
% -----------------------------------------------------------------------------
