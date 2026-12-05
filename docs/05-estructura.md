# Estructura del proyecto

```
Logic Schedule/
├── prolog/
│   ├── dominio/          hechos de dominio (días, bloques, asignaturas, profesores, aulas)
│   ├── motor/            generador de horarios y salida por consola
│   └── explicaciones/    justificación de las asignaciones generadas
├── tests/
│   └── prolog/           pruebas del sistema (plunit)
├── docs/                 documentación detallada del proyecto
├── database/             pendiente (SQLite)
├── frontend/             pendiente (React + Tailwind CSS)
└── README.md
```

## Módulos principales

### `prolog/dominio/`
- `calendario.pl` — días (lunes a viernes) y bloques horarios (6 bloques de 80′ + 5′, 09:15–17:40)
- `asignaturas.pl` — asignaturas con frecuencia semanal (1–3)
- `profesores.pl` — profesores (cada uno imparte una sola asignatura; una asignatura puede tener hasta 3) y disponibilidad restringida
- `aulas.pl` — aulas (hasta 9, sin capacidad ni equipamiento especial)
- `cargar_dominio.pl` — carga todos los módulos de dominio de un golpe

### `prolog/motor/`
- `generador.pl` — motor de backtracking que asigna profesor, aula, día y bloque a cada asignatura
- `salida.pl` — presentación del horario por consola (`ejecutar`, `ejecutar_justificado`)

### `prolog/explicaciones/`
- `justificacion.pl` — justificación por clase con el motivo de su colocación, resumen calculado y coincidencias de día-bloque con aulas distintas
