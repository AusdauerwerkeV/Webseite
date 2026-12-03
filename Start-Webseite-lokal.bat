@echo off
setlocal
cd /d "%~dp0"

if not exist "node_modules\astro\bin\astro.mjs" (
	echo Astro ist noch nicht installiert. Bitte zuerst npm.cmd install ausfuehren.
	pause
	exit /b 1
)

rem Reuse a local Astro server if it is already responding on the default port.
curl.exe --silent --fail --connect-timeout 2 --max-time 4 http://localhost:4321/ >nul 2>nul
if not errorlevel 1 goto site_ready

start "Ausdauerwerk Astro" /min cmd.exe /k "cd /d ""%~dp0"" && call npm.cmd run dev -- --background"

for /L %%i in (1,1,180) do (
	curl.exe --silent --fail --connect-timeout 2 --max-time 4 http://localhost:4321/ >nul 2>nul
	if not errorlevel 1 goto site_ready
	powershell.exe -NoProfile -Command "Start-Sleep -Seconds 1" >nul 2>nul
)

goto server_error

:server_error
echo Astro konnte den lokalen Server nicht starten.
echo Bitte pruefe das minimierte Astro-Fenster auf Fehlermeldungen.
pause
exit /b 1

:site_ready
start "" "http://localhost:4321/"
endlocal
