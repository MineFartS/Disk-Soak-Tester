:: Copyright (c) 2026 Phil Hunt
@echo off

if not exist "%~dp0\.venv\Scripts\activate.bat" (
    python -m venv "%~dp0\.venv"
)

call "%~dp0\.venv\Scripts\activate.bat"

pip install -r "%~dp0\requirements.txt"

python "%~dp0\main.py" %*

call "%~dp0\.venv\Scripts\deactivate.bat"

