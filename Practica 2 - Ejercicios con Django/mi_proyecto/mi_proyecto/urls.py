from django.contrib import admin
from django.contrib.auth.views import LogoutView
from django.urls import path

from mi_app.views import (
    CrearTareaView,
    CustomLoginView,
    ListaTareasView,
    hello_world,
)

urlpatterns = [
    path('admin/', admin.site.urls),
    # Ejercicio 1
    path('hello/', hello_world, name='hello_world'),
    # Ejercicio 3
    path('tareas/', ListaTareasView.as_view(), name='lista_tareas'),
    # Ejercicio 4
    path('tareas/crear/', CrearTareaView.as_view(), name='crear_tarea'),
    # Ejercicio 5
    path('login/', CustomLoginView.as_view(), name='login'),
    path('logout/', LogoutView.as_view(), name='logout'),
]
