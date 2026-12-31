@echo off
rem Frogs and Flies: setup for Windows. Double-click for the menu, or name what you want: setup.bat app | build | shortcuts
rem It prepares what is needed the first time. The GitHub release is built with: setup.bat build
setlocal
cd /d "%~dp0"
set "DO=%~1"
if defined DO goto :go
echo.
echo   Frogs and Flies
echo.
echo     1. Start app
echo     2. Build .exe
echo     3. Add to Start menu and desktop
echo.
choice /c 123Q /n /m "  Pick a number, or Q to quit: "
if errorlevel 4 exit /b 0
if errorlevel 3 set "DO=shortcuts" & goto :go
if errorlevel 2 set "DO=build" & goto :go
if errorlevel 1 set "DO=app" & goto :go
:go
call :dispatch %2
set RC=%errorlevel%
rem a double-clicked window must not vanish before the problem can be read
if not "%RC%"=="0" if "%~1"=="" if not defined CI (
    echo.
    echo Something did not work. The messages above say why.
    pause
)
exit /b %RC%

:dispatch
set "DO=%DO:-=_%"
if /i "%DO%"=="app" goto :do_app
if /i "%DO%"=="build" goto :do_build
if /i "%DO%"=="shortcuts" goto :do_shortcuts
echo Use: setup.bat app | build | shortcuts
exit /b 2

:do_app
call :env
if errorlevel 1 (pause & exit /b 1)
start "" ".venv\Scripts\pythonw.exe" main.py
exit /b 0

:do_build
call :build %1
set RC=%errorlevel%
exit /b %RC%

:do_shortcuts
goto :shortcuts

rem ---- Python and the program's packages, in .venv ----
:env
set "PYBASE=python"
python -c "import sys" >nul 2>&1
if not errorlevel 1 goto :have_python
echo Python was not found. It is needed once, to run from the source code.
choice /m "Install Python 3.13 now with winget"
if errorlevel 2 exit /b 1
winget install -e --id Python.Python.3.13 --accept-package-agreements --accept-source-agreements
set "PYBASE=%LOCALAPPDATA%\Programs\Python\Python313\python.exe"
:have_python
if not exist ".venv\Scripts\python.exe" "%PYBASE%" -m venv .venv
if not exist ".venv\Scripts\python.exe" exit /b 1
echo Checking packages...
".venv\Scripts\python.exe" -m pip install --quiet -r requirements.txt
if errorlevel 1 exit /b 1
exit /b 0

:shortcuts
if not exist "dist\Frogs and Flies.exe" call :build
if not exist "dist\Frogs and Flies.exe" exit /b 1
set "TARGET=%~dp0dist\Frogs and Flies.exe"
set "ARGS="
powershell -NoProfile -Command "$w = New-Object -ComObject WScript.Shell; $to = if ($env:SETUP_SHORTCUT_DIR) { $env:SETUP_SHORTCUT_DIR } else { $null }; foreach ($p in 'Programs','Desktop') { $f = if ($to) { $to } else { [Environment]::GetFolderPath($p) }; $l = $w.CreateShortcut((Join-Path $f 'Frogs and Flies.lnk')); $l.TargetPath = $env:TARGET; $l.Arguments = $env:ARGS; $l.WorkingDirectory = (Get-Location).Path; $l.Save() }; 'Shortcuts added: Start menu and desktop'"
if not defined CI pause
exit /b 0

rem ---- build the program ----
:build
setlocal
cd /d "%~dp0"

rem -- Python: use the one on the PATH; if there is none, offer to install it with winget --
set "PYBASE=python"
python -c "import sys" >nul 2>&1
if errorlevel 1 (
    if defined CI goto :fail
    echo Python was not found on the PATH.
    choice /m "Install Python 3.12 now with winget"
    if errorlevel 2 goto :fail
    winget install -e --id Python.Python.3.12 --accept-package-agreements --accept-source-agreements
    set "PYBASE=%LOCALAPPDATA%\Programs\Python\Python312\python.exe"
)

rem -- the build's own virtual environment (.venv); a broken one is rebuilt --
set "PY=.venv\Scripts\python.exe"
if exist "%PY%" (
    "%PY%" -m pip --version >nul 2>&1
    if errorlevel 1 (
        echo The existing .venv is broken; rebuilding it...
        rmdir /s /q .venv
    )
)
if not exist "%PY%" (
    if exist .venv rmdir /s /q .venv
    echo Creating the virtual environment ^(.venv^)...
    "%PYBASE%" -m venv .venv
    if errorlevel 1 goto :fail
)

echo Installing the build requirements...
"%PY%" -m pip install --quiet --upgrade pip
"%PY%" -m pip install --quiet -r requirements.txt pyinstaller
if errorlevel 1 goto :fail

echo Building dist\Frogs and Flies.exe...
"%PY%" -m PyInstaller "Frogs and Flies.spec" --noconfirm --clean
if errorlevel 1 goto :fail

echo.
echo Done: %cd%\dist\Frogs and Flies.exe
if not defined CI pause
exit /b 0

:fail
echo.
echo Build failed - see the messages above.
if not defined CI pause
exit /b 1
exit /b %errorlevel%
