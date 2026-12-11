from decimal import Decimal

import pytest

from practica_cookiecutter.catalogo.models import Producto

pytestmark = pytest.mark.django_db


def test_producto_str_y_valores_por_defecto():
    producto = Producto.objects.create(nombre="Teclado", precio=Decimal("499.90"))
    assert str(producto) == "Teclado"
    assert producto.disponible is True
    assert producto.creado is not None


def test_productos_ordenados_por_nombre():
    Producto.objects.create(nombre="Mouse", precio=Decimal("199.00"))
    Producto.objects.create(nombre="Audífonos", precio=Decimal("350.00"))
    assert list(Producto.objects.values_list("nombre", flat=True)) == ["Audífonos", "Mouse"]
