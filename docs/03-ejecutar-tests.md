# Cómo ejecutar los tests

El proyecto incluye tests unitarios bajo `tests/prolog/` utilizando `plunit` (el framework de tests integrado en SWI-Prolog).

## Modelo de pruebas

Para cada dominio de prueba se **genera el horario una sola vez** y se le aplican **todas las comprobaciones sobre esos mismos datos**. Luego se limpia y se repite con el siguiente dominio.

Hay 10 dominios de prueba: `valido`, `imposible`, `imposible_capacidad`, `imposible_almuerzo`, `imposible_max_dia`, `estres`, `conflictos`, `limitada`, `prioridad` y `veinticuatro`.

## Ejecutar todos los tests

Desde la consola:

```bash
swipl -q -f tests/prolog/test_generador.pl -g run_tests,halt.
```

O desde dentro de SWI-Prolog:

```prolog
?- [tests/prolog/test_generador].
?- run_tests.
```

## Ejecutar los tests de un dominio concreto

Desde la consola:

```bash
swipl -q -f tests/prolog/test_generador.pl -g 'plunit_generador:run_tests_valido',halt.
swipl -q -f tests/prolog/test_generador.pl -g 'plunit_generador:run_tests_imposible',halt.
swipl -q -f tests/prolog/test_generador.pl -g 'plunit_generador:run_tests_imposible_capacidad',halt.
swipl -q -f tests/prolog/test_generador.pl -g 'plunit_generador:run_tests_imposible_almuerzo',halt.
swipl -q -f tests/prolog/test_generador.pl -g 'plunit_generador:run_tests_imposible_max_dia',halt.
swipl -q -f tests/prolog/test_generador.pl -g 'plunit_generador:run_tests_estres',halt.
swipl -q -f tests/prolog/test_generador.pl -g 'plunit_generador:run_tests_conflictos',halt.
swipl -q -f tests/prolog/test_generador.pl -g 'plunit_generador:run_tests_limitada',halt.
swipl -q -f tests/prolog/test_generador.pl -g 'plunit_generador:run_tests_prioridad',halt.
swipl -q -f tests/prolog/test_generador.pl -g 'plunit_generador:run_tests_veinticuatro',halt.
```

O desde dentro de SWI-Prolog:

```prolog
?- [tests/prolog/test_generador].
?- plunit_generador:run_tests_valido.
```

## Qué cubre cada test

| Test | Dominio | Qué verifica |
|------|---------|-------------|
| `dominio_valido_cumple_todo` | valido | Todas las propiedades sobre el caso válido |
| `dominio_imposible_no_genera` | imposible | Detecta correctamente cuando no hay solución posible |
| `dominio_imposible_capacidad_no_genera` | imposible_capacidad | 24 slots no caben en 12 celdas del mismo año: falla por capacidad antes de explorar |
| `dominio_imposible_almuerzo_no_genera` | imposible_almuerzo | Pasa las podas estáticas pero el mismo año no puede usar 3 y 4: falla al explorar |
| `dominio_imposible_max_dia_no_genera` | imposible_max_dia | Pasa las podas estáticas pero 3 clases de un mismo día superan el límite de 2: falla al explorar |
| `dominio_estres_cumple_todo` | estres | Todas las propiedades con 12 asignaturas (25 bloques totales) |
| `dominio_conflictos_cumple_todo` | conflictos | Todas las propiedades con muchos profesores compartiendo bloques |
| `dominio_limitada_cumple_todo` | limitada | Todas las propiedades con disponibilidad muy restringida |
| `dominio_prioridad_cumple_todo` | prioridad | Todas las propiedades sobre el dominio de prioridad |
| `dominio_veinticuatro_cumple_todo` | veinticuatro | Todas las propiedades con 24 asignaturas (72 asignaciones); el tiempo aparece en la salida de plunit |
| `prioridad_anio_respetada` | prioridad | Con todos los bloques disponibles, cada clase cae en la franja preferida de su año |

## Propiedades comprobadas en cada dominio que espera solución

Cada test aplica, sobre el mismo horario generado, las siguientes comprobaciones:

1. El horario no está vacío.
2. El total de asignaciones coincide con la suma de frecuencias.
3. Cada asignatura aparece exactamente su frecuencia semanal.
4. Ningún profesor da dos clases el mismo día y bloque.
5. Ningún aula alberga dos clases el mismo día y bloque.
6. Todas las asignaciones respetan la disponibilidad del profesor.
7. El profesor asignado es uno de los profesores que imparten esa asignatura.
8. Dos asignaturas de un mismo año no coinciden en día y bloque.
9. Dos asignaturas de un mismo año no van en bloques 3 y 4 seguidos (almuerzo).
10. Máximo 2 clases de una misma asignatura en un mismo día.

La **prioridad por año escolar** (1ro/3ro en mañana, 2do/4to en tarde) no es una restricción dura: si no cabe, el motor genera el horario igual. Se prueba de forma aislada en el dominio `prioridad`, que además pasa todas las comprobaciones genéricas.

El dominio `veinticuatro` genera 72 asignaciones (frecuencia 3 por asignatura). plunit muestra el tiempo de cada test, y `run_tests_veinticuatro` imprime además inferencias y tiempo de CPU con `time/1`.

## Ejemplo de salida esperada

```
% [1/11] generador:dominio_valido_cumple_todo ....... passed (0.011 sec)
% [2/11] generador:dominio_imposible_no_genera ...... passed (0.002 sec)
% [3/11] generador:dominio..capacidad_no_genera ..... passed (0.003 sec)
% [4/11] generador:dominio.._almuerzo_no_genera ..... passed (0.003 sec)
% [5/11] generador:dominio..e_max_dia_no_genera ..... passed (0.002 sec)
% [6/11] generador:dominio_estres_cumple_todo ....... passed (0.004 sec)
% [7/11] generador:dominio..flictos_cumple_todo ..... passed (0.003 sec)
% [8/11] generador:dominio_limitada_cumple_todo ..... passed (0.002 sec)
% [9/11] generador:dominio..ioridad_cumple_todo ..... passed (0.003 sec)
% [10/11] generador:dominio..icuatro_cumple_todo .... passed (0.021 sec)
% [11/11] generador:prioridad_anio_respetada ........ passed (0.003 sec)
```
