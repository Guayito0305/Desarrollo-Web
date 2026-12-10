#!/usr/bin/env bash
# Ejecuta los ejercicios de curso_git y git_avanzado y guarda la salida de cada uno
# en evidencias/<nombre>.txt (cada comando aparece precedido de "$ ").
#
# Uso: bash correr_ejercicios.sh <ruta a curso-python/git_avanzado/ejemplos/hooks>

HOOKS="$(cd "$1" && pwd)"
BASE="$(cd "$(dirname "$0")" && pwd)"
TRABAJO="${TRABAJO_DIR:-$BASE/repos}"
EVID="$BASE/evidencias"
mkdir -p "$TRABAJO" "$EVID"

# Configuración solo para este proceso (no toca ~/.gitconfig)
export GIT_CONFIG_COUNT=4
export GIT_CONFIG_KEY_0=core.autocrlf  GIT_CONFIG_VALUE_0=false
export GIT_CONFIG_KEY_1=color.ui       GIT_CONFIG_VALUE_1=never
export GIT_CONFIG_KEY_2=init.defaultBranch GIT_CONFIG_VALUE_2=main
export GIT_CONFIG_KEY_3=advice.detachedHead GIT_CONFIG_VALUE_3=true
export GIT_PAGER=cat PAGER=cat
export NOMBRE="Diego Eduardo Vicente Cadena"
export GIT_AUTHOR_NAME="$NOMBRE" GIT_COMMITTER_NAME="$NOMBRE"

run() { printf '\n$ %s\n' "$*"; eval "$@" 2>&1; }
titulo() { printf '\n==================== %s ====================\n' "$*"; }

nuevo() { # nuevo <carpeta>: crea un repo limpio en repos/<carpeta>
    rm -rf "${TRABAJO:?}/$1"; mkdir -p "$TRABAJO/$1"; cd "$TRABAJO/$1" || exit 1
}

# ---------------------------------------------------------------- curso_git
basico_ej1() {
    nuevo tienda-online
    titulo "curso_git · Ejercicio 1 — Flujo completo básico"
    run git init -b main
    run 'echo "<!DOCTYPE html>" > index.html'
    run 'echo "<html><head><title>Tienda Online</title></head>" >> index.html'
    run 'echo "<body><h1>Bienvenido a nuestra tienda</h1></body></html>" >> index.html'
    run 'echo "body { font-family: Arial; }" > style.css'
    run 'echo "h1 { color: blue; }" >> style.css'
    run "echo \"console.log('Tienda online cargada');\" > script.js"
    run git add index.html;  run git commit -m '"Añade estructura HTML básica"'
    run git add style.css;   run git commit -m '"Añade estilos CSS básicos"'
    run git add script.js;   run git commit -m '"Añade funcionalidad JavaScript"'
    run git switch -c mejoras-ui
    run 'echo "h1 { color: #2c3e50; text-align: center; }" >> style.css'
    run 'echo ".container { max-width: 1200px; margin: 0 auto; }" >> style.css'
    run git add style.css
    run git commit -m '"Mejora estilos de la interfaz de usuario"'
    run git switch main
    run git merge mejoras-ui
    run git branch -d mejoras-ui
    run git log --oneline --graph
}

basico_ej2() {
    # "GitHub" simulado con un repositorio bare local (ver nota en el reporte)
    rm -rf "$TRABAJO/mi-repo-practica.git" "$TRABAJO/mi-repo-practica"
    titulo "curso_git · Ejercicio 2 — Colaboración con un repositorio propio"
    cd "$TRABAJO" || exit 1
    run git init --bare -b main mi-repo-practica.git
    run git clone mi-repo-practica.git mi-repo-practica
    cd mi-repo-practica || exit 1
    run git switch -c feature/diego-vicente
    run "cat > mi-perfil.md << 'EOF'
# Diego Eduardo Vicente Cadena

## Información personal
- Nombre: Diego Eduardo Vicente Cadena
- Carrera: Ingeniería en Sistemas Computacionales
- Tecnologías: Python, Django, Git
EOF"
    run git add mi-perfil.md
    run git commit -m '"Añade perfil de Diego Vicente"'
    run git push -u origin feature/diego-vicente
    run git switch -c feature/contacto-email
    run 'echo "Contacto: diego@ejemplo.com" >> mi-perfil.md'
    run git add mi-perfil.md
    run git commit -m '"Añade email de contacto"'
    run git switch feature/diego-vicente
    run git switch -c feature/contacto-telefono
    run 'echo "Contacto: +52 961 000 0000" >> mi-perfil.md'
    run git add mi-perfil.md
    run git commit -m '"Añade teléfono de contacto"'
    run git switch feature/diego-vicente
    run git merge feature/contacto-email --no-edit
    run git merge feature/contacto-telefono --no-edit
    run git status --short
    run cat mi-perfil.md
    # Resolver: conservar ambos datos de contacto
    run "cat > mi-perfil.md << 'EOF'
# Diego Eduardo Vicente Cadena

## Información personal
- Nombre: Diego Eduardo Vicente Cadena
- Carrera: Ingeniería en Sistemas Computacionales
- Tecnologías: Python, Django, Git
Contacto: diego@ejemplo.com
Teléfono: +52 961 000 0000
EOF"
    run git add mi-perfil.md
    run git commit -m '"Resuelve conflicto de información de contacto"'
    run git push
    run git log --oneline --graph --all
}

basico_ej3() {
    nuevo proyecto-historial
    titulo "curso_git · Ejercicio 3 — Historial y navegación"
    run git init -b main
    run 'echo "# Proyecto de Historial" > README.md'; run git add README.md; run git commit -q -m '"Commit 1: Añade README inicial"'
    run mkdir src
    run "echo \"console.log('Hola mundo');\" > src/main.js"; run git add src/main.js; run git commit -q -m '"Commit 2: Añade archivo principal"'
    run "echo \"function saludar() { return 'Hola'; }\" >> src/main.js"; run git add src/main.js; run git commit -q -m '"Commit 3: Añade función saludar"'
    run 'echo "body { margin: 0; }" > src/styles.css'; run git add src/styles.css; run git commit -q -m '"Commit 4: Añade estilos CSS"'
    run 'echo "## Instalación" >> README.md'; run git add README.md; run git commit -q -m '"Commit 5: Actualiza documentación"'
    run mkdir tests
    run 'echo "// Tests placeholder" > tests/main.test.js'; run git add tests/main.test.js; run git commit -q -m '"Commit 6: Añade estructura de tests"'
    run "echo \"function despedir() { return 'Adiós'; }\" >> src/main.js"; run git add src/main.js; run git commit -q -m '"Commit 7: Añade función despedir"'
    run 'echo ".container { width: 100%; }" >> src/styles.css'; run git add src/styles.css; run git commit -q -m '"Commit 8: Mejora estilos CSS"'
    run 'echo "## Uso" >> README.md'; run git add README.md; run git commit -q -m '"Commit 9: Añade sección de uso"'
    run 'echo "module.exports = { saludar, despedir };" >> src/main.js'; run git add src/main.js; run git commit -q -m '"Commit 10: Añade exports"'
    run git log --oneline
    run git log --graph --all --oneline
    run git log --author='"Diego"' --oneline
    run git log --stat -2
    run git log -p -1
    run git checkout HEAD~5
    run git log --oneline -n 3
    run git switch main
    run "COMMIT_HASH=\$(git log --oneline | sed -n '7p' | cut -d' ' -f1); echo \$COMMIT_HASH"
    run 'git switch -c rama-desde-commit7 "$COMMIT_HASH"'
    run git log --oneline -n 3
    run git switch main
    run git diff HEAD~3
    run git diff HEAD~5 HEAD~2
    run git diff --stat HEAD~3
    run git diff --name-only HEAD~3
}

basico_ej4() {
    nuevo recuperacion-errores
    titulo "curso_git · Ejercicio 4 — Recuperación de errores"
    run git init -b main
    run 'echo "v1" > archivo.txt'; run git add archivo.txt; run git commit -m '"Commit 1"'
    run 'echo "v2" > archivo.txt'; run git add archivo.txt; run git commit -m '"Commit 2"'
    run 'echo "v3" > archivo.txt'; run git add archivo.txt; run git commit -m '"Commit 3 (problemático)"'
    printf '\n# A) --soft\n'
    run git switch -c demo-soft
    run git reset --soft HEAD~1
    run git status --short
    run git log --oneline
    run git reset --hard -q
    printf '\n# B) mixed (default)\n'
    run git switch main
    run git switch -c demo-mixed
    run git reset HEAD~1
    run git status --short
    run git log --oneline
    run git reset --hard -q
    printf '\n# C) --hard\n'
    run git switch main
    run git switch -c demo-hard
    run git reset --hard HEAD~1
    run git status --short
    run git log --oneline
    printf '\n# Revert\n'
    run git switch main
    run git revert HEAD --no-edit
    run git log --oneline
    printf '\n# Pérdida accidental y recuperación con reflog\n'
    run git reset --hard HEAD~1
    run git log --oneline
    run git reflog
    run "LOST_COMMIT=\$(git reflog | grep 'Revert' | head -1 | cut -d' ' -f1); echo \$LOST_COMMIT"
    run 'git switch -c recuperado "$LOST_COMMIT"'
    run git log --oneline -1
    run cat archivo.txt
}

basico_ej5() {
    nuevo proyecto-gitflow
    titulo "curso_git · Ejercicio 5 — Flujo tipo Git Flow (introducción)"
    run git init -b main
    run 'echo "# Proyecto Git Flow" > README.md'; run git add README.md; run git commit -m '"Commit inicial del proyecto"'
    run git switch -c develop
    run git switch -c feature/sistema-usuarios
    run mkdir src
    run "echo \"class Usuario { constructor(nombre) { this.nombre = nombre; } }\" > src/usuario.js"
    run git add src/usuario.js; run git commit -m '"Añade clase Usuario"'
    run git switch develop
    run git merge feature/sistema-usuarios --no-ff --no-edit
    run git branch -d feature/sistema-usuarios
    run git switch -c release/v1.1.0
    run 'echo "1.1.0" > VERSION'; run git add VERSION; run git commit -m '"Prepara release v1.1.0"'
    run git switch main
    run git merge release/v1.1.0 --no-ff --no-edit
    run git tag -a v1.1.0 -m '"Release v1.1.0"'
    run git switch develop
    run git merge release/v1.1.0 --no-ff --no-edit
    run git branch -d release/v1.1.0
    run git log --graph --all --oneline --decorate
    run git tag -l
}

# ---------------------------------------------------------------- git_avanzado
avanzado_ej1() {
    nuevo practica-commits
    titulo "git_avanzado · Ejercicio 1 — Commits atómicos con git add -p"
    run git init -b main
    run "cat > calculadora.py << 'EOF'
def sumar(a, b):
    \"\"\"Retorna la suam de a y b.\"\"\"
    return a + b


def restar(a, b):
    \"\"\"Retorna la resta de a menos b.\"\"\"
    return a - b
EOF"
    run git add calculadora.py
    run git commit -m '"feat: agrega funciones sumar y restar"'
    run "cat > calculadora.py << 'EOF'
def sumar(a, b):
    \"\"\"Retorna la suma de a y b.\"\"\"
    return a + b


def restar(a, b):
    \"\"\"Retorna la resta de a menos b.\"\"\"
    return a - b


def multiplicar(a, b):
    \"\"\"Retorna el producto de a y b.\"\"\"
    return a * b
EOF"
    run git diff
    printf '\n# git add -p: "s" parte el hunk, "y" al typo y "n" a multiplicar\n'
    run "printf 's\ny\nn\n' | git add -p calculadora.py"
    run git status --short
    run git commit -m '"docs: corrige typo en docstring de sumar"'
    run git add calculadora.py
    run git commit -m '"feat: agrega función multiplicar"'
    run git log -p
}

avanzado_ej3() {
    nuevo gitflow-completo
    titulo "git_avanzado · Ejercicio 3 — Simular Git Flow completo"
    run git init -b main
    run 'echo "# Sistema de reportes" > README.md'; run git add README.md; run git commit -m '"docs: agrega README inicial"'
    run git switch -c develop
    printf '\n# 2. Feature desde develop\n'
    run git switch -c feature/exportar-pdf
    run "printf 'def exportar_pdf(datos):\n    return f\"PDF con {len(datos)} filas\"\n' > exportar.py"
    run git add exportar.py; run git commit -m '"feat(reportes): agrega exportación a PDF"'
    run git switch develop
    run git merge --no-ff --no-edit feature/exportar-pdf
    run git branch -d feature/exportar-pdf
    printf '\n# 3. Release con fix de última hora\n'
    run git switch -c release/1.1.0
    run 'echo "1.1.0" > VERSION'; run git add VERSION; run git commit -m '"chore(release): prepara versión 1.1.0"'
    run "printf 'def exportar_pdf(datos):\n    datos = datos or []\n    return f\"PDF con {len(datos)} filas\"\n' > exportar.py"
    run git add exportar.py; run git commit -m '"fix(reportes): acepta datos vacíos al exportar"'
    printf '\n# 4. Cerrar la release en main (tag v1.1.0) y en develop\n'
    run git switch main
    run git merge --no-ff --no-edit release/1.1.0
    run git tag -a v1.1.0 -m '"Release 1.1.0"'
    run git switch develop
    run git merge --no-ff --no-edit release/1.1.0
    run git branch -d release/1.1.0
    printf '\n# Trabajo nuevo en develop que todavía NO debe ir a producción\n'
    run git switch -c feature/graficas
    run "echo 'def grafica(): pass  # en desarrollo' > graficas.py"
    run git add graficas.py; run git commit -m '"feat(reportes): agrega gráficas (en desarrollo)"'
    run git switch develop
    run git merge --no-ff --no-edit feature/graficas
    run git branch -d feature/graficas
    printf '\n# 5. Hotfix desde el TAG v1.1.0 (no desde develop)\n'
    run git switch -c hotfix/prod-crash v1.1.0
    run "printf 'def exportar_pdf(datos):\n    datos = datos or []\n    if not isinstance(datos, list):\n        datos = list(datos)\n    return f\"PDF con {len(datos)} filas\"\n' > exportar.py"
    run git add exportar.py; run git commit -m '"fix(reportes): evita crash al exportar datos que no son lista"'
    run 'echo "1.1.1" > VERSION'; run git add VERSION; run git commit -m '"chore(release): sube versión a 1.1.1"'
    run git switch main
    run git merge --no-ff --no-edit hotfix/prod-crash
    run git tag -a v1.1.1 -m '"Hotfix 1.1.1"'
    run git switch develop
    run git merge --no-ff --no-edit hotfix/prod-crash
    run git status --short
    run git branch -d hotfix/prod-crash
    printf '\n# 6. Verificar topología y contenido de cada versión\n'
    run git log --graph --all --oneline --decorate
    run git tag -l
    run git show v1.1.1:graficas.py
    run git show develop:graficas.py
    run git show v1.1.1:VERSION
}

avanzado_ej5() {
    nuevo backport-cherry-pick
    titulo "git_avanzado · Ejercicio 5 — Backport con cherry-pick"
    run git init -b main
    run "printf 'def login(usuario, clave):\n    return usuario == \"admin\" and clave == \"1234\"\n' > auth.py"
    run git add auth.py; run git commit -m '"feat(auth): agrega login básico"'
    run 'echo "# App" > README.md'; run git add README.md; run git commit -m '"docs: agrega README"'
    run "printf 'def perfil(usuario):\n    return {\"usuario\": usuario}\n' > perfil.py"
    run git add perfil.py; run git commit -m '"feat(perfil): agrega perfil de usuario"'
    run git tag -a v1.0.0 -m '"Release 1.0.0"'
    printf '\n# 2. Rama de soporte de la versión 1.x desde el tag\n'
    run git switch -c release/1.x v1.0.0
    run git switch main
    printf '\n# Trabajo nuevo en main que NO debe llegar a 1.x\n'
    run "printf 'def notificaciones():\n    return []\n' > notificaciones.py"
    run git add notificaciones.py; run git commit -m '"feat(notificaciones): agrega notificaciones"'
    printf '\n# 3. Fix de seguridad en main\n'
    run "printf 'import hmac\n\n\ndef login(usuario, clave):\n    return usuario == \"admin\" and hmac.compare_digest(clave, \"1234\")\n' > auth.py"
    run git add auth.py; run git commit -m '"fix(auth): compara contraseñas en tiempo constante"'
    run "FIX=\$(git rev-parse --short HEAD); echo \$FIX"
    printf '\n# 4. Llevar SOLO ese commit a release/1.x\n'
    run git switch release/1.x
    run 'git cherry-pick -x "$FIX"'
    run git tag -a v1.0.1 -m '"Release 1.0.1: fix de seguridad en login"'
    printf '\n# 5. Verificación\n'
    run git log --graph --all --oneline --decorate
    run git show v1.0.1:auth.py
    run git show v1.0.1:notificaciones.py
    run git log -1 --format=%B v1.0.1
}

tutorial() {
    nuevo practica-tienda
    titulo "git_avanzado · Práctica tutorial paso a paso"
    printf '\n# Parte 1 — Preparar el terreno\n'
    run git init -b main
    run git config user.name '"Diego Eduardo Vicente Cadena"'
    run mkdir -p .git/hooks
    run cp "\"$HOOKS/commit-msg\"" .git/hooks/commit-msg
    run cp "\"$HOOKS/pre-push\"" .git/hooks/pre-push
    run chmod +x .git/hooks/commit-msg .git/hooks/pre-push
    run 'ls -l .git/hooks/commit-msg .git/hooks/pre-push'
    printf '\n# Parte 2 — Primer commit y prueba del hook commit-msg\n'
    run 'echo "# Tienda Online" > README.md'
    run git add README.md
    run git commit -m '"documentacion sin formato correcto"'
    run git commit -m '"docs: agrega README inicial"'
    run git log --oneline
    printf '\n# Parte 3 — Commits atómicos con git add -p\n'
    run "cat > carrito.py << 'EOF'
def agregar_item(carrito, item):
    carrito.append(item)
    return carrito
EOF"
    run git add carrito.py
    run git commit -m '"feat(carrito): agrega función para añadir items"'
    run "cat > carrito.py << 'EOF'
def agregar_item(carrito, item):
    \"\"\"Agrega un item al carrito y lo retorna.\"\"\"
    carrito.append(item)
    return carrito


def calcular_total(carrito):
    return sum(item[\"precio\"] for item in carrito)
EOF"
    run git diff carrito.py
    printf '\n# Los dos cambios salen en un solo hunk: "s" lo parte, "y" al docstring, "n" a calcular_total\n'
    run "printf 's\ny\nn\n' | git add -p carrito.py"
    run git status
    run git commit -m '"docs(carrito): documenta agregar_item"'
    run git add carrito.py
    run git commit -m '"feat(carrito): agrega cálculo de total"'
    run git log -p -2
    printf '\n# Parte 4 — Feature branch y hook pre-push\n'
    run git switch -c mi-feature-nueva
    run 'git push 2>&1 | head -5'
    printf '\n# Sin remoto, git se detiene antes de ejecutar el hook. Se agrega un remoto local para probarlo:\n'
    run git init --bare -q ../practica-tienda-remoto.git
    run git remote add origin ../practica-tienda-remoto.git
    run git push -u origin mi-feature-nueva
    run git branch -m feature/checkout-descuentos
    run "cat > descuentos.py << 'EOF'
def aplicar_descuento(total, porcentaje):
    return total * (1 - porcentaje / 100)
EOF"
    run git add descuentos.py
    run git commit -m '"feat(checkout): agrega cálculo de descuentos"'
    run git push -u origin feature/checkout-descuentos
    printf '\n# Parte 5 — Integrar la feature (estilo GitHub Flow)\n'
    run git switch main
    run git merge --no-ff --no-edit feature/checkout-descuentos
    run git branch -d feature/checkout-descuentos
    run git log --graph --oneline
    printf '\n# Parte 6 — Release taggeada (SemVer)\n'
    run git tag -a v1.0.0 -m '"Release 1.0.0: carrito y checkout con descuentos"'
    printf '\n# Parte 7 — Feature que NO debe salir todavía\n'
    run git switch -c feature/reportes-avanzados
    run 'echo "def reporte_mensual(): pass" > reportes.py'
    run git add reportes.py
    run git commit -m '"feat(reportes): wip de reportes mensuales, incompleto"'
    printf '\n# Parte 8 — Hotfix desde el TAG\n'
    run git switch main
    run git switch -c hotfix/carrito-vacio v1.0.0
    run "cat > carrito.py << 'EOF'
def agregar_item(carrito, item):
    \"\"\"Agrega un item al carrito y lo retorna.\"\"\"
    carrito.append(item)
    return carrito


def calcular_total(carrito):
    if not carrito:
        return 0
    return sum(item[\"precio\"] for item in carrito)
EOF"
    run git add carrito.py
    run git commit -m '"fix(carrito): evita error cuando el carrito está vacío"'
    run git switch main
    run git merge --no-ff --no-edit hotfix/carrito-vacio
    run git tag -a v1.0.1 -m '"Hotfix 1.0.1: corrige crash con carrito vacío"'
    run git branch -d hotfix/carrito-vacio
    run 'git show v1.0.1:reportes.py 2>&1'
    run git show feature/reportes-avanzados:reportes.py
    run 'git show v1.0.1:carrito.py | grep "if not carrito"'
    printf '\n# Cierre\n'
    run git log --graph --oneline --all
    run git tag -l
}

for f in ${EJERCICIOS:-basico_ej1 basico_ej2 basico_ej3 basico_ej4 basico_ej5 avanzado_ej1 avanzado_ej3 avanzado_ej5 tutorial}; do
    ( "$f" ) > "$EVID/$f.txt" 2>&1
    echo "listo: $f"
done
