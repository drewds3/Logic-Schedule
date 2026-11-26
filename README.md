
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
- `tests/`: pruebas del sistema.
- `docs/`: documentación del proyecto.

## Estado

# Hecho: 
- MVP en prolog. 

# En desarrollo: 
- Tests
- Búsqueda de errores

## ¿Cómo probar el generador?

1. Si desea introducir sus propios datos entre a prolog/dominio y cree sus propios hechos en:
- asignaturas.pl
- aulas.pl
- profesores.pl 

2. Desde la raíz con SWI-Prolog instalado:

```bash
swipl
```

3. Luego en SWI-Prolog:

```bash
?- [prolog/motor/salida].
?- ejecutar.
```