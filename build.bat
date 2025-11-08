@echo off
REM Build script for Sapphire II Stream Cipher (Windows)
REM Simple batch script to compile with GCC

echo Building Sapphire II Stream Cipher...

REM Clean old files
echo Cleaning old object files...
del SAPPTEST.o SAPPHIRE.o 2>nul
del sapphire.exe 2>nul

REM Compile SAPPHIRE.CPP
echo Compiling SAPPHIRE.CPP...
g++ -Wall -O2 -std=c++98 -c SAPPHIRE.CPP -o SAPPHIRE.o
if errorlevel 1 (
    echo ERROR: Failed to compile SAPPHIRE.CPP
    pause
    exit /b 1
)

REM Compile SAPPTEST.CPP
echo Compiling SAPPTEST.CPP...
g++ -Wall -O2 -std=c++98 -c SAPPTEST.CPP -o SAPPTEST.o
if errorlevel 1 (
    echo ERROR: Failed to compile SAPPTEST.CPP
    pause
    exit /b 1
)

REM Link executable
echo Linking sapphire.exe...
g++ -Wall -O2 -std=c++98 -o sapphire.exe SAPPTEST.o SAPPHIRE.o
if errorlevel 1 (
    echo ERROR: Failed to link executable
    pause
    exit /b 1
)

echo.
echo Build successful! sapphire.exe is ready.
echo.
pause

