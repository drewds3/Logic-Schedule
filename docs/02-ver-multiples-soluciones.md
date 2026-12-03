# Ver múltiples soluciones

Por defecto, el motor genera una solución y se detiene. Para ver otra solución distinta, presiona **`;`** (punto y coma) en la consola de SWI-Prolog:

```prolog
?- [prolog/motor/salida].
?- ejecutar.
;   % <-- presiona punto y coma para ver la siguiente solución
.   % <-- presiona punto para detenerte
```

Puedes hacer lo mismo con `ejecutar_justificado` para ver alternativas junto con su justificación:

```prolog
?- ejecutar_justificado.
;   % siguiente solución con justificación
```

Cada vez que presiones `;`, Prolog hace backtracking y prueba otra combinación válida de profesor–aula–día–bloque. Presiona `.` para detenerte cuando quieras.