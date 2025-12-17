# Script para limpiar e instalar dependencias con npm
# Ejecuta este script desde PowerShell: .\clean-install.ps1

Write-Host "🧹 Limpiando instalación anterior..." -ForegroundColor Yellow

# Eliminar node_modules si existe
if (Test-Path "node_modules") {
    Write-Host "   Eliminando node_modules..." -ForegroundColor Cyan
    Remove-Item -Recurse -Force "node_modules" -ErrorAction SilentlyContinue
}

# Eliminar package-lock.json si existe (lo regeneraremos)
if (Test-Path "package-lock.json") {
    Write-Host "   Eliminando package-lock.json..." -ForegroundColor Cyan
    Remove-Item -Force "package-lock.json" -ErrorAction SilentlyContinue
}

# Limpiar caché de npm
Write-Host "   Limpiando caché de npm..." -ForegroundColor Cyan
npm cache clean --force

Write-Host "✅ Limpieza completada" -ForegroundColor Green
Write-Host ""
Write-Host "📦 Instalando dependencias con npm..." -ForegroundColor Yellow
Write-Host "   Esto puede tomar varios minutos..." -ForegroundColor Gray

# Instalar con npm usando configuración optimizada
# Usar --legacy-peer-deps para evitar conflictos de dependencias
npm install --legacy-peer-deps --progress=false

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "✅ Instalación completada exitosamente!" -ForegroundColor Green
} else {
    Write-Host ""
    Write-Host "❌ Error en la instalación. Revisa los mensajes anteriores." -ForegroundColor Red
    exit $LASTEXITCODE
}

