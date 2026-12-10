from django import forms

from .models import Tarea


# Ejercicio 4: Formularios
class TareaForm(forms.ModelForm):
    class Meta:
        model = Tarea
        fields = ['titulo', 'descripcion']
