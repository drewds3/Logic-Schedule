% -----------------------------------------------------------------------------
% Motor de generación de horarios para Logic Schedule.
%
% Utiliza backtracking nativo de Prolog para asignar a cada asignatura los
% bloques semanales que necesita, respetando:
%   1. Cada asignatura se asigna exactamente su frecuencia semanal.
%   2. Un profesor no da dos clases el mismo día y bloque.
%   3. Un aula no alberga dos clases el mismo día y bloque.
%   4. Solo se asigna en bloques donde el profesor tiene disponibilidad.
%   5. El profesor de una asignación es uno de los profesores que imparten
%      esa asignatura (hasta 3 profesores por asignatura).
%   6. Dos asignaturas de un mismo año no coinciden en día y bloque.
%   7. Dos asignaturas de un mismo año no van en bloques 3 y 4 seguidos (horario de almuerzo).
%   8. Máximo 2 clases de una misma asignatura en un mismo día.
%
% Prioridad (no restricción):
%   - Años 1ro y 3ro: prefieren mañana (bloques 1-3).
%   - Años 2do y 4to: prefieren tarde (bloques 4-6).
%   Si no cabe, el motor genera el horario igual.
% -----------------------------------------------------------------------------

% Librería estándar de SWI-Prolog para manipular listas
:- use_module(library(lists)).

% Nota: Llamamos slot a una frecuencia de asignatura a la cual se le podrá
% asignar un bloque, un día, un profesor y un aula. 

% generar_horario(-Asignaciones)
%   Genera una asignación completa de horarios.
%   Asignaciones: lista de términos asignar(Asignatura, Profesor, Aula, Dia, Bloque).
%   Devuelve false si no existe una solución válida con los datos cargados.
generar_horario(Asignaciones) :-
    poda_disponibilidad_profesores,                      
    poda_capacidad_anio,
    findall(A, asignatura(A, _, _), Asignaturas),
    expandir_asignaturas(Asignaturas, Slots),
    asignar_slots(Slots, [], [], [], [], Asignaciones).

% poda_disponibilidad_profesores/0
%   Cada asignatura necesita al menos tantas ternas profesor-día-bloque como
%   indique su frecuencia. No comprueba conflictos entre asignaturas.
poda_disponibilidad_profesores :-
    findall(asig_freq(A, F), asignatura(A, _, F), AsigsFreqs),
    poda_disponibilidad_lista(AsigsFreqs).

poda_disponibilidad_lista([]).
poda_disponibilidad_lista([asig_freq(A, F)|Resto]) :-
    opciones_asignatura(A, Opciones),
    length(Opciones, Disponibles),
    Disponibles >= F,
    poda_disponibilidad_lista(Resto).

% opciones_asignatura(+Asignatura, -Opciones)
%   Todas las ternas Profesor-Día-Bloque que puede usar la asignatura.
%   La comparten las dos podas, opciones_slot/3 y la justificación.
opciones_asignatura(Asignatura, Opciones) :-
    findall(P-Dia-Bloque,
            (   profesor(P, Asignatura),
                disponibilidad(P, Dia, Bloque),
                dia(Dia),
                bloque(Bloque, _, _)
            ),
            Opciones).

% poda_capacidad_anio/0
%   Dos asignaturas del mismo año no pueden usar la misma celda (día, bloque),
%   así que todos sus slots deben caber en las celdas que pueden alcanzar
%   sus profesores. Falla antes del backtracking cuando no caben.
poda_capacidad_anio :-
    findall(Anio, (asignatura(A, _, _), anio_de(A, Anio)), Anios0),
    sort(Anios0, Anios),
    maplist(capacidad_anio, Anios).

capacidad_anio(Anio) :-
    findall(F, (asignatura(A, _, F), anio_de(A, Anio)), Frecuencias),
    sum_list(Frecuencias, Slots),
    findall(Dia-Bloque,
            (   asignatura(A, _, _),
                anio_de(A, Anio),
                opciones_asignatura(A, Opciones),
                member(_-Dia-Bloque, Opciones)
            ),
            Celdas0),
    sort(Celdas0, Celdas),
    length(Celdas, N),
    Slots =< N.

% expandir_asignaturas(+Asignaturas, -Slots)
%   Convierte la lista de asignaturas en una lista de slots a llenar.
%   Las asignaturas con frecuencia 3 se colocan primero, seguidas de las de
%   frecuencia 2 y luego las de 1. Cada asignatura se repite tantas veces 
%   como indique su frecuencia semanal.
expandir_asignaturas(Asignaturas, Slots) :-
    partition(frecuencia_tres, Asignaturas, Tres, Resto1),
    partition(frecuencia_dos, Resto1, Dos, Uno),
    expandir_lista(Tres, TresSlots),
    expandir_lista(Dos, DosSlots),
    expandir_lista(Uno, UnoSlots),
    append(TresSlots, DosSlots, Temp),
    append(Temp, UnoSlots, Slots).

% frecuencia_tres(+Asignatura)
%   Cierto cuando la asignatura tiene frecuencia semanal 3 (la más exigente).
frecuencia_tres(A) :- asignatura(A, _, 3).

% frecuencia_dos(+Asignatura)
%   Cierto cuando la asignatura tiene frecuencia semanal 2.
frecuencia_dos(A) :- asignatura(A, _, 2).

% expandir_lista(+ListaAsignaturas, -ListaSlots)
%   Por cada asignatura crea una cantidad de slots igual a su frecuencia.
expandir_lista([], []).
expandir_lista([A|Resto], Slots) :-
    asignatura(A, _, Frecuencia),
    findall(slot(A), between(1, Frecuencia, _), Repetidos),
    expandir_lista(Resto, RestoSlots),
    append(Repetidos, RestoSlots, Slots).

% asignar_slots(+Slots, +OcupadosProf, +OcupadosAula, +OcupadosAno,
%               +OcupadosAsigDia, -Asignaciones)
%   Asigna cada slot a un (profesor, dia, bloque, aula) válido.
asignar_slots([], _, _, _, _, []).
asignar_slots([slot(Asignatura)|Resto], OcupProf, OcupAula, OcupAno, OcupAsigDia,
              [asignar(Asignatura, Profesor, Aula, Dia, Bloque)|Res]) :-
    anio_de(Asignatura, Anio),
    opciones_slot(Asignatura, Anio, Opciones),
    member(Profesor-Dia-Bloque, Opciones),   % profesor, día y bloque válidos
    aula(Aula),
    \+ member(ocupado(Profesor, Dia, Bloque), OcupProf),
    \+ member(ocupado(Aula, Dia, Bloque), OcupAula),
    \+ member(ocupado_ano(Anio, Dia, Bloque), OcupAno), % mismo año, mismo día y bloque
    (   Bloque =:= 3                        % misma año no va en 3 y 4 seguidos
    ->  \+ member(ocupado_ano(Anio, Dia, 4), OcupAno)
    ;   Bloque =:= 4
    ->  \+ member(ocupado_ano(Anio, Dia, 3), OcupAno)
    ;   true
    ),
    % Máximo 2 clases de la misma asignatura en el mismo día
    findall(_, member(ocupado_asig(Asignatura, Dia), OcupAsigDia), Existentes),
    length(Existentes, N),
    N < 2,
    asignar_slots(Resto,
                  [ocupado(Profesor, Dia, Bloque)|OcupProf],
                  [ocupado(Aula, Dia, Bloque)|OcupAula],
                  [ocupado_ano(Anio, Dia, Bloque)|OcupAno],
                  [ocupado_asig(Asignatura, Dia)|OcupAsigDia],
                  Res).

% anio_de(+Asignatura, -Anio)
%   Año escolar de la asignatura. Si no hay hecho anio_escolar/2, la
%   asignatura es su propio "año" (id), de modo que no hay restricciones
%   de año entre asignaturas que no lo definan.
anio_de(Asignatura, Anio) :- anio_escolar(Asignatura, Anio).
anio_de(Asignatura, Asignatura) :- \+ anio_escolar(Asignatura, _).

% opciones_slot(+Asignatura, +Anio, -Opciones)
%   Opciones: lista de Profesor-Dia-Bloque válidas para la asignatura.
%   Primero las opciones en la franja preferida del año, luego el resto.
%   Se calcula una vez y se reutiliza en cada paso del backtracking.
opciones_slot(Asignatura, Anio, Opciones) :-
    opciones_asignatura(Asignatura, Todas),
    partition(opcion_preferida(Anio), Todas, Preferidas, Otras),
    append(Preferidas, Otras, Opciones).

opcion_preferida(Anio, _-Dia-Bloque) :-
    es_preferido(Anio, Dia, Bloque).

% es_preferido(+Anio, +Dia, +Bloque)
%   Cierto cuando el bloque es de la franja horaria preferida del año.
%   manana: bloques 1-3. tarde: bloques 4-6.
es_preferido(Anio, _Dia, Bloque) :-
    prioridad_anio(Anio, manana),
    Bloque >= 1, Bloque =< 3.
es_preferido(Anio, _Dia, Bloque) :-
    prioridad_anio(Anio, tarde),
    Bloque >= 4, Bloque =< 6.

% -----------------------------------------------------------------------------
% Ejemplo de uso desde consola SWI-Prolog:
%
%   ?- [prolog/dominio/cargar_dominio].
%   ?- [prolog/motor/generador].
%   ?- generar_horario(H).
% -----------------------------------------------------------------------------