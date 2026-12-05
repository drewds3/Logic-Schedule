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
    Asignaciones \= [],
    writeln('=== HORARIO GENERADO ==='),
    nl,
    findall(Dia, dia(Dia), Dias),
    maplist(mostrar_dia(Asignaciones), Dias).

mostrar_dia(Asignaciones, Dia) :-
    format('~w~n', [Dia]),
    format('~~~~~~~~~~~~~~~~~~~~~~~n', []),
    findall(Bloque, bloque(Bloque, _, _), Bloques),
    maplist(mostrar_bloque(Asignaciones, Dia), Bloques),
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
    anio_de(Asignatura, Anio),
    format('  Bloque ~d (~a - ~a): ~w | ~w | ~w | ~w~n',
           [NumBloque, Inicio, Fin, Asignatura, Profesor, Aula, Anio]).

% ejecutar/0
%   Carga el dominio, intenta generar un horario y lo muestra por consola.
%   Presiona ; en SWI-Prolog para ver la siguiente solución válida.
ejecutar :-
    generar_horario(Asignaciones),        % deja choicepoint para ver más soluciones con ;
    once(mostrar_horario(Asignaciones)).  % visualización determinista: no deja fragmentos al pulsar ;

% ejecutar_justificado/0
%   Como ejecutar/0, pero además imprime la justificación de cada asignación.
%   Muestra una solución completa. Pulsando ; se genera otra solución distinta.
ejecutar_justificado :-
    generar_horario(Asignaciones),        % deja choicepoint para ver más soluciones con ;
    once(mostrar_horario(Asignaciones)),  % visualización determinista
    nl,
    once(justificar_horario(Asignaciones)). % justificación determinista

% -----------------------------------------------------------------------------
% Ejemplo de uso:
%
%   ?- [prolog/motor/salida].
%   ?- ejecutar.
%   ?- ejecutar_justificado.
% -----------------------------------------------------------------------------
