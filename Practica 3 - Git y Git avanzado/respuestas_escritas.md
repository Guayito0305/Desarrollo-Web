# Respuestas de los ejercicios escritos (git_avanzado)

## Ejercicio 2 — Reescribir un historial desordenado

Historial original:

```
a1b2c3d cambios
e4f5g6h fix
h7i8j9k mas cambios y el readme
k1l2m3n arreglado
```

**Preguntas que le haría al autor:**

1. ¿Qué problema o funcionalidad motivó cada commit? ¿Hay un ticket o issue relacionado?
2. En `fix` y `arreglado`: ¿qué bug se corrigió, en qué módulo y cómo se manifestaba?
3. En `mas cambios y el readme`: ¿qué otros cambios hay además del README? Si son de temas distintos, ¿se pueden separar en commits atómicos?
4. ¿Algún cambio rompe compatibilidad (API, formato de datos, configuración)? Si sí, debe marcarse como `BREAKING CHANGE`.
5. ¿Se actualizó alguna dependencia o archivo de configuración del build?

**Cómo debieron verse los 4 commits:**

```
fix(formularios): valida campos vacíos antes de enviar
build(deps): actualiza reportlab a 4.1.0
docs(readme): corrige instrucciones de instalación
feat(reportes): agrega exportación de reportes a PDF
```

## Ejercicio 4 — Nombrar ramas correctamente

| Nombre original | Nombre corregido | Problema del original |
| :--- | :--- | :--- |
| `Mi-Feature-De-Login` | `feature/login` (o `feature/PROJ-XXX-login`) | Mayúsculas, sin prefijo de tipo, "Mi" no aporta nada |
| `bug_fix_2` | `fix/PROJ-XXX-descripcion-del-bug` | No dice qué bug es; guiones bajos en lugar de kebab-case |
| `juan_trabajo_en_progreso` | `feature/PROJ-XXX-nombre-descriptivo` | Lleva el nombre de una persona y no describe el cambio |
| `RELEASE-2.0` | `release/v2.0.0` | Mayúsculas y versión incompleta según SemVer |

## Ejercicio 6 — Discusión: 40 desarrolladores, 15 despliegues al día

1. **¿Qué flujo encaja mejor?** Trunk-Based Development. Con 15 despliegues al día, las ramas de larga duración de Git Flow (`develop` y `release/*`) acumulan divergencia y por eso aparecen los conflictos frecuentes. Integrar cambios pequeños directo a `main` varias veces al día mantiene las diferencias chicas.
2. **¿Qué cambiar en testing/CI?** Un CI rápido (minutos) que corra en cada push y bloquee la integración si falla, alta cobertura de pruebas automáticas (unitarias e integración), revisiones de código cortas y frecuentes, y despliegue automatizado con posibilidad de rollback rápido.
3. **¿Qué rol juegan los feature flags?** Permiten fusionar a `main` código incompleto sin exponerlo a los usuarios: la funcionalidad se activa solo cuando está lista (o para un grupo pequeño primero). Así se elimina la necesidad de ramas largas durante la transición y se separa "desplegar" de "liberar".

## Preguntas de cierre de la práctica tutorial

1. **¿Qué habría pasado si el hotfix se creaba desde `main` con `feature/reportes-avanzados` ya fusionada?** El hotfix habría heredado el código incompleto de reportes. Al fusionarlo a `main` y taggearlo como `v1.0.1`, ese trabajo a medio hacer habría llegado a producción junto con el arreglo. Crear el hotfix desde el tag `v1.0.0` garantiza que solo contiene lo que ya estaba en producción más el arreglo.
2. **¿Por qué el tag es `v1.0.1` y no `v1.1.0`?** Porque el cambio es un `fix`: corrige un error sin agregar funcionalidad nueva ni romper compatibilidad. En SemVer eso sube solo el número PATCH. MINOR (`1.1.0`) es para funcionalidad nueva compatible (`feat`).
3. **¿Y si se cambiaba la firma de `calcular_total` de forma incompatible?** El commit tendría que marcarse como cambio que rompe compatibilidad, por ejemplo `feat(carrito)!: cambia la firma de calcular_total` con un pie `BREAKING CHANGE: calcular_total ahora recibe ...`. La versión subiría MAJOR: de `1.0.0` a `2.0.0`.
