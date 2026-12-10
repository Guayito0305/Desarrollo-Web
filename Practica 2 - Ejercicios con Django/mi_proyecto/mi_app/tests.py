from django.contrib.auth.models import User
from django.test import TestCase
from django.urls import reverse

from .models import Tarea


class EjerciciosDjangoTests(TestCase):
    def setUp(self):
        self.user = User.objects.create_user('alumno', password='clave-segura-123')

    def test_ej1_hello_world(self):
        r = self.client.get('/hello/')
        self.assertContains(r, '¡Hola, mundo!')

    def test_ej2_modelo_tarea(self):
        t = Tarea.objects.create(titulo='Estudiar Django')
        self.assertEqual(str(t), 'Estudiar Django')
        self.assertFalse(t.completada)
        self.assertIsNotNone(t.fecha_creacion)

    def test_ej3_lista_tareas(self):
        Tarea.objects.create(titulo='Tarea A', completada=True)
        self.client.force_login(self.user)
        r = self.client.get(reverse('lista_tareas'))
        self.assertContains(r, 'Tarea A - Completada')

    def test_ej4_crear_tarea(self):
        self.client.force_login(self.user)
        r = self.client.post(reverse('crear_tarea'), {'titulo': 'Nueva', 'descripcion': 'x'})
        self.assertRedirects(r, reverse('lista_tareas'))
        self.assertTrue(Tarea.objects.filter(titulo='Nueva').exists())

    def test_ej5_vistas_protegidas(self):
        for name in ('lista_tareas', 'crear_tarea'):
            r = self.client.get(reverse(name))
            self.assertRedirects(r, f"{reverse('login')}?next={reverse(name)}")

    def test_ej5_login(self):
        r = self.client.post(reverse('login'), {'username': 'alumno', 'password': 'clave-segura-123'})
        self.assertRedirects(r, reverse('lista_tareas'))
