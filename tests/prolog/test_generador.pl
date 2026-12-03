% -----------------------------------------------------------------------------
% Pruebas unitarias del motor de generación de horarios.
%
% Ejecución desde consola SWI-Prolog (desde la raíz del proyecto):
%
%   ?- [tests/prolog/test_generador].
%   ?- run_tests.
%
% O directamente:
%
%   swipl -q -f tests/prolog/test_generador.pl -g run_tests,halt.
% -----------------------------------------------------------------------------

:- use_module(library(plunit)).
:- use_module(library(lists)).

:- begin_tests(generador).

% -----------------------------------------------------------------------------
% limpiar_dominio/0
%   Borra todos los hechos de dominio cargados previamente para evitar que
%   se acumulen entre tests (consult añade, no reemplaza).
% -----------------------------------------------------------------------------
limpiar_dominio :-
    retractall(dia(_)),
    retractall(bloque(_,_,_)),
    retractall(asignatura(_,_,_)),
    retractall(profesor(_,_)),
    retractall(disponibilidad(_,_,_)),
    retractall(aula(_)),
    retractall(anio_escolar(_,_)).

% -------------------------------------------------------------------------
% Setup: caso válido
% -------------------------------------------------------------------------
setup_valido :-
    limpiar_dominio,
    consult('tests/prolog/dominio_test.pl'),
    consult('prolog/motor/generador').

% -------------------------------------------------------------------------
% Setup: caso imposible (disponibilidad insuficiente)
% -------------------------------------------------------------------------
setup_imposible :-
    limpiar_dominio,
    consult('tests/prolog/dominio_imposible_test.pl'),
    consult('prolog/motor/generador').

% -------------------------------------------------------------------------
% Tests
% -------------------------------------------------------------------------

% 1. Con datos válidos se genera un horario no vacío
test(horario_se_genera_con_datos_validos, [setup(setup_valido)]) :-
    once(generar_horario(Asignaciones)),
    \+ Asignaciones = [].

% 2. El total de asignaciones coincide con la suma de frecuencias
test(total_asignaciones_coincide_con_frecuencias, [setup(setup_valido)]) :-
    once(generar_horario(Asignaciones)),
    length(Asignaciones, Total),
    Total =:= 10.

% 3. Cada asignatura aparece exactamente su frecuencia semanal
test(cada_asignatura_aparece_su_frecuencia, [setup(setup_valido)]) :-
    once(generar_horario(Asignaciones)),
    contar_asignatura(matematicas, Asignaciones, 3),
    contar_asignatura(historia, Asignaciones, 2),
    contar_asignatura(fisica, Asignaciones, 2),
    contar_asignatura(programacion, Asignaciones, 3).

contar_asignatura(Asignatura, Asignaciones, N) :-
    findall(_, member(asignar(Asignatura, _, _, _, _), Asignaciones), Lista),
    length(Lista, N).

% 4. Un profesor no tiene dos clases el mismo día y bloque
test(profesor_no_conflicto_mismo_dia_bloque, [setup(setup_valido)]) :-
    once(generar_horario(Asignaciones)),
    \+ ( select(asignar(_, Prof, _, Dia, Bloque), Asignaciones, Resto),
         member(asignar(_, Prof, _, Dia, Bloque), Resto) ).

% 5. Un aula no alberga dos clases el mismo día y bloque
test(aula_no_conflicto_mismo_dia_bloque, [setup(setup_valido)]) :-
    once(generar_horario(Asignaciones)),
    \+ ( select(asignar(_, _, Aula, Dia, Bloque), Asignaciones, Resto),
         member(asignar(_, _, Aula, Dia, Bloque), Resto) ).

% 6. Todas las asignaciones respetan la disponibilidad del profesor
test(todas_respetan_disponibilidad, [setup(setup_valido)]) :-
    once(generar_horario(Asignaciones)),
    maplist(respetar_disponibilidad, Asignaciones).

respetar_disponibilidad(asignar(_, Prof, _, Dia, Bloque)) :-
    disponibilidad(Prof, Dia, Bloque).

% 7. El profesor asignado es siempre el que imparte esa asignatura
test(profesor_corresponde_a_asignatura, [setup(setup_valido)]) :-
    once(generar_horario(Asignaciones)),
    maplist(profesor_ok, Asignaciones).

profesor_ok(asignar(Asig, Prof, _, _, _)) :-
    profesor(Prof, Asig).

% 8. Si un profesor no tiene disponibilidad suficiente, no hay solución
test(sin_solucion_cuando_disponibilidad_insuficiente, [setup(setup_imposible)]) :-
    \+ once(generar_horario(_)).

% -------------------------------------------------------------------------
% Setup: dominio de estrés (12 asignaturas)
% -------------------------------------------------------------------------
setup_estres :-
    limpiar_dominio,
    consult('tests/prolog/dominio_estres_test.pl'),
    consult('prolog/motor/generador').

% -------------------------------------------------------------------------
% Setup: dominio con conflictos (mucha competencia por bloques)
% -------------------------------------------------------------------------
setup_conflictos :-
    limpiar_dominio,
    consult('tests/prolog/dominio_conflictos_test.pl'),
    consult('prolog/motor/generador').

% -------------------------------------------------------------------------
% Setup: dominio con disponibilidad muy limitada
% -------------------------------------------------------------------------
setup_limitada :-
    limpiar_dominio,
    consult('tests/prolog/dominio_disponibilidad_limitada_test.pl'),
    consult('prolog/motor/generador').

% 9. Estrés: se genera horario con 12 asignaturas (25 bloques totales)
test(estres_12_asignaturas, [setup(setup_estres)]) :-
    once(generar_horario(Asignaciones)),
    length(Asignaciones, Total),
    Total =:= 25.

% 10. Estrés: cada asignatura aparece su frecuencia
test(estres_frecuencias_correctas, [setup(setup_estres)]) :-
    once(generar_horario(Asignaciones)),
    contar_asignatura(asig1, Asignaciones, 3),
    contar_asignatura(asig2, Asignaciones, 3),
    contar_asignatura(asig5, Asignaciones, 1),
    contar_asignatura(asig10, Asignaciones, 3),
    contar_asignatura(asig11, Asignaciones, 1).

% 11. Conflictos: se genera horario aunque muchos profesores comparten bloques
test(conflictos_se_genera, [setup(setup_conflictos)]) :-
    once(generar_horario(Asignaciones)),
    length(Asignaciones, Total),
    Total =:= 10.

% 12. Conflictos: ninguna colisión de profesor o aula
test(conflictos_sin_colisiones, [setup(setup_conflictos)]) :-
    once(generar_horario(Asignaciones)),
    \+ ( select(asignar(_, Prof, _, Dia, Bloque), Asignaciones, Resto),
         member(asignar(_, Prof, _, Dia, Bloque), Resto) ),
    \+ ( select(asignar(_, _, Aula, Dia, Bloque), Asignaciones, Resto),
         member(asignar(_, _, Aula, Dia, Bloque), Resto) ).

% 13. Disponibilidad limitada: se genera horario ajustado
test(disponibilidad_limitada_se_genera, [setup(setup_limitada)]) :-
    once(generar_horario(Asignaciones)),
    length(Asignaciones, Total),
    Total =:= 5.

% 14. Disponibilidad limitada: cada asignatura usa solo bloques disponibles
test(disponibilidad_limitada_respeta_disponibilidad, [setup(setup_limitada)]) :-
    once(generar_horario(Asignaciones)),
    maplist(respetar_disponibilidad, Asignaciones).

% 15. Dos asignaturas del mismo año no coinciden en día y bloque
test(mismo_ano_no_coincide_dia_bloque, [setup(setup_valido)]) :-
    once(generar_horario(Asignaciones)),
    \+ ( select(asignar(A1, _, _, Dia, Bloque), Asignaciones, Resto),
         member(asignar(A2, _, _, Dia, Bloque), Resto),
         anio_escolar(A1, Anio),
         anio_escolar(A2, Anio),
         A1 \= A2 ).

% 16. Dos asignaturas del mismo año no van en bloques 3 y 4 seguidos mismo día
test(mismo_ano_no_bloques_3_4_seguidos, [setup(setup_valido)]) :-
    once(generar_horario(Asignaciones)),
    \+ ( member(asignar(A1, _, _, Dia, 3), Asignaciones),
         member(asignar(A2, _, _, Dia, 4), Asignaciones),
         anio_escolar(A1, Anio),
         anio_escolar(A2, Anio),
         A1 \= A2 ).

:- end_tests(generador).
