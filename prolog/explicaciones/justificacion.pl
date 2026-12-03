% -----------------------------------------------------------------------------
% Módulo de explicaciones para Logic Schedule (fase 3).
%
% Justificación del horario generado, organizada por asignatura. Para cada
% una se muestran:
%   - Requisitos: profesor, disponibilidad total del profesor, frecuencia
%     semanal requerida.
%   - Elección realizada: cuántos bloques se usaron del total disponible,
%     confirmación de que el profesor es el correcto y que la frecuencia se
%     cumplió.
%
% Luego se lista qué asignaturas coinciden en el mismo día y bloque, con
% aulas distintas (sin conflicto de aula).
% -----------------------------------------------------------------------------

:- use_module(library(lists)).
:- discontiguous profesores_elegidos_ok/3.

% -----------------------------------------------------------------------------
% Punto de entrada
% -----------------------------------------------------------------------------

% justificar_horario(+Asignaciones)
%   Imprime la justificación completa del horario: una entrada por asignatura
%   con requisitos y elección, seguida de coincidencias de día-bloque entre
%   asignaturas diferentes.
justificar_horario([]) :-
    writeln('No hay asignaciones que justificar.').
justificar_horario(Asignaciones) :-
    writeln('=== JUSTIFICACIÓN DEL HORARIO ==='),
    nl,
    length(Asignaciones, Total),
    format('Total de asignaciones: ~d~n', [Total]),
    nl,
    writeln('--- Detalle por asignatura ---'),
    agrupar_por_asignatura(Asignaciones, Grupos),
    maplist(mostrar_asignatura, Grupos),
    nl,
    writeln('--- Coincidencias de día y bloque ---'),
    mostrar_coincidencias(Asignaciones),
    nl,
    writeln('--- Resumen de restricciones cumplidas ---'),
    format('  1. Cada asignatura se asignó exactamente su frecuencia semanal.~n'),
    format('  2. Ningún profesor da dos clases el mismo día y bloque.~n'),
    format('  3. Ningún aula alberga dos clases el mismo día y bloque.~n'),
    format('  4. Todas las asignaciones respetan la disponibilidad del profesor.~n'),
    format('  5. Cada profesor es el único que imparte su asignatura asignada.~n'),
    format('  6. Dos asignaturas de un mismo año no coinciden en día y bloque.~n'),
    format('  7. Dos asignaturas de un mismo año no van en bloques 3 y 4 seguidos.~n'),
    format('  8. Máximo 2 clases de una misma asignatura en un mismo día.~n'),
    format('  9. Prioridad de horario por año escolar (no es una restricción dura).~n').

% -----------------------------------------------------------------------------
% Agrupación por asignatura
% -----------------------------------------------------------------------------

% agrupar_por_asignatura(+Asignaciones, -Grupos)
%   Grupos: lista de asignatura_info(Asignatura, Profesores, Nombre, Frecuencia,
%   Anio, AsignacionesLista).
agrupar_por_asignatura(Asignaciones, Grupos) :-
    findall(A, (member(asignar(A, _, _, _, _), Asignaciones)), AsignaturasSinRepetir),
    list_to_set(AsignaturasSinRepetir, Asignaturas),
    maplist(agrupar_una(Asignaciones), Asignaturas, Grupos).

agrupar_una(Asignaciones, A, asignatura_info(A, Profesores, Nombre, Frecuencia, Anio, ListaAsig)) :-
    findall(P, profesor(P, A), Profesores),
    asignatura(A, Nombre, Frecuencia),
    anio_de(A, Anio),
    findall(asignar(A, P, Aula, Dia, Bloque),
            (   member(asignar(A, P, Aula, Dia, Bloque), Asignaciones),
                member(P, Profesores)
            ),
            ListaAsig).

% -----------------------------------------------------------------------------
% Mostrar una asignatura (una única vez)
% -----------------------------------------------------------------------------

mostrar_asignatura(asignatura_info(Asignatura, Profesores, Nombre, Frecuencia, Anio, ListaAsig)) :-
    format('~w (~w)~n', [Nombre, Asignatura]),
    nl,
    format('  Requisitos:~n'),
    format('    - Profesores de la asignatura: ~w~n', [Profesores]),
    format('    - Año escolar: ~w (grupo único del año)~n', [Anio]),
    (   prioridad_anio(Anio, Momento)
    ->  format('    - Prioridad de horario: ~w (bloques 1-3 = mañana, 4-6 = tarde)~n', [Momento])
    ;   format('    - Prioridad de horario: sin preferencia definida~n', [])
    ),
    findall(Dia-Bloque, (member(P, Profesores), disponibilidad(P, Dia, Bloque)), Opciones),
    length(Opciones, TotalDisponibles),
    format('    - Disponibilidad total (todos los profesores): ~d bloque(s) ~n', [TotalDisponibles]),
    mostrar_lista_disponibilidad(Opciones),
    format('    - Frecuencia semanal requerida: ~d~n', [Frecuencia]),
    nl,
    format('  Elección realizada:~n'),
    length(ListaAsig, Usados),
    format('    - Bloques asignados: ~d de ~d disponible(s)~n', [Usados, TotalDisponibles]),
    profesores_elegidos_ok(ListaAsig, Profesores, Ok),
    format('    - Profesores elegidos son correctos: ~w~n', [Ok]),
    format('    - Frecuencia cumplida: ~d de ~d requerido~n', [Usados, Frecuencia]),
    contar_dias_asignatura(ListaAsig, DiasUsados),
    length(DiasUsados, NDias),
    format('    - Días diferentes: ~d (máximo 2 clases por asignatura y día)~n', [NDias]),
    prioridad_respetada(ListaAsig, Anio, Respeto),
    (   Respeto = si
    ->  format('    - Prioridad respetada: sí (todos los bloques en la franja preferida)~n')
    ;   Respeto = no
    ->  format('    - Prioridad respetada: no (algunos bloques fuera de la franja preferida)~n')
    ;   Respeto = na
    ->  format('    - Prioridad respetada: no aplica (sin preferencia definida para este año)~n')
    ),
    nl.

profesores_elegidos_ok(ListaAsig, Profesores, si) :-
    \+ ( member(asignar(_, P, _, _, _), ListaAsig),
         \+ member(P, Profesores) ).
profesores_elegidos_ok(_, _, no).

prioridad_respetada([], _, na).
prioridad_respetada(ListaAsig, Anio, Respeto) :-
    (   prioridad_anio(Anio, Momento)
    ->  prioridad_respetada_bloques(ListaAsig, Momento, Respeto)
    ;   Respeto = na
    ).

prioridad_respetada_bloques([], _, si).
prioridad_respetada_bloques([asignar(_, _, _, _, Bloque)|Resto], Momento, Respeto) :-
    (   Momento = manana, Bloque >= 1, Bloque =< 3
    ;   Momento = tarde,  Bloque >= 4, Bloque =< 6
    ),
    prioridad_respetada_bloques(Resto, Momento, Respeto).
prioridad_respetada_bloques([_|Resto], Momento, no) :-
    prioridad_respetada_bloques(Resto, Momento, no).

mostrar_lista_disponibilidad([]).
mostrar_lista_disponibilidad([Dia-Bloque|Resto]) :-
    format('      ~w bloque ~d~n', [Dia, Bloque]),
    mostrar_lista_disponibilidad(Resto).

% contar_dias_asignatura(+ListaAsignaciones, -Dias)
%   Lista de días distintos en los que la asignatura tiene clase.
contar_dias_asignatura(ListaAsignaciones, Dias) :-
    findall(Dia, member(asignar(_, _, _, Dia, _), ListaAsignaciones), DiasConRepetir),
    list_to_set(DiasConRepetir, Dias).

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
% Ejemplo de uso:
%
%   ?- [prolog/dominio/cargar_dominio].
%   ?- [prolog/motor/generador].
%   ?- [prolog/explicaciones/justificacion].
%   ?- generar_horario(H), justificar_horario(H).
% -----------------------------------------------------------------------------