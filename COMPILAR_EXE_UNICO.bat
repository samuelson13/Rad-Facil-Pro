@echo off
chcp 65001 >nul
title Compilador EXE Unico - RAD Fácil Pro • Gerador de Registro de Atividades Docentes
color 0A

echo ============================================================================
echo   HTML2EXE STUDIO v2.0 - GERADOR DE EXECUTAVEL UNICO (.EXE)
echo   Aplicativo: RAD Fácil Pro • Gerador de Registro de Atividades Docentes (gerador_de_rad_e_m_coronel_camilo_gomes_de_ara_jo.exe)
echo ============================================================================
echo.

python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERRO] O Python nao foi encontrado neste PC!
    echo Baixe e instale em: https://www.python.org/downloads/
    echo IMPORTANTE: Marque a opcao "Add Python to PATH" durante a instalacao.
    pause
    exit /b
)

echo [1/3] Instalando/Verificando PyWebView e PyInstaller...
python -m pip install --upgrade pywebview pyinstaller

echo.
echo [2/3] Compilando gerador_de_rad_e_m_coronel_camilo_gomes_de_ara_jo.exe unico com index.html embutido...
python -m PyInstaller --noconfirm --onefile --windowed --name "gerador_de_rad_e_m_coronel_camilo_gomes_de_ara_jo"  --add-data "index.html;." app_desktop.py

echo.
if exist "dist\gerador_de_rad_e_m_coronel_camilo_gomes_de_ara_jo.exe" (
    echo ============================================================================
    echo   SUCESSO ABSOLUTO! Seu executavel unico foi gerado em:
    echo   %CD%\dist\gerador_de_rad_e_m_coronel_camilo_gomes_de_ara_jo.exe
    echo ============================================================================
    explorer "dist"
) else (
    echo [AVISO] Ocorreu algum problema na compilacao. Verifique as mensagens acima.
)
pause
