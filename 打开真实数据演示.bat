@echo off
cd /d "%~dp0"
for %%D in (real_demo legacy_real_demo) do (
    if exist "outputs\%%D\index.html" (
        start "" "outputs\%%D\index.html"
        exit /b 0
    )
)
echo No real-data dashboard found. Run this from the project folder first:
echo python run.py real-demo --data-dir YOUR_DATA_FOLDER
pause
