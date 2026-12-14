@echo off
rem VideoStudio Terminal Version (Windows): dois cliques para abrir.
rem Sem Python 3.10+, instala pelo winget; sem winget, abre a Microsoft Store e o python.org.
chcp 65001 >nul
setlocal
set PYTHONUTF8=1
cd /d "%~dp0"

call :achar
if defined PY goto abrir

echo.
echo  Python 3.10 or newer was not found. Installing Python 3.13...
echo  (Python 3.10 ou mais novo nao foi encontrado. Instalando o Python 3.13...)
echo.
where winget >nul 2>&1
if errorlevel 1 goto loja
winget install -e --id Python.Python.3.13 --scope user --accept-package-agreements --accept-source-agreements
rem O PATH desta janela nao muda: procura onde o instalador do usuario coloca o Python
for %%v in (313 312 311 310) do (
    if not defined PY if exist "%LOCALAPPDATA%\Programs\Python\Python%%v\python.exe" set "PY=%LOCALAPPDATA%\Programs\Python\Python%%v\python.exe"
)
if not defined PY call :achar
if defined PY goto abrir

:loja
echo.
echo  Could not install Python automatically. Install it from the Microsoft Store or python.org,
echo  then open VideoStudio again. (Instale o Python pela Microsoft Store ou pelo python.org e abra de novo.)
start "" "ms-windows-store://pdp/?productid=9NCVDN91XZQW"
start "" "https://www.python.org/downloads/"
pause
exit /b 1

:abrir
"%PY%" -m videostudio %*
if errorlevel 1 pause
exit /b

:achar
set "PY="
for %%c in ("py -3" python python3) do (
    if not defined PY (
        %%~c -c "import sys; sys.exit(sys.version_info < (3, 10))" >nul 2>&1 && (
            for /f "delims=" %%p in ('%%~c -c "import sys; print(sys.executable)"') do set "PY=%%p"
        )
    )
)
exit /b
