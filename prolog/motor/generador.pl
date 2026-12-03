% -----------------------------------------------------------------------------
% Motor de generación de horarios para Logic Schedule (fase 3).
%
% Utiliza backtracking nativo de Prolog para asignar a cada asignatura los
% bloques semanales que necesita, respetando:
%   1. Cada asignatura se asigna exactamente su frecuencia semanal.
%   2. Un profesor no da dos clases el mismo día y bloque.
%   3. Un aula no alberga dos clases el mismo día y bloque.
%   4. Solo se asigna en bloques donde el profesor tiene disponibilidad.
%   5. El profesor de una asignación es el profesor único de esa asignatura.
%   6. Dos asignaturas de un mismo año no coincidan en día y bloque.
%   7. Dos asignaturas de un mismo año no van en bloques 3 y 4 seguidos.
%
% Solo hay un único grupo por año escolar en esta versión. Por tanto, dos 
% asignaturas diferentes pueden compartir el mismo (día, bloque) si usan 
% distinto profesor, distinto aula y pertenecen a años distintos.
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
    validar_viabilidad,                      % poda previa (falla rápido si imposible)
    findall(A, asignatura(A, _, _), Asignaturas),
    expandir_asignaturas(Asignaturas, Slots),
    asignar_slots(Slots, [], [], [], Asignaciones).

% Versión que devuelve solo la primera solución (útil para tests rápidos)
generar_horario_rapido(Asignaciones) :-
    once(generar_horario(Asignaciones)).

% validar_viabilidad/0
%   Falla inmediatamente si algún profesor no tiene suficientes bloques
%   disponibles para cubrir la frecuencia de su asignatura.
validar_viabilidad :-
    findall(asig_prof_freq(A, P, F),
            (asignatura(A, _, F), profesor(P, A)),
            AsigsProfesores),
    validar_lista(AsigsProfesores).

validar_lista([]).
validar_lista([asig_prof_freq(_A, P, F)|Resto]) :-
    opciones_profesor(P, Opciones),
    length(Opciones, Disponibles),
    Disponibles >= F,
    validar_lista(Resto).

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
    profesor(Profesor, A),
    asignatura(A, _, Frecuencia),
    findall(slot(A, Profesor), between(1, Frecuencia, _), Repetidos),
    expandir_lista(Resto, RestoSlots),
    append(Repetidos, RestoSlots, Slots).

% asignar_slots(+Slots, +OcupadosProf, +OcupadosAula, +OcupAno, -Asignaciones)
%   Asigna cada slot a un (dia, bloque, aula) válido, eligiendo el día y el
%   bloque de entre las opciones pre-calculadas del profesor.
asignar_slots([], _, _, _, []).
asignar_slots([slot(Asignatura, Profesor)|Resto], OcupProf, OcupAula, OcupAno,
              [asignar(Asignatura, Profesor, Aula, Dia, Bloque)|Res]) :-
    anio_de(Asignatura, Anio),
    opciones_profesor(Profesor, Opciones),
    member(Dia-Bloque, Opciones),           % solo bloques válidos del profesor
    aula(Aula),
    dia(Dia),                               % valida que el día exista
    bloque(Bloque, _, _),                   % valida que el bloque exista
    \+ member(ocupado(Profesor, Dia, Bloque), OcupProf),
    \+ member(ocupado(Aula, Dia, Bloque), OcupAula),
    \+ member(ocupado_ano(Anio, Dia, Bloque), OcupAno), % mismo año, mismo día y bloque
    (   Bloque =:= 3                        % misma año no va en 3 y 4 seguidos
    ->  \+ member(ocupado_ano(Anio, Dia, 4), OcupAno)
    ;   Bloque =:= 4
    ->  \+ member(ocupado_ano(Anio, Dia, 3), OcupAno)
    ;   true
    ),
    asignar_slots(Resto,
                  [ocupado(Profesor, Dia, Bloque)|OcupProf],
                  [ocupado(Aula, Dia, Bloque)|OcupAula],
                  [ocupado_ano(Anio, Dia, Bloque)|OcupAno],
                  Res).

% anio_de(+Asignatura, -Anio)
%   Año escolar de la asignatura. Si no hay hecho anio_escolar/2, la
%   asignatura es su propio "año" (id), de modo que no hay restricciones
%   de año entre asignaturas que no lo definan.
anio_de(Asignatura, Anio) :- anio_escolar(Asignatura, Anio).
anio_de(Asignatura, Asignatura) :- \+ anio_escolar(Asignatura, _).

% opciones_profesor(+Profesor, -Opciones)
%   Opciones: lista de Dia-Bloque donde el profesor puede dar clase.
%   Se calcula una vez y se reutiliza en cada paso del backtracking.
opciones_profesor(Profesor, Opciones) :-
    findall(Dia-Bloque, disponibilidad(Profesor, Dia, Bloque), Opciones).

% -----------------------------------------------------------------------------
% Ejemplo de uso desde consola SWI-Prolog:
%
%   ?- [prolog/dominio/cargar_dominio].
%   ?- [prolog/motor/generador].
%   ?- generar_horario_rapido(H). % generar horario (una sola solución)
%   ?- generar_horario(H).        % generar horario (explora todas las soluciones)
% -----------------------------------------------------------------------------