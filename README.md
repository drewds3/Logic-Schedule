
# Logic Schedule

Sistema inteligente de generación y validación de horarios universitarios mediante programación declarativa.

## Descripción

Logic Schedule es un proyecto académico desarrollado en Prolog que busca generar horarios universitarios respetando restricciones relacionadas con profesores, asignaturas, aulas y disponibilidades.

## Tecnologías

- SWI-Prolog 11.0.1

## Arquitectura

El proyecto cuenta actualmente con un motor de generación de horarios ejecutado desde consola. También cuenta con una interfaz en consola simple para mostrar los resultados.

Posteriormente se incorporarán:
- API desarrollada en SWI-Prolog.
- Interfaz web con React y Tailwind CSS.
- Persistencia mediante SQLite.

## Estructura

- `prolog/`: lógica y motor de generación.
  - `dominio/`: hechos de dominio (días, bloques, asignaturas, profesores, aulas).
  - `motor/`: generador de horarios y salida por consola.
  - `explicaciones/`: justificación de las asignaciones generadas.
- `tests/`: pruebas del sistema.
- `docs/`: documentación del proyecto.

## Estado

Hecho: 
- MVP en prolog. 
- Tests
- Justificación de asignaciones

## ¿Cómo probar el generador?

1. Si desea introducir sus propios datos, edite los archivos en `prolog/dominio/`:
   - `asignaturas.pl` — asignaturas y frecuencia semanal (1–3)
   - `profesores.pl` — profesores, asignatura que imparten y disponibilidad
   - `aulas.pl` — aulas disponibles
   - `calendario.pl` — días y bloques horarios (9:15 – 17:40)

2. Desde la raíz con SWI-Prolog instalado:

```bash
swipl
```

3. Luego en SWI-Prolog:

```prolog
?- [prolog/motor/salida].
?- ejecutar.
```

Para ver también la **justificación** del horario (por qué se colocó cada asignatura en ese día, bloque y aula):

```prolog
?- [prolog/motor/salida].
?- ejecutar_justificado.
```

La justificación se muestra **una vez por asignatura**, con este formato:

```
Matemáticas (matematicas)

  Requisitos:
    - Profesor asignado: prof1
    - Disponibilidad del profesor: 6 bloque(s)
      lunes bloque 1
      lunes bloque 2
      ...
    - Frecuencia semanal requerida: 3

  Elección realizada:
    - Bloques asignados: 3 de 6 disponible(s)
    - Profesor correcto: prof1 imparte matematicas
    - Frecuencia cumplida: 3 de 3 requerido
```

Luego se listan las **coincidencias de día y bloque** entre asignaturas diferentes que usan aulas distintas:

```
Matemáticas (matematicas) y Programación (programacion) comparten lunes bloque 1: Matemáticas en a1, Programación en a2.
```

---

## ¿Cómo ejecutar los tests?

El proyecto incluye tests unitarios bajo `tests/prolog/` utilizando `plunit` (el framework de tests integrado en SWI-Prolog).

### Ejecutar todos los tests

Desde la consola:

```bash
swipl -q -f tests/prolog/test_generador.pl -g run_tests,halt.
```

O desde dentro de SWI-Prolog:

```prolog
?- [tests/prolog/test_generador].
?- run_tests.
```

### Qué cubre cada test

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

---

## ¿Cómo crear mis propios tests?

### 1. Crear un archivo de dominio de prueba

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

### 2. Añadir el test al archivo `tests/prolog/test_generador.pl`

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

### 3. Ayudantes disponibles

- `limpiar_dominio/0` — borra todos los hechos de dominio cargados previamente (evita que se acumulen entre tests).
- `contar_asignatura(+Asignatura, +Asignaciones, -N)` — cuenta cuántas veces aparece una asignatura en el horario generado.
- `respetar_disponibilidad(+Asignar)` — verifica que una asignación use un bloque donde el profesor tiene disponibilidad.

### 4. Ejecutar tus nuevos tests

```bash
swipl -q -f tests/prolog/test_generador.pl -g run_tests,halt.
```