% -----------------------------------------------------------------------------
% Módulo de explicaciones para Logic Schedule
%
% Justifica la distribución del horario: una línea por clase con el motivo de
% su colocación (franja preferida del año y si fue el primer hueco libre en el
% momento de asignarla). Cierra con un resumen calculado sobre el horario y
% las coincidencias de día y bloque.
%
% Requiere cargar antes prolog/motor/generador.pl: usa es_preferido/3,
% opciones_slot/3 y anio_de/2.
% -----------------------------------------------------------------------------

:- use_module(library(lists)).

% -----------------------------------------------------------------------------
% Punto de entrada
% -----------------------------------------------------------------------------

% justificar_horario(+Asignaciones)
%   Imprime la justificación de cada clase y un resumen verificado.
justificar_horario([]) :-
    !,
    writeln('No hay asignaciones que justificar.').
justificar_horario(Asignaciones) :-
    writeln('=== JUSTIFICACIÓN DEL HORARIO ==='),
    nl,
    agrupar_por_asignatura(Asignaciones, Grupos),
    maplist(mostrar_grupo(Asignaciones), Grupos),
    nl,
    writeln('--- Coincidencias de día y bloque ---'),
    mostrar_coincidencias(Asignaciones),
    nl,
    mostrar_resumen(Asignaciones).

% -----------------------------------------------------------------------------
% Detalle por asignatura
% -----------------------------------------------------------------------------

% agrupar_por_asignatura(+Asignaciones, -Grupos)
%   Grupos: lista de asignatura_info(Asignatura, Profesores, Nombre, Frecuencia,
%   Anio, AsignacionesLista).
agrupar_por_asignatura(Asignaciones, Grupos) :-
    findall(A, member(asignar(A, _, _, _, _), Asignaciones), SinRepetir),
    list_to_set(SinRepetir, Asignaturas),
    maplist(agrupar_una(Asignaciones), Asignaturas, Grupos).

agrupar_una(Asignaciones, A,
            asignatura_info(A, Profesores, Nombre, Frecuencia, Anio, ListaAsig)) :-
    findall(P, profesor(P, A), Profesores),
    asignatura(A, Nombre, Frecuencia),
    anio_de(A, Anio),
    findall(asignar(A, P, Aula, Dia, Bloque),
            (   member(asignar(A, P, Aula, Dia, Bloque), Asignaciones),
                member(P, Profesores)
            ),
            ListaAsig).

% mostrar_grupo(+Asignaciones, +Grupo)
mostrar_grupo(Asignaciones,
              asignatura_info(A, Profesores, Nombre, Frecuencia, Anio, ListaAsig)) :-
    length(ListaAsig, Usados),
    (   prioridad_anio(Anio, Momento)
    ->  format('~w (~w) — ~w, preferencia ~w, frecuencia ~d/~d~n',
               [Nombre, A, Anio, Momento, Usados, Frecuencia])
    ;   format('~w (~w) — ~w, sin preferencia, frecuencia ~d/~d~n',
               [Nombre, A, Anio, Usados, Frecuencia])
    ),
    format('  Profesores posibles: ~w~n', [Profesores]),
    forall(member(Asig, ListaAsig), mostrar_clase(Asignaciones, Nombre, Asig)),
    nl.

% mostrar_clase(+Asignaciones, +Nombre, +Asig)
mostrar_clase(Asignaciones, Nombre, asignar(A, Profesor, Aula, Dia, Bloque)) :-
    bloque(Bloque, Inicio, Fin),
    Asig = asignar(A, Profesor, Aula, Dia, Bloque),
    prefijo_hasta(Asignaciones, Asig, Prefijo),
    razon_clase(Prefijo, Asig, Razon),
    format('  ~w | ~w | ~w | ~w bloque ~d (~a - ~a) | ~w~n',
           [Nombre, Profesor, Aula, Dia, Bloque, Inicio, Fin, Razon]).

% prefijo_hasta(+Asignaciones, +Asig, -Prefijo)
%   La lista de salida está en orden de asignación: Prefijo son las clases
%   que ya estaban puestas cuando se asignó Asig.
prefijo_hasta([X|_], X, []) :- !.
prefijo_hasta([Y|Ys], X, [Y|Ps]) :- prefijo_hasta(Ys, X, Ps).

% razon_clase(+Prefijo, +Asig, -Razon)
%   La franja se decide con es_preferido/3, la única definición de la regla.
razon_clase(Prefijo, asignar(A, _, _, Dia, Bloque), Razon) :-
    once(anio_de(A, Anio)),
    (   prioridad_anio(Anio, Momento)
    ->  (   es_preferido(Anio, Dia, Bloque)
        ->  Zona = preferida
        ;   Zona = alternativa
        )
    ;   Momento = sin_preferencia,
        Zona = sin_preferencia
    ),
    (   primer_hueco(Prefijo, A, Anio, Dia, Bloque)
    ->  Orden = 'primer hueco libre'
    ;   Orden = 'hueco posterior'
    ),
    format(atom(Razon), '~w ~w, ~w', [Momento, Zona, Orden]).

% primer_hueco(+Prefijo, +Asignatura, +Anio, +Dia, +Bloque)
%   Cierto si la celda era la primera opción libre al asignarla. La comparación
%   va fuera de once/1: dentro siempre encontraría la propia celda y daría sí.
primer_hueco(Prefijo, Asignatura, Anio, Dia, Bloque) :-
    opciones_slot(Asignatura, Anio, Opciones),
    once(( member(P-D-B, Opciones),
           opcion_libre(Prefijo, Asignatura, Anio, P-D-B)
         )),
    D == Dia,
    B == Bloque.

opcion_libre(Prefijo, Asignatura, Anio, P-Dia-Bloque) :-
    \+ member(asignar(_, P, _, Dia, Bloque), Prefijo),
    \+ ocupada_anio(Prefijo, Anio, Dia, Bloque),
    (   Bloque =:= 3 -> \+ ocupada_anio(Prefijo, Anio, Dia, 4)
    ;   Bloque =:= 4 -> \+ ocupada_anio(Prefijo, Anio, Dia, 3)
    ;   true
    ),
    findall(_, member(asignar(Asignatura, _, _, Dia, _), Prefijo), L),
    length(L, N),
    N < 2,
    aula(Aula),
    \+ member(asignar(_, _, Aula, Dia, Bloque), Prefijo).

ocupada_anio(Asignaciones, Anio, Dia, Bloque) :-
    member(asignar(A, _, _, Dia, Bloque), Asignaciones),
    anio_de(A, Anio).

% -----------------------------------------------------------------------------
% Coincidencias de día y bloque entre asignaturas diferentes
% -----------------------------------------------------------------------------

mostrar_coincidencias(Asignaciones) :-
    findall((A1-A2-Dia-Bloque),
            ( member(asignar(A1, _, Aula1, Dia, Bloque), Asignaciones),
              member(asignar(A2, _, Aula2, Dia, Bloque), Asignaciones),
              A1 @< A2,
              Aula1 \= Aula2 ),
            Coincidencias),
    (   Coincidencias = []
    ->  writeln('  No hay asignaturas que coincidan en el mismo día y bloque.')
    ;   mostrar_lista_coincidencias(Coincidencias, Asignaciones)
    ).

mostrar_lista_coincidencias([], _).
mostrar_lista_coincidencias([(A1-A2-Dia-Bloque)|Resto], Asignaciones) :-
    mostrar_una_coincidencia(A1, A2, Dia, Bloque, Asignaciones),
    mostrar_lista_coincidencias(Resto, Asignaciones).

mostrar_una_coincidencia(A1, A2, Dia, Bloque, Asignaciones) :-
    asignatura(A1, N1, _),
    asignatura(A2, N2, _),
    member(asignar(A1, _, Aula1, Dia, Bloque), Asignaciones),
    member(asignar(A2, _, Aula2, Dia, Bloque), Asignaciones),
    format('  ~w (~w) y ~w (~w) comparten ~w bloque ~d: ~w en ~w, ~w en ~w.~n',
           [N1, A1, N2, A2, Dia, Bloque, N1, Aula1, N2, Aula2]).

% -----------------------------------------------------------------------------
% Resumen calculado sobre el horario
% -----------------------------------------------------------------------------

mostrar_resumen(Asignaciones) :-
    writeln('--- Resumen (calculado sobre el horario) ---'),
    findall(A-F, asignatura(A, _, F), Asigs),
    findall(A,
            (   member(A-F, Asigs),
                findall(_, member(asignar(A, _, _, _, _), Asignaciones), L),
                length(L, F)
            ),
            Cumplidas),
    length(Asigs, NA),
    length(Cumplidas, NC),
    format('  Frecuencias cumplidas: ~d de ~d asignaturas~n', [NC, NA]),
    estado('Conflicto de profesor',
           ( select(asignar(_, P, _, D, B), Asignaciones, R),
             member(asignar(_, P, _, D, B), R) )),
    estado('Conflicto de aula',
           ( select(asignar(_, _, Aula, D, B), Asignaciones, R),
             member(asignar(_, _, Aula, D, B), R) )),
    estado('Conflicto de año',
           ( select(asignar(A1, _, _, D, B), Asignaciones, R),
             member(asignar(A2, _, _, D, B), R),
             anio_de(A1, Anio1), anio_de(A2, Anio2),
             Anio1 == Anio2, A1 \= A2 )),
    estado('Almuerzo (3 y 4 del mismo año)',
           ( member(asignar(A1, _, _, D, 3), Asignaciones),
             member(asignar(A2, _, _, D, 4), Asignaciones),
             anio_de(A1, Anio1), anio_de(A2, Anio2),
             Anio1 == Anio2, A1 \= A2 )),
    estado('Más de 2 clases de una asignatura en un día',
           ( member(asignar(A, _, _, D, _), Asignaciones),
             findall(_, member(asignar(A, _, _, D, _), Asignaciones), L),
             length(L, N), N > 2 )),
    findall(Bloque,
            ( member(asignar(A, _, _, _, Bloque), Asignaciones),
              anio_de(A, Anio),
              es_preferido(Anio, _, Bloque)
            ),
            Preferidos),
    length(Asignaciones, Total),
    length(Preferidos, NP),
    format('  Clases en franja preferida: ~d de ~d~n', [NP, Total]).

% estado(+Nombre, +Goal)
%   Imprime 'sí' si Goal tiene alguna solución, 'no' si no tiene ninguna.
estado(Nombre, Goal) :-
    (   call(Goal)
    ->  Valor = 'sí'
    ;   Valor = 'no'
    ),
    format('  ~w: ~w~n', [Nombre, Valor]).

% -----------------------------------------------------------------------------
% Ejemplo de uso:
%
%   ?- [prolog/dominio/cargar_dominio].
%   ?- [prolog/motor/generador].
%   ?- [prolog/explicaciones/justificacion].
%   ?- generar_horario(H), justificar_horario(H).
% ----------------------------------------------------------------------------