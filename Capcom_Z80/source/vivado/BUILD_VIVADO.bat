@echo off
setlocal
cd /d "%~dp0"
set V=
for /d %%i in (C:\Xilinx\Vivado\* C:\Xilinx\*) do if exist "%%i\bin\vivado.bat" set V=%%i\bin\vivado.bat
for /d %%i in (C:\Xilinx\*) do if exist "%%i\Vivado\bin\vivado.bat" set V=%%i\Vivado\bin\vivado.bat
if not defined V for /d %%i in (C:\AMD\*) do if exist "%%i\Vivado\bin\vivado.bat" set V=%%i\Vivado\bin\vivado.bat
for /d %%i in (C:\AMDDesignTools\*) do if exist "%%i\Vivado\bin\vivado.bat" set V=%%i\Vivado\bin\vivado.bat
if not defined V (echo Vivado not found.& exit /b 1)
call "%V%" -mode batch -source build.tcl > build.log 2>&1
if errorlevel 1 exit /b %errorlevel%
py -3 stamp_fwhash.py capcomz80-rev4-raw.bit capcomz80-rev4.bit
if errorlevel 1 exit /b %errorlevel%
echo Build and FwHash stamping complete.
