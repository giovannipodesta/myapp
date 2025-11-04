# Configuración de GitHub

Guía paso a paso para publicar este repositorio en GitHub.

## Paso 1: Crear Repositorio en GitHub

1. Ve a [GitHub](https://github.com)
2. Haz clic en el botón **"New"** o **"+"** → **"New repository"**
3. Configura el repositorio:
   - **Repository name**: `myapp` (o el nombre que prefieras)
   - **Description**: "Flutter application template with clean architecture"
   - **Visibility**: ✅ **Public**
   - **NO** marques "Initialize this repository with a README" (ya tenemos uno)
   - **NO** agregues .gitignore ni license (ya los tenemos)
4. Haz clic en **"Create repository"**

## Paso 2: Inicializar Git Localmente

Abre PowerShell o Terminal en la carpeta del proyecto y ejecuta:

```powershell
# Navegar a la carpeta del proyecto
cd C:\Users\User\Desktop\myapp

# Inicializar repositorio Git
git init

# Agregar todos los archivos
git add .

# Hacer el primer commit
git commit -m "Initial commit: Flutter template with clean architecture"
```

## Paso 3: Conectar con GitHub

Reemplaza `TU_USUARIO` con tu nombre de usuario de GitHub:

```powershell
# Agregar el remote
git remote add origin https://github.com/TU_USUARIO/myapp.git

# Verificar que se agregó correctamente
git remote -v

# Cambiar a la rama main (si es necesario)
git branch -M main

# Subir los cambios
git push -u origin main
```

## Paso 4: Verificar en GitHub

1. Actualiza la página de tu repositorio en GitHub
2. Deberías ver todos los archivos subidos
3. El README.md se mostrará automáticamente en la página principal

## Paso 5: Configurar GitHub Actions (Opcional)

Los workflows de CI/CD ya están incluidos en `.github/workflows/`. GitHub los detectará automáticamente.

Para que funcionen correctamente:

1. Ve a tu repositorio en GitHub
2. Haz clic en **"Settings"** → **"Actions"** → **"General"**
3. En "Workflow permissions", selecciona **"Read and write permissions"**
4. Guarda los cambios

## Paso 6: Agregar Badges al README (Opcional)

Puedes agregar badges al inicio del README.md:

```markdown
# MyApp - Flutter Template

[![Tests](https://github.com/TU_USUARIO/myapp/workflows/Tests/badge.svg)](https://github.com/TU_USUARIO/myapp/actions)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Flutter](https://img.shields.io/badge/Flutter-3.9.2-blue.svg)](https://flutter.dev)
```

## Paso 7: Configurar Protección de Rama (Recomendado)

1. Ve a **"Settings"** → **"Branches"**
2. Haz clic en **"Add rule"**
3. En "Branch name pattern", escribe: `main`
4. Marca las siguientes opciones:
   - ✅ Require a pull request before merging
   - ✅ Require status checks to pass before merging
   - ✅ Require branches to be up to date before merging
5. Guarda los cambios

## Comandos Git Útiles

### Actualizar cambios
```powershell
git add .
git commit -m "Descripción de los cambios"
git push
```

### Crear una nueva rama
```powershell
git checkout -b feature/nueva-funcionalidad
git push -u origin feature/nueva-funcionalidad
```

### Ver estado
```powershell
git status
git log --oneline
```

### Deshacer cambios
```powershell
# Deshacer cambios no commiteados
git checkout -- archivo.dart

# Deshacer último commit (mantiene cambios)
git reset --soft HEAD~1

# Deshacer último commit (elimina cambios)
git reset --hard HEAD~1
```

## Configuración Adicional

### Agregar Topics en GitHub

1. Ve a tu repositorio
2. Haz clic en el ⚙️ junto a "About"
3. Agrega topics relevantes:
   - `flutter`
   - `dart`
   - `mobile-app`
   - `template`
   - `riverpod`
   - `clean-architecture`
   - `job-search`

### Configurar GitHub Pages (para documentación)

1. Ve a **"Settings"** → **"Pages"**
2. En "Source", selecciona la rama `main` y carpeta `/docs`
3. Guarda los cambios
4. Tu documentación estará disponible en: `https://TU_USUARIO.github.io/myapp/`

## Solución de Problemas

### Error: "remote origin already exists"
```powershell
git remote remove origin
git remote add origin https://github.com/TU_USUARIO/myapp.git
```

### Error: "failed to push some refs"
```powershell
# Si el repositorio remoto tiene cambios
git pull origin main --rebase
git push origin main
```

### Error: "Permission denied"
```powershell
# Configura tu identidad de Git
git config --global user.name "Tu Nombre"
git config --global user.email "tu@email.com"

# O usa SSH en lugar de HTTPS
git remote set-url origin git@github.com:TU_USUARIO/myapp.git
```

## Próximos Pasos

1. ✅ Repositorio creado y publicado
2. 📝 Actualiza el README con información específica de tu proyecto
3. 🔧 Configura las variables de entorno necesarias
4. 🧪 Verifica que los tests pasen en GitHub Actions
5. 📱 Comienza a desarrollar tus features
6. 🎉 ¡Comparte tu proyecto con la comunidad!

## Recursos

- [GitHub Docs](https://docs.github.com)
- [Git Documentation](https://git-scm.com/doc)
- [GitHub Actions](https://docs.github.com/en/actions)

---

**¡Listo!** Tu repositorio público está configurado y listo para compartir. 🚀
