# Cómo ejecutar los tests

El proyecto incluye tests unitarios bajo `tests/prolog/` utilizando `plunit` (el framework de tests integrado en SWI-Prolog).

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

## Qué cubre cada test

| Test | Qué verifica |
|------|-------------|
| `horario_se_genera_con_datos_validos` | Que se genera una solución no vacía con los datos de ejemplo |
| `total_asignaciones_coincide_con_frecuencias` | La suma de frecuencias (3+2+2+3 = 10) |
| `cada_asignatura_aparece_su_frecuencia` | Cada asignatura ocupa exactamente sus bloques semanales |
| `profesor_no_conflicto_mismo_dia_bloque` | Un profesor no da dos clases al mismo tiempo |
| `aula_no_conflicto_mismo_dia_bloque` | Un aula no alberga dos clases al mismo tiempo |
| `todas_respetan_disponibilidad` | Ninguna asignación viola la disponibilidad del profesor |
| `profesor_corresponde_a_asignatura` | El profesor asignado es siempre el que imparte esa asignatura |
| `sin_solucion_cuando_disponibilidad_insuficiente` | Detecta correctamente cuando no hay solución posible |
| `estres_12_asignaturas` | Genera horario con 12 asignaturas (25 bloques totales) |
| `estres_frecuencias_correctas` | Frecuencias exactas bajo carga alta |
| `conflictos_se_genera` | Genera horario aunque muchos profesores comparten bloques |
| `conflictos_sin_colisiones` | Sin colisiones de profesor o aula en conflictos |
| `disponibilidad_limitada_se_genera` | Resuelve un rompecabezas ajustado con disponibilidad limitada |
| `disponibilidad_limitada_respeta_disponibilidad` | Respeta la disponibilidad restringida |
