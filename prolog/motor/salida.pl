% -----------------------------------------------------------------------------
% Presentación del horario generado por consola.
%
% Predicados:
%   mostrar_horario(+Asignaciones)  - imprime la cuadrícula día × bloque.
%   ejecutar/0                      - carga dominio, genera y muestra.
% -----------------------------------------------------------------------------

:- use_module(library(lists)).
:- [prolog/dominio/cargar_dominio].
:- [prolog/motor/generador].
:- [prolog/explicaciones/justificacion].

% mostrar_horario(+Asignaciones)
%   Muestra el horario como una cuadrícula: un bloque por día y horario.
%   Las celdas vacías se muestran como "(libre)".
mostrar_horario([]) :-
    writeln('El horario está vacío.').
mostrar_horario(Asignaciones) :-
    writeln('=== HORARIO GENERADO ==='),
    nl,
    writeln('Bloques: 1=09:15-10:35  2=10:40-12:00  3=12:05-13:25'),
    writeln('         4=13:30-14:50    5=14:55-16:15   6=16:20-17:40'),
    nl,
    maplist(mostrar_dia(Asignaciones), [lunes, martes, miércoles, jueves, viernes]).

mostrar_dia(Asignaciones, Dia) :-
    format('~w~n', [Dia]),
    format('~~~~~~~~~~~~~~~~~~~~~~~n', []),
    maplist(mostrar_bloque(Asignaciones, Dia), [1, 2, 3, 4, 5, 6]),
    nl.

mostrar_bloque(Asignaciones, Dia, NumBloque) :-
    bloque(NumBloque, Inicio, Fin),
    findall(asignar(Asignatura, Profesor, Aula),
            member(asignar(Asignatura, Profesor, Aula, Dia, NumBloque), Asignaciones),
            Celdas),
    (   Celdas = []
    ->  format('  Bloque ~d (~a - ~a): (libre)~n', [NumBloque, Inicio, Fin])
    ;   maplist(mostrar_celda(NumBloque, Inicio, Fin), Celdas)
    ).

mostrar_celda(NumBloque, Inicio, Fin, asignar(Asignatura, Profesor, Aula)) :-
    format('  Bloque ~d (~a - ~a): ~w | ~w | ~w~n',
           [NumBloque, Inicio, Fin, Asignatura, Profesor, Aula]).

% ejecutar/0
%   Carga el dominio, intenta generar un horario y lo muestra por consola.
ejecutar :-
    (   generar_horario(Asignaciones)
    ->  mostrar_horario(Asignaciones)
    ;   writeln('No se encontró una solución válida con los datos actuales.')
    ).

% ejecutar_justificado/0
%   Como ejecutar/0, pero además imprime la justificación de cada asignación.
ejecutar_justificado :-
    (   generar_horario(Asignaciones)
    ->  mostrar_horario(Asignaciones),
        nl,
        justificar_horario(Asignaciones)
    ;   writeln('No se encontró una solución válida con los datos actuales.')
    ).

% -----------------------------------------------------------------------------
% Ejemplo de uso:
%
%   ?- [prolog/motor/salida].
%   ?- ejecutar.
%   ?- ejecutar_justificado.
% -----------------------------------------------------------------------------
