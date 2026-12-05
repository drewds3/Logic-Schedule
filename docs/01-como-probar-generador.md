# Cómo probar el generador

## 1. Introducir tus propios datos

Edite los archivos en `prolog/dominio/`:

- `asignaturas.pl` — asignaturas, frecuencia semanal (1–3) y año escolar correspondiente
- `profesores.pl` — profesores, asignatura que imparten y disponibilidad
- `aulas.pl` — aulas disponibles
- `calendario.pl` — días y bloques horarios

## 2. Ejecutar desde consola

Desde la raíz del proyecto con SWI-Prolog instalado:

```bash
swipl
```

Luego en SWI-Prolog:

```prolog
?- [prolog/motor/salida].
?- ejecutar.
```

## 3. Justificación del horario

Para ver también la **justificación** de cada asignatura (por qué se colocó en ese día, bloque y aula):

```prolog
?- [prolog/motor/salida].
?- ejecutar_justificado.
```

La justificación se muestra **una línea por clase**, con el motivo de su colocación (franja preferida del año y si fue el primer hueco libre según el orden de preferencia):

```
Matemáticas (matematicas) — primero, preferencia manana, frecuencia 3/3
  Profesores posibles: [prof1,prof7]
  Matemáticas | prof1 | a1 | lunes bloque 1 (09:15 - 10:35) | manana preferida, primer hueco libre
  Matemáticas | prof1 | a1 | lunes bloque 2 (10:40 - 12:00) | manana preferida, primer hueco libre
  Matemáticas | prof1 | a1 | martes bloque 1 (09:15 - 10:35) | manana preferida, primer hueco libre
```

Luego se listan las **coincidencias de día y bloque** entre asignaturas diferentes que usan aulas distintas:

```
  Física (fisica) y Matemáticas (matematicas) comparten lunes bloque 1: Física en a2, Matemáticas en a1.
```

Y cierra con un **resumen calculado sobre el horario**:

```
--- Resumen (calculado sobre el horario) ---
  Frecuencias cumplidas: 8 de 8 asignaturas
  Conflicto de profesor: no
  Conflicto de aula: no
  Conflicto de año: no
  Almuerzo (3 y 4 del mismo año): no
  Más de 2 clases de una asignatura en un día: no
  Clases en franja preferida: 16 de 16
```