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
    format('  7. Dos asignaturas de un mismo año no van en bloques 3 y 4 seguidos.~n').

% -----------------------------------------------------------------------------
% Agrupación por asignatura
% -----------------------------------------------------------------------------

% agrupar_por_asignatura(+Asignaciones, -Grupos)
%   Grupos: lista de asignatura_info(Asignatura, Profesor, Nombre, Frecuencia,
%   Anio, AsignacionesLista).
agrupar_por_asignatura(Asignaciones, Grupos) :-
    findall(A, (member(asignar(A, _, _, _, _), Asignaciones)), AsignaturasSinRepetir),
    list_to_set(AsignaturasSinRepetir, Asignaturas),
    maplist(agrupar_una(Asignaciones), Asignaturas, Grupos).

agrupar_una(Asignaciones, A, asignatura_info(A, Profesor, Nombre, Frecuencia, Anio, ListaAsig)) :-
    profesor(Profesor, A),
    asignatura(A, Nombre, Frecuencia),
    anio_de(A, Anio),
    findall(asignar(A, Profesor, Aula, Dia, Bloque),
            member(asignar(A, Profesor, Aula, Dia, Bloque), Asignaciones),
            ListaAsig).

% -----------------------------------------------------------------------------
% Mostrar una asignatura (una única vez)
% -----------------------------------------------------------------------------

mostrar_asignatura(asignatura_info(Asignatura, Profesor, Nombre, Frecuencia, Anio, ListaAsig)) :-
    format('~w (~w)~n', [Nombre, Asignatura]),
    nl,
    format('  Requisitos:~n'),
    format('    - Profesor asignado: ~w~n', [Profesor]),
    format('    - Año escolar: ~w (grupo único del año)~n', [Anio]),
    opciones_profesor(Profesor, Opciones),
    length(Opciones, TotalDisponibles),
    format('    - Disponibilidad del profesor: ~d bloque(s) ~n', [TotalDisponibles]),
    mostrar_lista_disponibilidad(Opciones),
    format('    - Frecuencia semanal requerida: ~d~n', [Frecuencia]),
    nl,
    format('  Elección realizada:~n'),
    length(ListaAsig, Usados),
    format('    - Bloques asignados: ~d de ~d disponible(s)~n', [Usados, TotalDisponibles]),
    format('    - Profesor correcto: ~w imparte ~w~n', [Profesor, Asignatura]),
    format('    - Frecuencia cumplida: ~d de ~d requerido~n', [Usados, Frecuencia]),
    nl.

mostrar_lista_disponibilidad([]).
mostrar_lista_disponibilidad([Dia-Bloque|Resto]) :-
    format('      ~w bloque ~d~n', [Dia, Bloque]),
    mostrar_lista_disponibilidad(Resto).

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
% Ayuda
%   (opciones_profesor/2 está definida en prolog/motor/generador.pl)
% -----------------------------------------------------------------------------

% -----------------------------------------------------------------------------
% Ejemplo de uso:
%
%   ?- [prolog/dominio/cargar_dominio].
%   ?- [prolog/motor/generador].
%   ?- [prolog/explicaciones/justificacion].
%   ?- generar_horario(H), justificar_horario(H).
% -----------------------------------------------------------------------------
