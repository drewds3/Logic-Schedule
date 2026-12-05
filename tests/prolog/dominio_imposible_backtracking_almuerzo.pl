% -----------------------------------------------------------------------------
% Dominio imposible por la restricción de almuerzo, con backtracking corto.
%
% Disponibilidad en un solo día (lunes) y cuatro bloques (3 y 4); se declaran
% tres días y cuatro bloques. Dos asignaturas del mismo año, frecuencia 1
% cada una, con un profesor disponible en ambos bloques.
%
% Pasa las dos podas estáticas:
%   - cada asignatura tiene 2 opciones >= frecuencia 1;
%   - el año necesita 2 slots y hay 2 celdas alcanzables.
%
% Pero el mismo año no puede usar los bloques 3 y 4 seguidos el mismo día,
% así que solo cabe una de las dos clases. El motor prueba A en 3 y B en 4,
% y luego A en 4 y B en 3; ambas ramas fallan y devuelve false.
% -----------------------------------------------------------------------------

dia(lunes). dia(martes). dia(miércoles).

bloque(2, "10:40", "12:00").
bloque(3, "12:05", "13:25").
bloque(4, "13:30", "14:50").
bloque(5, "14:55", "16:15").

asignatura(almuerzo_a, "A", 1).
asignatura(almuerzo_b, "B", 1).

anio_escolar(almuerzo_a, primero).
anio_escolar(almuerzo_b, primero).

prioridad_anio(primero, manana).

profesor(prof_a, almuerzo_a).
profesor(prof_b, almuerzo_b).

disponibilidad(prof_a, lunes, 3). disponibilidad(prof_a, lunes, 4).
disponibilidad(prof_b, lunes, 3). disponibilidad(prof_b, lunes, 4).

aula(a1).
