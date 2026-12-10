from django.contrib.auth.mixins import LoginRequiredMixin
from django.contrib.auth.views import LoginView
from django.http import HttpResponse
from django.urls import reverse_lazy
from django.views.generic import ListView
from django.views.generic.edit import CreateView

from .forms import TareaForm
from .models import Tarea


# Ejercicio 1: vista simple "Hello World"
def hello_world(request):
    return HttpResponse("¡Hola, mundo!")


# Ejercicio 3: vista basada en clase (protegida en el Ejercicio 5)
class ListaTareasView(LoginRequiredMixin, ListView):
    model = Tarea
    template_name = 'lista_tareas.html'
    context_object_name = 'tareas'


# Ejercicio 4: crear tareas con un formulario (protegida en el Ejercicio 5)
class CrearTareaView(LoginRequiredMixin, CreateView):
    model = Tarea
    form_class = TareaForm
    template_name = 'crear_tarea.html'
    success_url = reverse_lazy('lista_tareas')


# Ejercicio 5: login
class CustomLoginView(LoginView):
    template_name = 'login.html'
    # LoginView redirige a LOGIN_REDIRECT_URL (definido en settings.py)
    next_page = reverse_lazy('lista_tareas')
