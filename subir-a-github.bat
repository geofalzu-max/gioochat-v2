@echo off
echo ========================================
echo SUBIENDO GIOOCHAT V2 A GITHUB
echo ========================================
echo.

REM Verificar si Git está instalado
git --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Git no está instalado.
    echo Por favor instala Git desde: https://git-scm.com/download/win
    pause
    exit /b 1
)

echo [1/6] Inicializando repositorio Git...
git init

echo [2/6] Agregando todos los archivos...
git add .

echo [3/6] Haciendo commit...
git commit -m "Initial commit: Project structure + Prisma schema"

echo [4/6] Configurando rama main...
git branch -M main

echo [5/6] Conectando con GitHub...
git remote add origin https://github.com/geofalzu-max/gioochat-v2.git

echo [6/6] Subiendo a GitHub...
echo.
echo IMPORTANTE: GitHub te pedirá tus credenciales
echo Usuario: geofalzu-max
echo Password: Tu token personal de GitHub
echo.
git push -u origin main

echo.
echo ========================================
echo LISTO! Código subido a GitHub
echo ========================================
echo.
pause
