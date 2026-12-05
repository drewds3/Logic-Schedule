% -----------------------------------------------------------------------------
% Pruebas unitarias del motor de generación de horarios.
%
% Modelo: para cada dominio de prueba se genera el horario UNA sola vez y se
% le aplican todas las comprobaciones sobre esos mismos datos. Luego se limpia
% y se repite con el siguiente dominio.
%
% Ejecución completa desde consola SWI-Prolog (desde la raíz del proyecto):
%
%   ?- [tests/prolog/test_generador].
%   ?- run_tests.
%
% O directamente:
%
%   swipl -q -f tests/prolog/test_generador.pl -g run_tests,halt.
%
% Ejecución de un solo dominio:
%
%   ?- run_tests_valido.
%   ?- run_tests_imposible.
%   ?- run_tests_imposible_capacidad.
%   ?- run_tests_imposible_almuerzo.
%   ?- run_tests_imposible_max_dia.
%   ?- run_tests_estres.
%   ?- run_tests_conflictos.
%   ?- run_tests_limitada.
%   ?- run_tests_prioridad.
%   ?- run_tests_veinticuatro.
% -----------------------------------------------------------------------------

:- use_module(library(plunit)).
:- use_module(library(lists)).

:- begin_tests(generador).

% limpiar_dominio/0
%   Borra todos los hechos de dominio cargados previamente para evitar que
%   se acumulen entre tests (consult añade, no reemplaza).
limpiar_dominio :-
    retractall(dia(_)),
    retractall(bloque(_,_,_)),
    retractall(asignatura(_,_,_)),
    retractall(profesor(_,_)),
    retractall(disponibilidad(_,_,_)),
    retractall(aula(_)),
    retractall(anio_escolar(_,_)),
    retractall(prioridad_anio(_,_)).

% setup_dominio(+Nombre)
%   Carga el dominio de prueba indicado y el motor.
%   Nombre: valido | imposible | imposible_capacidad | imposible_almuerzo
%           | imposible_max_dia | estres | conflictos | limitada | prioridad
%           | veinticuatro
setup_dominio(valido) :-
    limpiar_dominio,
    consult('tests/prolog/dominio_test.pl'),
    consult('prolog/motor/generador').
setup_dominio(imposible) :-
    limpiar_dominio,
    consult('tests/prolog/dominio_imposible_test.pl'),
    consult('prolog/motor/generador').
setup_dominio(imposible_capacidad) :-
    limpiar_dominio,
    consult('tests/prolog/dominio_imposible_capacidad.pl'),
    consult('prolog/motor/generador').
setup_dominio(imposible_almuerzo) :-
    limpiar_dominio,
    consult('tests/prolog/dominio_imposible_backtracking_almuerzo.pl'),
    consult('prolog/motor/generador').
setup_dominio(imposible_max_dia) :-
    limpiar_dominio,
    consult('tests/prolog/dominio_imposible_backtracking_max_dia.pl'),
    consult('prolog/motor/generador').
setup_dominio(estres) :-
    limpiar_dominio,
    consult('tests/prolog/dominio_estres_test.pl'),
    consult('prolog/motor/generador').
setup_dominio(conflictos) :-
    limpiar_dominio,
    consult('tests/prolog/dominio_conflictos_test.pl'),
    consult('prolog/motor/generador').
setup_dominio(limitada) :-
    limpiar_dominio,
    consult('tests/prolog/dominio_disponibilidad_limitada_test.pl'),
    consult('prolog/motor/generador').
setup_dominio(prioridad) :-
    limpiar_dominio,
    consult('tests/prolog/dominio_prioridad_test.pl'),
    consult('prolog/motor/generador').
setup_dominio(veinticuatro) :-
    limpiar_dominio,
    consult('tests/prolog/dominio_24_asignaturas_test.pl'),
    consult('prolog/motor/generador').

% Lista de dominios y qué esperan de cada uno
dominios_test([valido, imposible, imposible_capacidad, imposible_almuerzo,
               imposible_max_dia, estres, conflictos, limitada, prioridad,
               veinticuatro]).

dominio_espera_solucion(valido, true).
dominio_espera_solucion(imposible, false).
dominio_espera_solucion(imposible_capacidad, false).
dominio_espera_solucion(imposible_almuerzo, false).
dominio_espera_solucion(imposible_max_dia, false).
dominio_espera_solucion(estres, true).
dominio_espera_solucion(conflictos, true).
dominio_espera_solucion(limitada, true).
dominio_espera_solucion(prioridad, true).
dominio_espera_solucion(veinticuatro, true).

% probar_dominio(+Dominio)
%   Carga el dominio, genera el horario UNA vez (si se espera solución),
%   ejecuta todas las comprobaciones sobre esos mismos datos y termina.
%   Si el dominio no espera solución, verifica que generar_horario falle.
probar_dominio(Dominio) :-
    setup_dominio(Dominio),
    dominio_espera_solucion(Dominio, Espera),
    probar_dominio_esperado(Espera).

probar_dominio_esperado(true) :-
    once(generar_horario(Asignaciones)),
    ejecutar_todas_comprobaciones(Asignaciones).

probar_dominio_esperado(false) :-
    \+ once(generar_horario(_)).

% ejecutar_todas_comprobaciones(+Asignaciones)
%   Todas las propiedades sobre un mismo horario ya generado.
ejecutar_todas_comprobaciones(Asignaciones) :-
    \+ Asignaciones = [],
    comprobar_total_frecuencias(Asignaciones),
    comprobar_frecuencias_individuales(Asignaciones),
    comprobar_sin_conflicto_profesor(Asignaciones),
    comprobar_sin_conflicto_aula(Asignaciones),
    comprobar_disponibilidad_respetada(Asignaciones),
    comprobar_profesor_imparte_asignatura(Asignaciones),
    comprobar_mismo_ano_no_coincide(Asignaciones),
    comprobar_mismo_ano_no_3_4(Asignaciones),
    comprobar_maximo_2_por_dia(Asignaciones).

% --- comprobaciones individuales sobre el mismo Asignaciones ---

comprobar_total_frecuencias(Asignaciones) :-
    length(Asignaciones, Total),
    total_frecuencias_esperadas(Total).

total_frecuencias_esperadas(Total) :-
    findall(F, asignatura(_, _, F), Frecuencias),
    sum_list(Frecuencias, Total).

comprobar_frecuencias_individuales(Asignaciones) :-
    findall(A-F, asignatura(A, _, F), AsigsFreqs),
    maplist(comprobar_una_frecuencia(Asignaciones), AsigsFreqs).

comprobar_una_frecuencia(Asignaciones, A-F) :-
    contar_asignatura(A, Asignaciones, F).

contar_asignatura(Asignatura, Asignaciones, N) :-
    findall(_, member(asignar(Asignatura, _, _, _, _), Asignaciones), Lista),
    length(Lista, N).

comprobar_sin_conflicto_profesor(Asignaciones) :-
    \+ ( select(asignar(_, Prof, _, Dia, Bloque), Asignaciones, Resto),
         member(asignar(_, Prof, _, Dia, Bloque), Resto) ).

comprobar_sin_conflicto_aula(Asignaciones) :-
    \+ ( select(asignar(_, _, Aula, Dia, Bloque), Asignaciones, Resto),
         member(asignar(_, _, Aula, Dia, Bloque), Resto) ).

comprobar_disponibilidad_respetada(Asignaciones) :-
    once(maplist(respetar_disponibilidad, Asignaciones)).

respetar_disponibilidad(asignar(_, Prof, _, Dia, Bloque)) :-
    disponibilidad(Prof, Dia, Bloque).

comprobar_profesor_imparte_asignatura(Asignaciones) :-
    once(maplist(profesor_ok, Asignaciones)).

profesor_ok(asignar(Asig, Prof, _, _, _)) :-
    profesor(Prof, Asig).

comprobar_mismo_ano_no_coincide(Asignaciones) :-
    \+ ( select(asignar(A1, _, _, Dia, Bloque), Asignaciones, Resto),
         member(asignar(A2, _, _, Dia, Bloque), Resto),
         anio_escolar(A1, Anio),
         anio_escolar(A2, Anio),
         A1 \= A2 ).

comprobar_mismo_ano_no_3_4(Asignaciones) :-
    \+ ( member(asignar(A1, _, _, Dia, 3), Asignaciones),
         member(asignar(A2, _, _, Dia, 4), Asignaciones),
         anio_escolar(A1, Anio),
         anio_escolar(A2, Anio),
         A1 \= A2 ).

% Máximo 2 clases de una misma asignatura en el mismo día
comprobar_maximo_2_por_dia(Asignaciones) :-
    \+ ( member(asignar(A, _, _, Dia, _), Asignaciones),
         findall(_, member(asignar(A, _, _, Dia, _), Asignaciones), Lista),
         length(Lista, N),
         N > 2 ).

% Tests plunit: uno por dominio. Los que esperan solución generan un horario y
% le aplican todas las comprobaciones; los imposibles solo verifican que falle

test(dominio_valido_cumple_todo) :-
    probar_dominio(valido).

test(dominio_imposible_no_genera) :-
    probar_dominio(imposible).

test(dominio_imposible_capacidad_no_genera) :-
    probar_dominio(imposible_capacidad).

test(dominio_imposible_almuerzo_no_genera) :-
    probar_dominio(imposible_almuerzo).

test(dominio_imposible_max_dia_no_genera) :-
    probar_dominio(imposible_max_dia).

test(dominio_estres_cumple_todo) :-
    probar_dominio(estres).

test(dominio_conflictos_cumple_todo) :-
    probar_dominio(conflictos).

test(dominio_limitada_cumple_todo) :-
    probar_dominio(limitada).

test(dominio_prioridad_cumple_todo) :-
    probar_dominio(prioridad).

test(dominio_veinticuatro_cumple_todo) :-
    probar_dominio(veinticuatro).

% Test específico de prioridad por año escolar

test(prioridad_anio_respetada) :-
    setup_dominio(prioridad),
    once(generar_horario(Asignaciones)),
    comprobar_prioridad_anio(Asignaciones).

comprobar_prioridad_anio(Asignaciones) :-
    % La prioridad es una preferencia blanda: el motor prueba primero la
    % franja preferida pero no es necesaria para un resultado válido.
    maplist(comprobar_una_prioridad, Asignaciones).

comprobar_una_prioridad(asignar(A, _, _, _, Bloque)) :-
    anio_escolar(A, Anio),
    (   prioridad_anio(Anio, _)
    ->  once(es_preferido(Anio, _, Bloque))
    ;   true
    ).

% Ejecución por dominio: están dentro del bloque plunit, se llaman sueltos
% como plunit_generador:run_tests_Nombre

run_tests_valido :-
    probar_dominio(valido),
    writeln('run_tests_valido: OK').

run_tests_imposible :-
    probar_dominio(imposible),
    writeln('run_tests_imposible: OK').

run_tests_imposible_capacidad :-
    probar_dominio(imposible_capacidad),
    writeln('run_tests_imposible_capacidad: OK').

run_tests_imposible_almuerzo :-
    probar_dominio(imposible_almuerzo),
    writeln('run_tests_imposible_almuerzo: OK').

run_tests_imposible_max_dia :-
    probar_dominio(imposible_max_dia),
    writeln('run_tests_imposible_max_dia: OK').

run_tests_estres :-
    probar_dominio(estres),
    writeln('run_tests_estres: OK').

run_tests_conflictos :-
    probar_dominio(conflictos),
    writeln('run_tests_conflictos: OK').

run_tests_limitada :-
    probar_dominio(limitada),
    writeln('run_tests_limitada: OK').

run_tests_prioridad :-
    setup_dominio(prioridad),
    once(generar_horario(Asignaciones)),
    comprobar_prioridad_anio(Asignaciones),
    writeln('run_tests_prioridad: OK').

run_tests_veinticuatro :-
    time(probar_dominio(veinticuatro)),
    writeln('run_tests_veinticuatro: OK').

:- end_tests(generador).
