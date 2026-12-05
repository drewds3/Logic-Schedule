# Modelo de datos y restricciones de Logic Schedule

Este documento describe en profundidad el modelo de datos, las restricciones que el motor comprueba, las convenciones tomadas y las limitaciones actuales del sistema.

---

## 1. Visión general

Logic Schedule es un generador de horarios escolares escrito en Prolog inspirado en el funcionamiento de un horario universitario real. Dado un conjunto de asignaturas, profesores, aulas, disponibilidad y años escolares, el motor utiliza backtracking nativo para encontrar una asignación válida de **profesor, aula, día y bloque** a cada bloque de clase requerido.

El resultado es una lista de términos `asignar(Asignatura, Profesor, Aula, Dia, Bloque)`.

---

## 2. Modelo de datos

### 2.1. Día lectivo (`dia/1`)
Días de la semana: lunes, martes, miércoles, jueves, viernes.

### 2.2. Bloque horario (`bloque/3`)
Hay 6 bloques de 80 minutos con 5 minutos de descanso entre ellos:

| Bloque | Horario |
|--------|---------|
| 1 | 09:15 - 10:35 |
| 2 | 10:40 - 12:00 |
| 3 | 12:05 - 13:25 |
| 4 | 13:30 - 14:50 |
| 5 | 14:55 - 16:15 |
| 6 | 16:20 - 17:40 |

Los bloques 1-3 se consideran **mañana**; los bloques 4-6 se consideran **tarde**.

### 2.3. Asignatura (`asignatura/3`)
```
asignatura(Id, Nombre, FrecuenciaSemanal)
```
- `Id`: identificador único (átomo).
- `Nombre`: nombre legible (cadena).
- `FrecuenciaSemanal`: entero entre 1 y 3. Indica cuántos bloques por semana necesita la asignatura.

### 2.4. Año escolar (`anio_escolar/2`)
```
anio_escolar(Asignatura, Anio)
```
- `Anio`: identificador del año escolar (átomo, ej. `primero`, `segundo`, `tercero`, `cuarto`).
- De momento hay **un solo grupo por año escolar**.
- Es obligatorio definirlo para cada asignatura en los dominios de prueba y en el dominio por defecto.

### 2.5. Prioridad por año escolar (`prioridad_anio/2`)
```
prioridad_anio(Anio, Momento)
```
- `Momento`: `manana` (bloques 1-3) o `tarde` (bloques 4-6).
- Es una **prioridad, no una restricción dura**. El motor intenta colocar primero las asignaturas en su franja preferida, pero si no cabe, las coloca en cualquier bloque disponible.
- Actualmente:
  - `primero` → `manana`
  - `tercero` → `manana`
  - `segundo` → `tarde`
  - `cuarto` → `tarde`

### 2.6. Profesor (`profesor/2`)
```
profesor(Id, Asignatura)
```
- Cada profesor imparte **una única asignatura**.
- Una asignatura puede ser impartida por **hasta 3 profesores** (varios hechos `profesor/2` con la misma asignatura).
- El motor elige cuál de los profesores de una asignatura imparte cada bloque.

### 2.7. Disponibilidad (`disponibilidad/3`)
```
disponibilidad(Profesor, Dia, Bloque)
```
Indica que el profesor **puede** dar clase en ese día y bloque. Si no existe un hecho para un triple (profesor, día, bloque), se entiende que el profesor **no está disponible** en ese momento.

### 2.8. Aula (`aula/1`)
```
aula(Id)
```
- Hasta **9 aulas**.
- Sin restricciones de capacidad, equipamiento especial o aulas especiales.

---

## 3. Restricciones duras (obligatorias)

El motor rechaza cualquier asignación que viole estas reglas:

| # | Restricción | Descripción |
|---|-------------|-------------|
| 1 | Frecuencia exacta | Cada asignatura se asigna exactamente su frecuencia semanal (1, 2 o 3 bloques). |
| 2 | Conflicto de profesor | Un profesor no da dos clases el mismo día y bloque. |
| 3 | Conflicto de aula | Un aula no alberga dos clases el mismo día y bloque. |
| 4 | Disponibilidad del profesor | Solo se asigna en bloques donde el profesor tiene `disponibilidad/3`. |
| 5 | Profesor capacitado | El profesor asignado a una clase debe ser uno de los profesores que imparten esa asignatura. |
| 6 | Mismo año, mismo día y bloque | Dos asignaturas de un mismo año escolar no coinciden en día y bloque (aunque sea en aulas distintas), porque hay un solo grupo por año. |
| 7 | Mismo año, bloques 3 y 4 | Dos asignaturas de un mismo año escolar no van en bloques 3 y 4 seguidos el mismo día ( se respeta el almuerzo). |
| 8 | Máximo 2 por día | Máximo 2 clases de una misma asignatura en un mismo día. Si la frecuencia es 3, se obliga a repartir en al menos 2 días diferentes. |

---

## 4. Prioridad (no es una restricción dura)

La prioridad por año escolar (`prioridad_anio/2`) actúa como **orden de preferencia en el backtracking**, no como regla obligatoria:

- El motor ordena las opciones de bloques para cada asignatura probando primero los bloques de la franja preferida del año (mañana o tarde).
- Si no es posible colocar todas las clases de una asignatura en su franja preferida, el motor las coloca en cualquier bloque disponible donde se cumplan las restricciones duras.
- No se informa de error ni se impide la generación si la prioridad no se cumple completamente.

---

## 5. Convenciones y límites

| Elemento | Límite / Convención | Notas |
|----------|---------------------|-------|
| Aulas | Máximo 9 | Sin capacidad, equipamiento especial ni aulas especiales. |
| Profesores por asignatura | Máximo 3 | Un profesor imparte solo una asignatura, pero una asignatura puede tener hasta 3 profesores. |
| Frecuencia semanal | 1 a 3 bloques por semana | Definido en `asignatura/3`. |
| Frecuencia por día | Máximo 2 por asignatura | Restricción dura (regla 8). |
| Días lectivos | 5 (lunes a viernes) | Fijos en `dia/1`. |
| Bloques por día | 6 | Fijos en `bloque/3`. |
| Asignaturas | Entre 1 y 24 | 6 por cada año |
| Año escolar | Un grupo por año | De momento no se modelan múltiples grupos. |
| Prioridad | 4 años definidos | primero/tercero = mañana; segundo/cuarto = tarde. |

---

## 6. Cómo funciona el motor

### 6.1. Podas antes de la búsqueda
Antes de expandir los slots, `generar_horario/1` ejecuta dos comprobaciones baratas:
- `poda_disponibilidad_profesores/0` — cada asignatura necesita al menos tantas ternas profesor-día-bloque como indique su frecuencia.
- `poda_capacidad_anio/0` — para cada año, la suma de frecuencias no puede superar el número de celdas `(día, bloque)` distintas alcanzables por sus profesores, porque dos asignaturas del mismo año no pueden compartir celda.

Si alguna falla, el motor devuelve `false` sin entrar en el backtracking.

### 6.2. Slots
Cada frecuencia de asignatura se convierte en un **slot** (un hueco por llenar). Por ejemplo, una asignatura con frecuencia 3 genera 3 slots. Los slots se ordenan por frecuencia descendente (primero las de 3, luego las de 2, finalmente las de 1) para asignar primero las más exigentes y podar antes el árbol de backtracking.

### 6.3. Asignación
El motor recorre los slots uno a uno y, para cada uno, prueba combinaciones de:
- Profesor (entre los que imparten esa asignatura)
- Día y bloque (entre la disponibilidad de ese profesor)
- Aula (entre las disponibles)

Cada combinación se valida contra las restricciones duras antes de continuar con el siguiente slot. Si llega a un callejón sin salida, hace backtracking y prueba otra combinación.

### 6.4. Prioridad
Para cada asignatura y su año escolar, el motor calcula una lista de opciones válidas `Profesor-Dia-Bloque`, ordenadas así:
1. Primero las opciones en la franja horaria preferida del año (mañana o tarde).
2. Luego el resto de opciones disponibles.

Esto implementa la prioridad sin convertirla en una restricción dura.

### 6.5. Acumuladores de ocupación
Durante el backtracking, el motor lleva cuatro listas acumuladas:
- `ocupado(Profesor, Dia, Bloque)` — evita conflicto de profesor.
- `ocupado(Aula, Dia, Bloque)` — evita conflicto de aula.
- `ocupado_ano(Anio, Dia, Bloque)` — evita que dos asignaturas del mismo año coincidan en día y bloque, y que vayan en bloques 3 y 4 seguidos.
- `ocupado_asig(Asignatura, Dia)` — cuenta cuántas veces se ha asignado una asignatura en un día para aplicar el máximo de 2.

---

## 7. Archivos del proyecto

| Archivo | Propósito |
|---------|-----------|
| `prolog/dominio/calendario.pl` | Días y bloques horarios. |
| `prolog/dominio/asignaturas.pl` | Asignaturas, frecuencia, año escolar, prioridad por año. |
| `prolog/dominio/profesores.pl` | Profesores, asignatura que imparten, disponibilidad. |
| `prolog/dominio/aulas.pl` | Aulas disponibles. |
| `prolog/dominio/cargar_dominio.pl` | Carga todos los módulos de dominio de un golpe. |
| `prolog/motor/generador.pl` | Motor de backtracking: genera el horario completo. |
| `prolog/motor/salida.pl` | Presentación del horario por consola (`ejecutar`, `ejecutar_justificado`). |
| `prolog/explicaciones/justificacion.pl` | Justificación por clase con el motivo de su colocación y resumen calculado sobre el horario. |
| `tests/prolog/test_generador.pl` | Pruebas unitarias con plunit. |
| `tests/prolog/dominio_*.pl` | Dominios de prueba para cada escenario. |

---

## 8. Limitaciones actuales

- No se consideran exámenes, días festivos ni eventos especiales.
- No se modelan múltiples grupos por año (solo un grupo por año escolar).
- Las aulas no tienen capacidad, equipamiento especial ni las hay especiales.
- La prioridad horaria es una preferencia, no una garantía.
- No hay persistencia de datos (pendiente: fase 4 con SQLite).
- No hay interfaz web ni API HTTP (pendiente: fases 5 y 6).