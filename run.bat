:: Copyright (c) 2026 Phil Hunt
@echo off

for %%I in ("%~dp0.") do set "DirName=%%~nxI"

call "%~dp0\venv.bat" activate

pushd "%~dp0\.."
python -m "%DirName%" %*
popd

call "%~dp0\venv.bat" deactivate

