:: Copyright (c) 2026 Phil Hunt
@echo off

call :%1
exit /b %errorlevel%

:activate

    if not exist "%~dp0\.venv\Scripts\activate.bat" (
        python -m venv "%~dp0\.venv"
    )

    call "%~dp0\.venv\Scripts\activate.bat"

    pip install -r "%~dp0\requirements.txt"
    
    exit /b 0

:deactivate

    call "%~dp0\.venv\Scripts\deactivate.bat"

    exit /b 0

