@echo off
echo Checking if Python 3.10 is installed...

REM Try to find Python 3.10
for /f "delims=" %%i in ('py -0 ^| findstr "3.10"') do set "PYTHON_VERSION_FOUND=1"

if not defined PYTHON_VERSION_FOUND (
    echo ERROR: Python 3.10 is not installed! Please install it from https://www.python.org/downloads/
    pause
    exit /b 1
)

echo Python 3.10 found!

REM Check if the virtual environment needs to be created.
if not exist "env\Scripts\python.exe" (
    echo Creating virtual environment...
    py -3.10 -m venv env

    echo Activating virtual environment and installing dependencies...
    call env\Scripts\activate.bat
    
    echo Upgrading pip...
    python -m pip install --upgrade pip
    
    echo Installing required modules...
    python -m pip install -r requirements.txt
) else (
    echo Virtual environment already exists. Activating...
    call env\Scripts\activate.bat
)

echo.
echo Running main.py...
python main.py

echo.
echo Execution finished. Press any key to exit.
pause