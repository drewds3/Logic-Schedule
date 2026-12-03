# Cómo crear mis propios tests

## 1. Crear un archivo de dominio de prueba

Crea un archivo `.pl` en `tests/prolog/` con los hechos de dominio para tu escenario (días, bloques, asignaturas, profesores, disponibilidad, aulas).

Ejemplo: `tests/prolog/dominio_mi_caso.pl`:

```prolog
dia(lunes). dia(martes). dia(miércoles). dia(jueves). dia(viernes).
bloque(1, "09:15", "10:35").
bloque(2, "10:40", "12:00").
bloque(3, "12:05", "13:25").
bloque(4, "13:30", "14:50").
bloque(5, "14:55", "16:15").
bloque(6, "16:20", "17:40").

asignatura(mi_asig, "Mi Asignatura", 2).
profesor(prof1, mi_asig).
disponibilidad(prof1, lunes, 1).
disponibilidad(prof1, martes, 2).
aula(a1).
```

## 2. Añadir el test al archivo `tests/prolog/test_generador.pl`

Dentro de `:- begin_tests(generador). ... :- end_tests(generador).`, añade:

```prolog
% Setup para tu caso
setup_mi_caso :-
    limpiar_dominio,
    consult('tests/prolog/dominio_mi_caso.pl'),
    consult('prolog/motor/generador').

test(mi_test_nombre, [setup(setup_mi_caso)]) :-
    once(generar_horario(Asignaciones)),
    % Aquí escribe tus aserciones, por ejemplo:
    length(Asignaciones, Total),
    Total =:= 2.
```

## 3. Ayudantes disponibles

- `limpiar_dominio/0` — borra todos los hechos de dominio cargados previamente (evita que se acumulen entre tests).
- `contar_asignatura(+Asignatura, +Asignaciones, -N)` — cuenta cuántas veces aparece una asignatura en el horario generado.
- `respetar_disponibilidad(+Asignar)` — verifica que una asignación use un bloque donde el profesor tiene disponibilidad.

## 4. Ejecutar tus nuevos tests

```bash
swipl -q -f tests/prolog/test_generador.pl -g run_tests,halt.
```
