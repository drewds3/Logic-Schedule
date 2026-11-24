# Generador de horarios universitarios

## Documento inicial de planificación, arquitectura y levantamiento de requisitos

**Estado:** Fase 1
**Stack acordado:** SWI-Prolog, React, Tailwind CSS, SQLite, Git y
GitHub

------------------------------------------------------------------------

# 1. Visión del proyecto

Desarrollar una aplicación que genere horarios universitarios a partir
de información sobre asignaturas, profesores, aulas, disponibilidades y
restricciones académicas.

El sistema deberá encontrar una organización que satisfaga las
restricciones obligatorias o informar que no encontró una solución.
Cuando encuentre una solución, deberá poder explicar las razones por las
que las asignaciones cumplen las condiciones definidas.

## 1.1 Objetivo general

Diseñar e implementar un generador de horarios universitarios basado en
programación declarativa, utilizando Prolog como núcleo de razonamiento
y búsqueda, y una aplicación web como interfaz de interacción.

## 1.2 Principio de desarrollo

El proyecto se desarrollará de forma incremental:

1.  Construir primero un **MVP funcional exclusivamente en Prolog**.
2.  Validar el modelo, las reglas y el mecanismo de búsqueda mediante
    pruebas.
3.  Ampliar el motor con las funcionalidades intermedias seleccionadas.
4.  Incorporar persistencia con SQLite.
5.  Construir la API HTTP en SWI-Prolog.
6.  Desarrollar e integrar la interfaz React + Tailwind CSS.

La interfaz web no debe convertirse en una dependencia para probar el
motor. El generador deberá poder ejecutarse y probarse desde la consola
de SWI-Prolog.

------------------------------------------------------------------------

# 2. Stack tecnológico

  -----------------------------------------------------------------------
  Tecnología                          Responsabilidad
  ----------------------------------- -----------------------------------
  **SWI-Prolog**                      Lenguaje principal, representación
                                      del conocimiento, reglas,
                                      validaciones, búsqueda y generación
                                      de horarios. También alojará la API
                                      HTTP.

  **React**                           Construcción de la interfaz web y
                                      presentación de formularios,
                                      resultados y horarios.

  **Tailwind CSS**                    Estilos y diseño visual de la
                                      aplicación React.

  **SQLite**                          Persistencia de profesores,
                                      asignaturas, aulas,
                                      disponibilidades, restricciones
                                      configurables y horarios guardados.

  **Git**                             Control local de versiones y
                                      seguimiento de cambios.

  **GitHub**                          Repositorio remoto, documentación,
                                      gestión de tareas y colaboración si
                                      corresponde.
  -----------------------------------------------------------------------


# 3. Arquitectura recomendada

## 3.1 Decisión arquitectónica

Se recomienda una **arquitectura cliente-servidor de tres capas, con
Prolog como backend y motor de razonamiento**.

La comunicación será:

-   React envía solicitudes HTTP al servidor Prolog.
-   Prolog valida los datos recibidos y ejecuta las operaciones.
-   Prolog consulta o actualiza SQLite cuando corresponda.
-   El motor lógico genera y valida los horarios.
-   Prolog devuelve resultados JSON a React.
-   React presenta el horario, las explicaciones o los problemas
    detectados.

## 3.2 Organización inicial del repositorio

``` text
generador-horarios/
│
├── prolog/
│   ├── main.pl
│   ├── dominio/
│   │   ├── profesores.pl
│   │   ├── asignaturas.pl
│   │   ├── aulas.pl
│   │   └── calendario.pl
│   ├── motor/
│   │   ├── candidatos.pl
│   │   ├── restricciones.pl
│   │   ├── generador.pl
│   │   └── validacion.pl
│   ├── explicaciones/
│   │   ├── justificacion.pl
│   │   └── diagnostico.pl
│   ├── api/
│   │   ├── servidor.pl
│   │   └── rutas.pl
│   └── persistencia/
│       └── sqlite.pl
│
├── frontend/
│   ├── src/
│   ├── public/
│   └── package.json
│
├── database/
│   ├── schema.sql
│   └── seed.sql
│
├── tests/
│   ├── prolog/
│   └── integration/
│
├── docs/
│   ├── requisitos.md
│   ├── modelo-dominio.md
│   └── decisiones-arquitectura.md
│
├── .gitignore
└── README.md
```

La estructura es una propuesta inicial. Se ajustará cuando se definan
los requisitos y el tamaño real del proyecto.

------------------------------------------------------------------------

# 4. Alcance y estrategia de desarrollo

El nivel objetivo será **intermedio**. Se priorizará un motor propio de
generación en Prolog, sin depender inicialmente de CLP(FD).

El uso de CLP(FD) queda como decisión pendiente. La primera versión
utilizará mecanismos nativos de Prolog ---hechos, reglas, unificación,
recursividad y backtracking--- para generar y validar asignaciones.

Esto no implica que se deban implementar algoritmos avanzados de
optimización. El objetivo inicial es resolver correctamente un problema
acotado y demostrar el funcionamiento del razonamiento declarativo.

## 4.1 Qué se considera MVP

El MVP será una aplicación de consola en Prolog que:

1.  Cargue un conjunto pequeño de datos de prueba.
2.  Represente profesores, asignaturas, aulas y disponibilidades.
3.  Represente qué profesores pueden impartir cada asignatura.
4.  Genere asignaciones de profesor, aula, día y hora.
5.  Compruebe las restricciones obligatorias acordadas.
6.  Construya un horario completo cuando exista una solución.
7.  Informe que no encontró solución cuando no exista una combinación
    válida.
8.  Permita validar un horario generado.

El MVP no necesita React, Tailwind CSS, SQLite ni una API. Primero se
demostrarán el modelo y el motor lógico.

## 4.2 Alcance intermedio propuesto para la versión final

Una vez validado el MVP, se recomienda incorporar:

-   Gestión de datos desde la aplicación web.
-   Persistencia en SQLite.
-   API HTTP en SWI-Prolog.
-   Visualización semanal del horario.
-   Justificación de las asignaciones.
-   Diagnóstico básico de causas frecuentes de imposibilidad.
-   Posibilidad de generar más de una alternativa, si el rendimiento lo
    permite.
-   Pruebas de escenarios válidos e inválidos.