Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  Udacity Self-Driving Car - Modal Server" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "1. Make sure to start the simulator first:" -ForegroundColor Yellow
Write-Host "   simulator-windows-64\Default Windows desktop 64-bit.exe" -ForegroundColor White
Write-Host ""
Write-Host "2. In simulator: Select AUTONOMOUS mode" -ForegroundColor Yellow
Write-Host ""
Write-Host "3. Starting Modal Application..." -ForegroundColor Green
Write-Host "Activating virtual environment..." -ForegroundColor Yellow
& ".\modal_env\Scripts\Activate.ps1"
Write-Host "Running drive.py on port 4567..." -ForegroundColor Green
Write-Host "Ready to receive data from simulator!" -ForegroundColor Green
Write-Host ""
python drive.py
