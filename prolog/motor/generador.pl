% -----------------------------------------------------------------------------
% Motor de generación de horarios para Logic Schedule (fase 1).
%
% Utiliza backtracking nativo de Prolog para asignar a cada asignatura los
% bloques semanales que necesita, respetando:
%   1. Cada asignatura se asigna exactamente su frecuencia semanal.
%   2. Un profesor no da dos clases el mismo día y bloque.
%   3. Un aula no alberga dos clases el mismo día y bloque.
%   4. Solo se asigna en bloques donde el profesor tiene disponibilidad.
%   5. El profesor de una asignación es el profesor único de esa asignatura.
%
% No hay grupos ni cursos/años en esta versión. Dos asignaturas diferentes
% pueden compartir el mismo (día, bloque) si usan distinto profesor y distinto
% aula, lo cual es válido al no haber grupos de alumnos.
% -----------------------------------------------------------------------------

% Librería estándar de SWI-Prolog para manipular listas
:- use_module(library(lists)).

% Nota: Llamaremos slot a una frecuencia de asignatura a la cual se le podrá
% asignar un bloque, un día y un aula.

% generar_horario(-Asignaciones)
%   Genera una asignación completa de horarios.
%   Asignaciones: lista de términos asignar(Asignatura, Profesor, Aula, Dia, Bloque).
%   Devuelve false si no existe una solución válida con los datos cargados.
generar_horario(Asignaciones) :-
    findall(A, asignatura(A, _, _), Asignaturas),
    expandir_asignaturas(Asignaturas, Slots),
    asignar_slots(Slots, [], [], Asignaciones).

% expandir_asignaturas(+Asignaturas, -Slots)
%   Convierte la lista de asignaturas en una lista de slots a llenar.
%   Las asignaturas con frecuencia 3 se colocan primero (son más
%   exigentes en el backtracking), seguidas de las de frecuencia 2 y 1.
%   Cada asignatura se repite tantas veces como indique su frecuencia semanal.
expandir_asignaturas(Asignaturas, Slots) :-
    partition(frecuencia_tres, Asignaturas, Tres, Resto),
    expandir_lista(Tres, TresSlots),
    expandir_lista(Resto, RestoSlots),
    append(TresSlots, RestoSlots, Slots).

% frecuencia_tres(+Asignatura)
%   Cierto cuando la asignatura tiene frecuencia semanal 3 (la más exigente).
frecuencia_tres(A) :- asignatura(A, _, 3).

% expandir_lista(+ListaAsignaturas, -ListaSlots)
% Por cada asignatura crea una cantidad de slots igual a su frecuencia.
expandir_lista([], []).
expandir_lista([A|Resto], Slots) :-
    profesor(Profesor, A),                  % profesor único de la asignatura
    asignatura(A, _, Frecuencia),
    findall(slot(A, Profesor), between(1, Frecuencia, _), Repetidos),
    expandir_lista(Resto, RestoSlots),
    append(Repetidos, RestoSlots, Slots).

% asignar_slots(+Slots, +OcupadosProf, +OcupadosAula, -Asignaciones)
%   Asigna cada slot a un (dia, bloque, aula) válido, eligiendo el día y el
%   bloque de entre las opciones pre-calculadas del profesor.
asignar_slots([], _, _, []).
asignar_slots([slot(Asignatura, Profesor)|Resto], OcupProf, OcupAula,
              [asignar(Asignatura, Profesor, Aula, Dia, Bloque)|Res]) :-
    opciones_profesor(Profesor, Opciones),
    member(Dia-Bloque, Opciones),           % elige entre opciones válidas del profesor
    aula(Aula),                             % aula disponible
    \+ member(ocupado(Profesor, Dia, Bloque), OcupProf),
    \+ member(ocupado(Aula, Dia, Bloque), OcupAula),
    asignar_slots(Resto,
                  [ocupado(Profesor, Dia, Bloque)|OcupProf],
                  [ocupado(Aula, Dia, Bloque)|OcupAula],
                  Res).

% opciones_profesor(+Profesor, -Opciones)
%   Opciones: lista de Dia-Bloque donde el profesor puede dar clase.
%   Se calcula una vez y se reutiliza en cada paso del backtracking.
opciones_profesor(Profesor, Opciones) :-
    findall(Dia-Bloque,
            (dia(Dia), bloque(Bloque, _, _), disponibilidad(Profesor, Dia, Bloque)),
            Opciones).

% -----------------------------------------------------------------------------
% Ejemplo de consulta:
%
%   ?- [prolog/dominio/cargar_dominio].
%   ?- [prolog/motor/generador].
%   ?- generar_horario(H).
% -----------------------------------------------------------------------------
