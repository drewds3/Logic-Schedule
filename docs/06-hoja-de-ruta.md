# Hoja de ruta

## Fases de desarrollo

### Fase 1 — MVP en Prolog (completada)

- [x] Motor de generación de horarios ejecutado desde consola
- [x] Representación de profesores, asignaturas, aulas y disponibilidades
- [x] Cada profesor imparte una sola asignatura; una asignatura puede tener varios profesores
- [x] Generación de asignaciones de profesor, aula, día y bloque horario
- [x] Comprobación de restricciones obligatorias
- [x] Construir un horario completo cuando exista una solución
- [x] Informar que no encontró solución cuando no exista una combinación válida
- [x] Múltiples soluciones mediante backtracking

### Fase 2 — Validación del modelo y documentación (completada)

- [x] Pruebas unitarias con plunit
- [x] Pruebas de escenarios válidos e inválidos
- [x] Justificación de asignaciones
- [x] Documentar el proyecto y actualizar el readme

### Fase 3 — Ampliar el motor (completada)

- [x] Adición de año escolar y restricciones correspondientes
- [x] Adición de horario de almuerzo
- [x] Prioridad de horarios por año escolar
- [x] Varios profesores por asignatura
- [x] Otras restricciones lógicas menores
- [x] Documentar todas las reglas y restricciones actuales
- [x] Revisión de bugs, casos complejos y casos false
- [x] Actualizar tests, documentación y comentarios

### Fase 4 — Persistencia con SQLite

- [ ] Esquema de base de datos (`database/schema.sql`)
- [ ] Datos iniciales (`database/seed.sql`)
- [ ] Módulo de persistencia (`prolog/persistencia/sqlite.pl`)
- [ ] Carga y guardado de profesores, asignaturas, aulas y disponibilidad

### Fase 5 — API HTTP en SWI-Prolog

- [ ] Servidor HTTP (`prolog/api/servidor.pl`)
- [ ] Rutas para consultar y guardar datos del dominio
- [ ] Ruta para generar horarios y devolver resultados JSON
- [ ] Ruta para obtener justificaciones

### Fase 6 — Interfaz web (React + Tailwind CSS)

- [ ] Aplicación React (`frontend/`)
- [ ] Formularios para introducir profesores, asignaturas, aulas y disponibilidad
- [ ] Visualización semanal del horario
- [ ] Visualización de justificaciones y diagnósticos
- [ ] Conexión con la API HTTP de Prolog