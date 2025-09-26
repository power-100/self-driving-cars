@echo off
echo ============================================
echo   Udacity Self-Driving Car - Modal Server
echo ============================================
echo.
echo 1. Make sure to start the simulator first:
echo    simulator-windows-64\Default Windows desktop 64-bit.exe
echo.
echo 2. In simulator: Select AUTONOMOUS mode
echo.
echo 3. Starting Modal Application...
echo Activating virtual environment...
call modal_env\Scripts\activate.bat
echo Running drive.py on port 4567...
echo Ready to receive data from simulator!
echo.
python drive.py
pause
