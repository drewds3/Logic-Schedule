# Cómo ejecutar los tests

El proyecto incluye tests unitarios bajo `tests/prolog/` utilizando `plunit` (el framework de tests integrado en SWI-Prolog).

## Modelo de pruebas

Para cada dominio de prueba se **genera el horario una sola vez** y se le aplican **todas las comprobaciones sobre esos mismos datos**. Luego se limpia y se repite con el siguiente dominio.

Hay 6 dominios de prueba: `valido`, `imposible`, `estres`, `conflictos`, `limitada` y `prioridad`. Todos incluyen `anio_escolar/2` y `prioridad_anio/2` definidos para sus asignaturas.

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
swipl -q -f tests/prolog/test_generador.pl -g 'plunit_generador:run_tests_estres',halt.
swipl -q -f tests/prolog/test_generador.pl -g 'plunit_generador:run_tests_conflictos',halt.
swipl -q -f tests/prolog/test_generador.pl -g 'plunit_generador:run_tests_limitada',halt.
swipl -q -f tests/prolog/test_generador.pl -g 'plunit_generador:run_tests_prioridad',halt.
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
| `dominio_estres_cumple_todo` | estres | Todas las propiedades con 12 asignaturas (25 bloques totales) |
| `dominio_conflictos_cumple_todo` | conflictos | Todas las propiedades con muchos profesores compartiendo bloques |
| `dominio_limitada_cumple_todo` | limitada | Todas las propiedades con disponibilidad muy restringida |
| `prioridad_anio_respetada` | prioridad | Las asignaturas de 1ro/3ro van en mañana (1-3) y 2do/4to en tarde (4-6) |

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

La **prioridad por año escolar** (1ro/3ro en mañana, 2do/4to en tarde) no es una restricción dura: si no cabe, el motor genera el horario igual. Se prueba de forma aislada en el dominio `prioridad`.

## Ejemplo de salida esperada

```
% [1/6] generador:dominio_valido_cumple_todo ........ passed (0.011 sec)
% [2/6] generador:dominio_imposible_no_genera ....... passed (0.002 sec)
% [3/6] generador:dominio_estres_cumple_todo ........ passed (0.005 sec)
% [4/6] generador:dominio_conflictos_cumple_todo .... passed (0.002 sec)
% [5/6] generador:dominio_limitada_cumple_todo ...... passed (0.003 sec)
% [6/6] generador:prioridad_anio_respetada .......... passed (0.002 sec)
```
