:: Copyright (c) 2026 Phil Hunt
@echo off

call "%~dp0\venv.bat" activate

python -m PyInstaller ^
    --onefile ^
    --clean ^
    --name "run" ^
    --distpath "%~dp0." ^
    --add-data "print_disks.ps1;." ^
    --add-data "mk_volume.ps1;." ^
    --add-data "stressdisk.ps1;." ^
    --add-binary "stressdisk.exe;." ^
    __main__.py

call "%~dp0\venv.bat" deactivate

