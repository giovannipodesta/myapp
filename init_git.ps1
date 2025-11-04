# Script para inicializar Git y subir a GitHub
# Ejecutar desde PowerShell en la carpeta del proyecto

Write-Host "🚀 Inicializando repositorio Git..." -ForegroundColor Cyan

# Inicializar Git
git init

# Agregar todos los archivos
Write-Host "📦 Agregando archivos..." -ForegroundColor Cyan
git add .

# Hacer el primer commit
Write-Host "💾 Creando commit inicial..." -ForegroundColor Cyan
git commit -m "Initial commit: MyApp Flutter template with clean architecture and theming"

# Cambiar a rama main
Write-Host "🔀 Cambiando a rama main..." -ForegroundColor Cyan
git branch -M main

# Agregar remote
Write-Host "🔗 Conectando con GitHub..." -ForegroundColor Cyan
git remote add origin https://github.com/giovannipodesta/myapp.git

# Subir a GitHub
Write-Host "⬆️  Subiendo a GitHub..." -ForegroundColor Cyan
git push -u origin main

Write-Host "✅ ¡Repositorio subido exitosamente!" -ForegroundColor Green
Write-Host "🌐 Ver en: https://github.com/giovannipodesta/myapp" -ForegroundColor Green
