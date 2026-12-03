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

La justificación se muestra **una vez por asignatura** (no por cada frecuencia):

```
Matemáticas (matematicas)

  Requisitos:
    - Profesor asignado: prof1
    - Año escolar: primero (grupo único del año)
    - Disponibilidad del profesor: 9 bloque(s)
      lunes bloque 1
      lunes bloque 2
      ...
    - Frecuencia semanal requerida: 3

  Elección realizada:
    - Bloques asignados: 3 de 9 disponible(s)
    - Profesor correcto: prof1 imparte matematicas
    - Frecuencia cumplida: 3 de 3 requerido
```

Luego se listan las **coincidencias de día y bloque** entre asignaturas diferentes que usan aulas distintas:

```
Matemáticas (matematicas) y Programación (programacion) comparten lunes bloque 1: Matemáticas en a1, Programación en a2.
```