@echo off
setlocal
cd /d "%~dp0"
where py >nul 2>nul
if errorlevel 1 (
    set "RP_PYTHON=python"
) else (
    set "RP_PYTHON=py -3"
)
%RP_PYTHON% -c "import sys; assert sys.version_info >= (3,10)" >nul 2>nul
if errorlevel 1 (
    echo Instale Python 3.10 ou superior com suporte a Tcl/Tk.
    echo Se usar o instalador oficial, marque Add Python to PATH.
    pause
    exit /b 1
)
if not exist ".venv\Scripts\python.exe" (
    %RP_PYTHON% -m venv .venv
    if errorlevel 1 goto erro
)
.venv\Scripts\python.exe -c "import customtkinter, PIL, pyodbc" >nul 2>nul
if errorlevel 1 (
    echo Instalando as dependencias. A primeira execucao precisa de internet.
    .venv\Scripts\python.exe -m pip install -r requirements.txt
    if errorlevel 1 goto erro
)
.venv\Scripts\python.exe main.py
if errorlevel 1 goto erro
exit /b 0
:erro
echo.
echo Nao foi possivel iniciar. Consulte README.md e a mensagem acima.
pause
exit /b 1
