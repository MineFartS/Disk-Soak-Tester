:: Copyright (c) 2026 Phil Hunt
@echo off

for %%I in ("%~dp0.") do set "DirName=%%~nxI"

if not exist "%~dp0\.venv\Scripts\activate.bat" (
    python -m venv "%~dp0\.venv"
)

call "%~dp0\.venv\Scripts\activate.bat"

pip install -r "%~dp0\requirements.txt"

pushd "%~dp0\.."
python -m "%DirName%" %*
popd

call "%~dp0\.venv\Scripts\deactivate.bat"

