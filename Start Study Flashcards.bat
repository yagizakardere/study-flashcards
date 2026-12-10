@echo off
setlocal
title Study Flashcards
pushd "%~dp0" || goto failed
if not exist "app.py" (
    echo Extract the entire project ZIP before running this file.
    goto failed
)

set "VENV_PYTHON=.venv\Scripts\python.exe"
set "OLLAMA=ollama.exe"
if exist "%LOCALAPPDATA%\Programs\Ollama\ollama.exe" set "OLLAMA=%LOCALAPPDATA%\Programs\Ollama\ollama.exe"
"%OLLAMA%" --version >nul 2>&1
if errorlevel 1 (
    echo Install Ollama for Windows from https://ollama.com/download/windows
    echo Then run this file again.
    goto failed
)

"%VENV_PYTHON%" -c "import sys; sys.exit(sys.version_info[:2] != (3,12))" >nul 2>&1
if not errorlevel 1 goto install_packages
echo Creating the local Python environment...
py -3.12 -c "import sys" >nul 2>&1
if not errorlevel 1 (
    py -3.12 -m venv .venv
    if errorlevel 1 goto failed
    goto install_packages
)
for %%P in ("%LOCALAPPDATA%\Programs\Python\Python312\python.exe" "%ProgramFiles%\Python312\python.exe") do (
    if exist "%%~P" (
        set "BASE_PYTHON=%%~P"
        goto create_environment
    )
)
set "BASE_PYTHON=python.exe"
where python.exe 2>nul | findstr /i /v /l "\Microsoft\WindowsApps\python.exe" >nul
if errorlevel 1 goto need_python
"%BASE_PYTHON%" -c "import sys; sys.exit(sys.version_info[:2] != (3,12))" >nul 2>&1
if not errorlevel 1 goto create_environment

:need_python
echo Python 3.12 is missing. The app needs it to start.
where winget.exe >nul 2>&1
if errorlevel 1 goto manual_python
choice /c YN /m "Install Python 3.12 for your Windows account using WinGet?"
if errorlevel 2 goto manual_python
if errorlevel 1 (
    winget install --id Python.Python.3.12 --exact --source winget --scope user
    if errorlevel 1 goto manual_python
)
set "BASE_PYTHON=%LOCALAPPDATA%\Programs\Python\Python312\python.exe"
if exist "%BASE_PYTHON%" goto create_environment

:manual_python
echo Install Python 3.12 from https://www.python.org/downloads/windows/
echo Then double-click Start Study Flashcards.bat again.
goto failed

:create_environment
"%BASE_PYTHON%" -m venv .venv
if errorlevel 1 goto failed

:install_packages
fc /b "requirements.txt" ".venv\installed-requirements.txt" >nul 2>&1
if not errorlevel 1 goto start_ollama
echo Installing the Python packages...
"%VENV_PYTHON%" -m pip install -r requirements.txt
if errorlevel 1 goto failed
copy /y "requirements.txt" ".venv\installed-requirements.txt" >nul
if errorlevel 1 goto failed

:start_ollama
"%OLLAMA%" list >nul 2>&1
if not errorlevel 1 goto check_model
echo Starting Ollama...
start "" /b "%OLLAMA%" serve >nul 2>&1
for /l %%I in (1,1,15) do (
    "%OLLAMA%" list >nul 2>&1
    if not errorlevel 1 goto check_model
    ping -n 2 127.0.0.1 >nul
)
echo Ollama did not start. Open Ollama from the Windows Start menu and try again.
goto failed

:check_model
"%OLLAMA%" show qwen2.5:3b >nul 2>&1
if errorlevel 1 (
    echo Downloading the local model. This may take a few minutes.
    "%OLLAMA%" pull qwen2.5:3b
    if errorlevel 1 goto failed
)
echo Starting Study Flashcards. Keep this window open while using the app.
echo Wait for the URL below, then open it if your browser does not start.
"%VENV_PYTHON%" -m streamlit run app.py --server.showEmailPrompt=false
if errorlevel 1 goto failed
popd
exit /b 0

:failed
echo.
echo Study Flashcards could not start. Check the message above.
echo Press any key to CLOSE this window.
pause >nul
exit /b 1
