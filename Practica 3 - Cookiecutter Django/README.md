# Práctica 3 — Creación de un proyecto con Cookiecutter Django

Guía: [practica_cookiecutter_django.md](https://github.com/lrioscoutino/curso-python/blob/main/desarrollo_web_avanzado/unidad_3/practica_cookiecutter_django.md) · Plantilla: [cookiecutter-django](https://github.com/cookiecutter/cookiecutter-django)

El proyecto generado está en [`practica_cookiecutter/`](practica_cookiecutter/). La salida de cada paso en la terminal está en [`evidencias/`](evidencias/) y las capturas en [`capturas/`](capturas/).

| Herramienta | Versión |
| :--- | :--- |
| Cookiecutter | 2.7.1 |
| Docker / Docker Compose | 29.10.1 / v5.8.1 (Docker Desktop en Windows con WSL 2) |
| Python (dentro del contenedor) | 3.14.2 |
| Django (dentro del contenedor) | 6.0.11 |
| PostgreSQL | 18 |

## Paso 1 y 2 — Instalación de Cookiecutter y generación del proyecto

Evidencia: [01_generacion.txt](evidencias/01_generacion.txt)

Respuestas que di a cada pregunta de la plantilla y por qué:

| Prompt | Respuesta | Por qué |
| :--- | :--- | :--- |
| `project_name` | `Practica Cookiecutter` | El nombre que sugiere la guía. |
| `project_slug` | `practica_cookiecutter` (automático) | Se genera del nombre; es el paquete Python y la carpeta del proyecto. |
| `description` | Práctica de Desarrollo Web Avanzado… | Aparece en el README y en `pyproject.toml`. |
| `author_name` | Diego Eduardo Vicente Cadena | Va en `LICENSE` y en los metadatos. |
| `domain_name`, `email` | `example.com`, `diego.vicente@example.com` | El repositorio es público; uso un dominio de ejemplo en vez de datos reales. |
| `open_source_license` | `MIT` | Licencia permisiva, la que sugiere la guía. |
| `username_type` | `username` | El login se hace con nombre de usuario, no con correo. |
| `timezone` | `America/Mexico_City` | Queda en `TIME_ZONE` para que las fechas se muestren en hora local. |
| `windows` | `y` | Desarrollo en Windows. |
| `editor` | `VS Code` | Agrega la configuración de *dev container* para VS Code. |
| `use_docker` | `y` | Genera `docker-compose.local.yml` y `docker-compose.production.yml`; todo corre en contenedores. |
| `postgresql_version` | `18` | La versión más reciente que ofrece la plantilla. |
| `cloud_provider` | `None` | No se usará AWS/GCP/Azure, así que no hace falta configurar credenciales. |
| `mail_service` | `Mailgun` | Solo deja variables configuradas; no se envían correos reales. |
| `use_async` | `n` | No se necesita ASGI/websockets en esta práctica. |
| `rest_api` | `DRF` | Deja Django REST Framework configurado (equivale a `rest_framework` en la guía). |
| `frontend_pipeline` | `None` | Evita instalar Gulp/Webpack. |
| `use_celery` | `n` | No hacen falta workers en segundo plano. |
| `mail_catcher` | `Mailpit` | Captura en local los correos que manda Django (registro, recuperar contraseña) en http://localhost:8025. |
| `use_sentry`, `use_heroku` | `n` | Valores por defecto; no afectan el arranque local. |
| `use_whitenoise` | `y` | **Obligatorio** con `cloud_provider = None` (ver Ajustes). |
| `ci_tool` | `Github` | Genera el workflow de GitHub Actions en `.github/`. |
| `keep_local_envs_in_vcs` | `y` | Las variables de `.envs/.local/` (solo de desarrollo) se versionan; las de producción quedan fuera por `.gitignore`. |
| `debug` | `n` | Valor por defecto. |

## Paso 3 — Estructura generada

```
practica_cookiecutter/
├── config/
│   ├── settings/
│   │   ├── base.py          # settings compartidos (apps, middleware, BD, templates…)
│   │   ├── local.py         # desarrollo: DEBUG, debug toolbar, Mailpit
│   │   ├── production.py    # producción: seguridad, HTTPS, correo real, WhiteNoise
│   │   └── test.py          # pruebas: hasher rápido, correo en memoria
│   ├── urls.py              # urlconf raíz
│   ├── api_router.py        # rutas de la API (DRF)
│   └── wsgi.py              # entrypoint del servidor
├── practica_cookiecutter/   # paquete del proyecto (project_slug)
│   ├── users/               # app de usuarios incluida (modelo propio, vistas, API, pruebas)
│   ├── catalogo/            # app creada en esta práctica
│   ├── contrib/sites/       # migraciones de django.contrib.sites
│   ├── static/              # CSS, JS, imágenes, fuentes
│   └── templates/           # base.html, pages/, users/, account/ (allauth), errores 403/404/500
├── compose/                 # Dockerfiles y scripts de arranque (local/ y production/)
├── .envs/                   # variables de entorno por ambiente (.local/ y .production/)
├── docs/                    # documentación con Sphinx
├── locale/                  # traducciones
├── tests/                   # pruebas de los scripts del proyecto
├── docker-compose.local.yml
├── docker-compose.production.yml
├── pyproject.toml / uv.lock # dependencias (reemplazan a la carpeta requirements/)
├── manage.py
└── README.md
```

### Dónde vive cada parte del patrón MVT

| Capa | Dónde está | Ejemplo |
| :--- | :--- | :--- |
| **Modelo** | `practica_cookiecutter/<app>/models.py` | `users/models.py` define `User` (hereda de `AbstractUser`); `catalogo/models.py` define `Producto`. |
| **Vista** | `practica_cookiecutter/<app>/views.py` (y `api/views.py` para la API) | `users/views.py`: `UserDetailView`, `UserUpdateView`, `UserRedirectView`. |
| **Template** | `practica_cookiecutter/templates/` | `templates/users/user_detail.html`, `templates/pages/home.html`, `templates/base.html`. |
| **URLs** | `config/urls.py` (raíz) y `practica_cookiecutter/<app>/urls.py` | `config/urls.py` incluye `users.urls` en `/users/` y `allauth.urls` en `/accounts/`. |
| **Settings** | `config/settings/` | `base.py` + uno por ambiente. |

### ¿Por qué separar `local.py`, `production.py` y `test.py`?

Cada ambiente necesita una configuración distinta, y mezclarla en un solo `settings.py` obliga a llenar el archivo de `if DEBUG:` o, peor, a dejar credenciales escritas en el código. Con la separación:

- **`base.py`** tiene lo que es igual en todos lados (apps instaladas, middleware, templates, modelo de usuario). Los demás archivos lo importan y solo cambian lo necesario.
- **`local.py`** activa `DEBUG`, la Django Debug Toolbar, `runserver_plus` y el envío de correos a Mailpit. Es cómodo para programar, pero sería inseguro en producción.
- **`production.py`** desactiva `DEBUG` y activa HTTPS, cookies seguras, HSTS, WhiteNoise para archivos estáticos y el correo real (Mailgun). Lee todos los secretos de variables de entorno (`.envs/.production/`), nunca del código.
- **`test.py`** usa un *hasher* de contraseñas rápido y correo en memoria para que las pruebas corran rápido y sin efectos externos.

Así el mismo código corre en cada ambiente con solo cambiar `DJANGO_SETTINGS_MODULE` (por ejemplo, `pytest` usa `--ds=config.settings.test`), y los secretos de producción nunca quedan en el repositorio.

## Paso 4 — Levantar el proyecto con Docker

Evidencias: [02_build.txt](evidencias/02_build.txt) · [03_migrate_superusuario.txt](evidencias/03_migrate_superusuario.txt)

```bash
docker compose -f docker-compose.local.yml build
docker compose -f docker-compose.local.yml up -d
docker compose -f docker-compose.local.yml run --rm django python manage.py migrate
docker compose -f docker-compose.local.yml run --rm django python manage.py createsuperuser
```

Se levantaron tres contenedores: `django` (puerto 8000), `postgres` y `mailpit` (puerto 8025).

| Captura | Qué muestra |
| :--- | :--- |
| [01_inicio_con_debug_toolbar.jpg](capturas/01_inicio_con_debug_toolbar.jpg) | Página de inicio con la Django Debug Toolbar (solo en `local.py`) |
| [02_admin_login.jpg](capturas/02_admin_login.jpg) | `/admin/` pide iniciar sesión |
| [03_admin_sesion_iniciada.jpg](capturas/03_admin_sesion_iniciada.jpg) | **Admin con sesión iniciada** como superusuario |
| [04_inicio_sesion_iniciada.jpg](capturas/04_inicio_sesion_iniciada.jpg) | Inicio con sesión iniciada (menú *My Profile* / *Cerrar sesión*) |
| [05_admin_usuarios.jpg](capturas/05_admin_usuarios.jpg) | Lista de usuarios con el superusuario `admin` |
| [06_admin_catalogo_productos.jpg](capturas/06_admin_catalogo_productos.jpg) | Productos de la app `catalogo` en el admin |

## Paso 5 — Pruebas con pytest

Evidencias: [04_pytest.txt](evidencias/04_pytest.txt) (30 pruebas de la plantilla) · [06_pytest_final.txt](evidencias/06_pytest_final.txt) (32 pruebas con `catalogo`)

```bash
docker compose -f docker-compose.local.yml run --rm django pytest
```

Resultado final: **32 passed**. Las pruebas que trae la plantilla para la app `users` comprueban:

- **Modelo** (`test_models.py`): que `get_absolute_url()` de un usuario regrese `/users/<username>/`.
- **URLs** (`test_urls.py`): que las rutas `detail`, `update` y `redirect` resuelvan a las direcciones esperadas y viceversa.
- **Vistas** (`test_views.py`): que el perfil solo se vea con sesión iniciada (sin sesión redirige al login), que la edición guarde los cambios y muestre un mensaje, y que la redirección lleve al perfil del usuario.
- **Formularios** (`test_forms.py`): que no se pueda registrar un nombre de usuario repetido.
- **Admin** (`test_admin.py`): que la lista, la búsqueda, el alta y el detalle de usuarios funcionen en el admin, y que el login del admin pase por allauth.
- **API** (`api/`): que el endpoint `/api/users/` y `/api/users/me/` respondan, que el usuario solo vea su propia información, y que la documentación OpenAPI solo sea visible para administradores.

Además, `tests/test_merge_production_dotenvs_in_dotenv.py` prueba el script que une los archivos `.envs/.production/*` en un solo `.env`. Los usuarios de prueba se crean con *factories* (`users/tests/factories.py`) y el fixture `user` de `conftest.py`.

## Actividad — App nueva `catalogo`

Evidencia: [05_app_catalogo.txt](evidencias/05_app_catalogo.txt)

Siguiendo la convención de la plantilla, las apps propias van **dentro del paquete `practica_cookiecutter/`**, junto a `users`, y se registran con su ruta completa:

1. `docker compose -f docker-compose.local.yml run --rm django python manage.py startapp catalogo`
2. Mover la carpeta: `mv catalogo practica_cookiecutter/catalogo`
3. En `catalogo/apps.py`: `name = "practica_cookiecutter.catalogo"`
4. Agregarla a `LOCAL_APPS` en `config/settings/base.py`

Le agregué un modelo `Producto` (nombre, precio, disponible, fecha de creación), su registro en el admin, la migración `0001_initial` y dos pruebas en `catalogo/tests/test_models.py`, siguiendo la misma organización de pruebas que `users`.

## Paso 6 — Apagar el stack

Evidencia: [07_down.txt](evidencias/07_down.txt)

```bash
docker compose -f docker-compose.local.yml down
```

## Ajustes respecto a la guía

- **WhiteNoise obligatorio:** con `cloud_provider = None`, la plantilla rechaza `use_whitenoise = n` (*"You should either use Whitenoise or select a Cloud Provider to serve static files"*). Hay que responder `y`.
- **Docker desde la generación:** con `use_docker = y`, la plantilla instala las dependencias con `uv` dentro de un contenedor Docker al terminar de generar, así que Docker ya debe estar corriendo desde el Paso 2.
- **No existe `requirements/`:** la versión actual de la plantilla administra las dependencias con `pyproject.toml` y `uv.lock`.
- **Nombre del prompt de API:** la guía lo llama `rest_framework`; en la plantilla actual es `rest_api` con opciones `None`, `DRF` y `Django Ninja`.
- **`startapp` dentro del paquete:** `startapp catalogo practica_cookiecutter/catalogo` falla con *"'catalogo' conflicts with the name of an existing Python module"*, porque `manage.py` agrega `practica_cookiecutter/` al `sys.path`. Se crea en la raíz y se mueve, como indica la documentación de cookiecutter-django.

## Cómo volver a levantarlo

```bash
cd practica_cookiecutter
docker compose -f docker-compose.local.yml up -d --build
docker compose -f docker-compose.local.yml run --rm django python manage.py createsuperuser
```

Abrir http://localhost:8000 y http://localhost:8000/admin/.
