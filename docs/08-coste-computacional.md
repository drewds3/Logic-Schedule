# Coste del espacio de búsqueda

Este documento explica por qué no es viable recorrer todo el espacio de búsqueda con los límites actuales del dominio, y por qué el motor responde de inmediato cuando solo se pide una solución.

## Cota ingenua

Con los límites originales de 9 aulas, 5 días, 6 bloques, 24 asignaturas, 3 profesores por asigantura y frecuencia 3, cada slot tiene `9 × 6 × 5 x 3 = 810` combinaciones posibles de `(aula, día, bloque, profesor)`, y hay `24 × 3 = 72` slots. Si los slots fueran independientes:

```
810^72 = 2,6 × 10^209 combinaciones completas
```

## Cota con restricciones

Aplicando parte de las restricciones la cota baja, pero sigue siendo inalcanzable:

- Dentro de un año las 18 clases (6 asignaturas x 3 frecuencias) deben ocupar celdas distintas. Con la regla de almuerzo cada año tiene como máximo 5 celdas por día, 25 en total, así que hay como máximo `P(25,18) ≈ 3,1 × 10^21` formas por año. Para 4 años: `≈ 10^86`.
- Cada clase elige aula, con lo que se multiplica por `9^72 ≈ 10^69`. Total: `≈ 4,6 × 10^154` hojas en el peor caso.
- Las 3 clases de una asignatura son intercambiables, por lo que los **horarios distintos** serían `≈ 10^136` (se divide entre `(3!)^24 ≈ 10^19`). El árbol de búsqueda no se beneficia de esa división.

A `10^9` nodos por segundo harían falta del orden de `10^146` segundos, unos `10^128` veces la edad del universo (`≈ 4 × 10^17` s). Con la cota ingenua de `270^72` sería `10^166` segundos. Enumerar todas las combinaciones no es una opción.

## Lo que hace el motor

El motor busca **una sola** solución: aplica dos podas antes de empezar, ordena las opciones por preferencia y descarta cada combinación en cuanto viola una restricción. Por eso los casos pequeños y los casos con muchas soluciones responden de inmediato:

| Caso | Medición observada |
|------|--------------------|
| Suite completa (12 tests) | ~0,05 s |
| Dominio de 24 asignaturas (72 clases) | 0,012–0,025 s, ~2,4 × 10^5 inferencias |
| Dominio de estrés (12 asignaturas) | ~2,3 × 10^4 inferencias, ~0,003 s |
| `dominio_imposible_capacidad` | ~2,6 × 10^3 inferencias, ~0,002 s (sin la poda: > 1 hora sin terminar) |

Se puede verificar con:

```bash
swipl -q -f tests/prolog/test_generador.pl -g run_tests,halt.
swipl -q -f tests/prolog/test_generador.pl -g 'plunit_generador:run_tests_veinticuatro',halt.
swipl -q -g "['tests/prolog/dominio_imposible_capacidad.pl'],['prolog/motor/generador'],time(\+ generar_horario(_))" -t halt
```

**Conclusión:** para decidir viabilidad se usan las podas estáticas (`poda_disponibilidad_profesores/0` y `poda_capacidad_anio/0`), no recorrer todo el espacio de búsqueda. Presionar `;` en `ejecutar/0` muestra soluciones de una en una y también es rápido mientras haya muchas; la explosión aparece al querer **todas** las soluciones o en instancias ajustadas sin poda.

Nota: las cotas asumen disponibilidad total y hasta 3 profesores por asignatura. Un dominio con menos disponibilidad produce un árbol más pequeño; `10^154` es un techo teórico, no la medida de un caso concreto.