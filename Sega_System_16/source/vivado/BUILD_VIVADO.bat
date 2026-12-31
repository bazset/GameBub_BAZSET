@echo off
cd /d "%~dp0"
set V=
for /d %%i in (C:\Xilinx\Vivado\* C:\Xilinx\*) do if exist "%%i\bin\vivado.bat" set V=%%i\bin\vivado.bat
for /d %%i in (C:\Xilinx\*) do if exist "%%i\Vivado\bin\vivado.bat" set V=%%i\Vivado\bin\vivado.bat
if not defined V for /d %%i in (C:\AMD\*) do if exist "%%i\Vivado\bin\vivado.bat" set V=%%i\Vivado\bin\vivado.bat
for /d %%i in (C:\AMDDesignTools\*) do if exist "%%i\Vivado\bin\vivado.bat" set V=%%i\Vivado\bin\vivado.bat
if not defined V (echo Vivado not found. & pause & exit /b 1)
call "%V%" -mode batch -source build.tcl > build.log 2>&1
echo %errorlevel% > build.done
