# Script para configurar y ejecutar la aplicación Biblioteca
# Ejecutar: .\setup-and-run.ps1

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Sistema de Biblioteca - Setup Script" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Verificar que estamos en el directorio correcto
if (-not (Test-Path "pom.xml")) {
    Write-Host "ERROR: No se encontró pom.xml. Ejecuta este script desde la raíz del proyecto." -ForegroundColor Red
    exit 1
}

Write-Host "1. Verificando Maven..." -ForegroundColor Yellow
.\mvnw.cmd --version | Out-Null
if ($LASTEXITCODE -eq 0) {
    Write-Host "   ✓ Maven OK" -ForegroundColor Green
} else {
    Write-Host "   ✗ ERROR: Maven no disponible" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "2. Limpiando y compilando el proyecto..." -ForegroundColor Yellow
.\mvnw.cmd clean compile -q
if ($LASTEXITCODE -eq 0) {
    Write-Host "   ✓ Compilación OK" -ForegroundColor Green
} else {
    Write-Host "   ✗ ERROR: La compilación falló" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "3. Ejecutando tests..." -ForegroundColor Yellow
.\mvnw.cmd test -q
if ($LASTEXITCODE -eq 0) {
    Write-Host "   ✓ Tests OK (usando H2 en memoria)" -ForegroundColor Green
} else {
    Write-Host "   ✗ ERROR: Los tests fallaron" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "✓ Verificaciones completadas" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

Write-Host "IMPORTANTE - Configuración de Base de Datos:" -ForegroundColor Yellow
Write-Host "=============================================" -ForegroundColor Yellow
Write-Host ""
Write-Host "ANTES de ejecutar la aplicación, asegúrate de:" -ForegroundColor White
Write-Host "1. ✓ MySQL está ejecutándose en localhost:3306" -ForegroundColor White
Write-Host "2. ✓ Existe la base de datos 'biblioteca_db'" -ForegroundColor White
Write-Host "3. ✓ Tienes acceso con usuario 'root' y contraseña 'root'" -ForegroundColor White
Write-Host ""
Write-Host "Para crear la base de datos en MySQL, ejecuta:" -ForegroundColor Cyan
Write-Host "  mysql -u root -p" -ForegroundColor White
Write-Host "  > CREATE DATABASE IF NOT EXISTS biblioteca_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;" -ForegroundColor White
Write-Host ""
Write-Host "Si necesitas cambiar las credenciales, edita:" -ForegroundColor Cyan
Write-Host "  src/main/resources/application.properties" -ForegroundColor White
Write-Host ""

$response = Read-Host "¿Deseas ejecutar la aplicación ahora? (S/N)"
if ($response -eq "S" -or $response -eq "s") {
    Write-Host ""
    Write-Host "Iniciando la aplicación..." -ForegroundColor Green
    Write-Host "La aplicación estará disponible en: http://localhost:8080" -ForegroundColor Cyan
    Write-Host ""
    .\mvnw.cmd spring-boot:run
} else {
    Write-Host ""
    Write-Host "Setup completado. Cuando estés listo, ejecuta:" -ForegroundColor Green
    Write-Host "  .\mvnw.cmd spring-boot:run" -ForegroundColor Cyan
}
