# Práctica 2: Ejercicios con Django

Solución de los 5 ejercicios de la guía `ejercicios_django`.

| Ejercicio | Dónde está | URL |
| :--- | :--- | :--- |
| 1. Hello World | `mi_app/views.py` (`hello_world`) | `/hello/` |
| 2. Modelos y migraciones | `mi_app/models.py`, `mi_app/migrations/0001_initial.py` | — |
| 3. Vistas basadas en clases y templates | `ListaTareasView`, `templates/lista_tareas.html` | `/tareas/` |
| 4. Formularios | `mi_app/forms.py`, `CrearTareaView`, `templates/crear_tarea.html` | `/tareas/crear/` |
| 5. Autenticación | `CustomLoginView`, `templates/login.html`, `LoginRequiredMixin` | `/login/` |

## Cómo ejecutarlo

```bash
python -m venv .venv
# Windows: .venv\Scripts\activate   |   Linux/macOS: source .venv/bin/activate
pip install -r requirements.txt
python manage.py migrate
python manage.py createsuperuser
python manage.py runserver
```

Luego abre http://localhost:8000/hello/ y http://localhost:8000/tareas/
(te pedirá iniciar sesión con el usuario que creaste).

## Pruebas

```bash
python manage.py test mi_app
```
