@echo off
setlocal
set "source=%~dp0gemini-neko-beach-theme"
set "destination=%USERPROFILE%\.gemini\config\plugins\gemini-neko-beach-theme"

if not exist "%source%\plugin.json" (
    echo Theme files are missing. Extract the entire release ZIP first.
    pause
    exit /b 1
)

robocopy "%source%" "%destination%" /E /R:1 /W:1 /NFL /NDL /NJH /NJS /NP
if errorlevel 8 (
    echo Installation failed. Check the error above.
    pause
    exit /b 1
)

echo Starlight Beach installed successfully.
echo Restart or reload Antigravity, then select Gemini Starlight Beach in Theme Settings.
pause
exit /b 0
