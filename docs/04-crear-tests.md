# Cómo crear mis propios tests

## 1. Crear un archivo de dominio de prueba

Crea un archivo `.pl` en `tests/prolog/` con los hechos de dominio para tu escenario (días, bloques, asignaturas, profesores, disponibilidad, aulas, años escolares y prioridades por año).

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
asignatura(otra_asig, "Otra Asignatura", 1).

profesor(prof1, mi_asig).
profesor(prof2, mi_asig).
profesor(prof3, otra_asig).

disponibilidad(prof1, lunes, 1).
disponibilidad(prof1, martes, 2).
disponibilidad(prof2, lunes, 3).
disponibilidad(prof3, jueves, 4).

aula(a1).
aula(a2).

% Año escolar por asignatura (obligatorio)
anio_escolar(mi_asig, primero).
anio_escolar(otra_asig, segundo).

% Prioridad por año escolar (opcional, no es restricción dura)
prioridad_anio(primero, manana).
prioridad_anio(segundo, tarde).
```

## 2. Registrar el dominio en `tests/prolog/test_generador.pl`

Añade una cláusula de `setup_dominio/1` y una de `dominio_espera_solucion/2`:

```prolog
setup_dominio(mi_caso) :-
    limpiar_dominio,
    consult('tests/prolog/dominio_mi_caso.pl'),
    consult('prolog/motor/generador').

dominio_espera_solucion(mi_caso, true).   % o false si no debe haber solución
```

(Opcional) Añade el nombre a `dominios_test/1` para llevar un inventario. Esa lista no la consulta ningún test, así que no sustituye a los dos pasos siguientes.

## 3. Añadir el test plunit (opcional)

Dentro de `:- begin_tests(generador). ... :- end_tests(generador).`, añade un test que llame a `probar_dominio/1`:

```prolog
test(dominio_mi_caso_cumple_todo) :-
    probar_dominio(mi_caso).
```

`probar_dominio/1` se encarga de:
1. Cargar el dominio con `setup_dominio/1`.
2. Generar el horario **una sola vez** con `generar_horario/1` (si se espera solución).
3. Ejecutar todas las comprobaciones sobre esos mismos datos:
   - El horario no está vacío.
   - El total de asignaciones coincide con la suma de frecuencias.
   - Cada asignatura aparece exactamente su frecuencia semanal.
   - Ningún profesor da dos clases el mismo día y bloque.
   - Ningún aula alberga dos clases el mismo día y bloque.
   - Todas las asignaciones respetan la disponibilidad del profesor.
   - El profesor asignado es uno de los profesores que imparten la asignatura.
   - Dos asignaturas de un mismo año no coinciden en día y bloque.
   - Dos asignaturas de un mismo año no van en bloques 3 y 4 seguidos.
   - Máximo 2 clases de una misma asignatura en el mismo día.

Si el dominio no espera solución (`dominio_espera_solucion/2` es `false`), `probar_dominio/1` solo verifica que `generar_horario/1` falle.

## 4. Ejecutar tus nuevos tests

```bash
swipl -q -f tests/prolog/test_generador.pl -g run_tests,halt.
```

O un dominio concreto:

```bash
swipl -q -f tests/prolog/test_generador.pl -g 'plunit_generador:run_tests_valido',halt.
```

## 5. Ayudantes disponibles

- `limpiar_dominio/0` — borra todos los hechos de dominio cargados previamente (evita que se acumulen entre tests).
- `setup_dominio(+Nombre)` — carga un dominio de prueba y el motor. `Nombre` debe tener una cláusula definida en `test_generador.pl`.
- `probar_dominio(+Dominio)` — genera el horario una vez y ejecuta todas las comprobaciones genéricas sobre él.
- `contar_asignatura(+Asignatura, +Asignaciones, -N)` — cuenta cuántas veces aparece una asignatura en el horario generado.
- `respetar_disponibilidad(+Asignar)` — verifica que una asignación use un bloque donde el profesor tiene disponibilidad.

## 6. Ejemplo completo: añadir un dominio nuevo

1. Crear `tests/prolog/dominio_mi_caso.pl` con hechos (incluyendo `anio_escolar/2` y opcionalmente `prioridad_anio/2`).
2. En `test_generador.pl`:
   - Añadir `setup_dominio(mi_caso) :- ...`.
   - Añadir `dominio_espera_solucion(mi_caso, true).`.
   - (Opcional) Añadir `mi_caso` a `dominios_test/1` como inventario.
   - Añadir `test(dominio_mi_caso_cumple_todo) :- probar_dominio(mi_caso).`.
3. Ejecutar `run_tests` y verificar que pasa.
