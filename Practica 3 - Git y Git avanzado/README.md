# Práctica 3 — Git y Git avanzado

Ejercicios de los tutoriales [`curso_git`](https://github.com/lrioscoutino/curso-python/tree/main/curso_git) y [`git_avanzado`](https://github.com/lrioscoutino/curso-python/tree/main/git_avanzado). Cada ejercicio se ejecutó en su propio repositorio de prueba; la carpeta `evidencias/` guarda la salida completa de la terminal (cada comando aparece precedido de `$`).

## curso_git

| Ejercicio | Evidencia |
| :--- | :--- |
| 1. Flujo completo básico (commits, rama `mejoras-ui`, merge) | [basico_ej1.txt](evidencias/basico_ej1.txt) |
| 2. Colaboración con repositorio propio: clone, rama, push y conflicto resuelto | [basico_ej2.txt](evidencias/basico_ej2.txt) |
| 3. Historial y navegación (`log`, detached HEAD, rama desde commit, `diff`) | [basico_ej3.txt](evidencias/basico_ej3.txt) |
| 4. Recuperación de errores (`reset --soft`/mixed/`--hard`, `revert`, `reflog`) | [basico_ej4.txt](evidencias/basico_ej4.txt) |
| 5. Git Flow introductorio (feature, release y tag `v1.1.0`) | [basico_ej5.txt](evidencias/basico_ej5.txt) |

## git_avanzado

| Ejercicio | Evidencia |
| :--- | :--- |
| 1. Commits atómicos con `git add -p` | [avanzado_ej1.txt](evidencias/avanzado_ej1.txt) |
| 2. Reescribir un historial desordenado | [respuestas_escritas.md](respuestas_escritas.md#ejercicio-2--reescribir-un-historial-desordenado) |
| 3. Git Flow completo con hotfix desde el tag `v1.1.0` | [avanzado_ej3.txt](evidencias/avanzado_ej3.txt) |
| 4. Nombrar ramas correctamente | [respuestas_escritas.md](respuestas_escritas.md#ejercicio-4--nombrar-ramas-correctamente) |
| 5. Backport con `cherry-pick` (`v1.0.0` → `v1.0.1`) | [avanzado_ej5.txt](evidencias/avanzado_ej5.txt) |
| 6. Discusión: flujo para 15 despliegues al día | [respuestas_escritas.md](respuestas_escritas.md#ejercicio-6--discusión-40-desarrolladores-15-despliegues-al-día) |
| Práctica tutorial paso a paso (hooks, `add -p`, release y hotfix) | [tutorial.txt](evidencias/tutorial.txt) · [preguntas de cierre](respuestas_escritas.md#preguntas-de-cierre-de-la-práctica-tutorial) |

## Notas

- **Ejercicio 2 de curso_git:** el "repositorio propio" se simuló con un repositorio bare local (`git init --bare`) en lugar de uno en GitHub; los comandos (`clone`, `push -u`, `push`) son los mismos.
- **Hook `pre-push` del tutorial:** sin un remoto configurado, `git push` falla con *No configured push destination* antes de ejecutar el hook. Para comprobarlo se agregó un remoto local; con él, el hook rechazó la rama `mi-feature-nueva` y aceptó `feature/checkout-descuentos`.
- **`git add -p`:** las respuestas interactivas se dieron por entrada estándar (`s`, `y`, `n`); en ambos ejercicios fue necesario `s` para partir el hunk.
- `correr_ejercicios.sh` reproduce todos los ejercicios: `bash correr_ejercicios.sh <ruta a curso-python/git_avanzado/ejemplos/hooks>`.
