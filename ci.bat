@echo off
setlocal

cmake -S . -B build -D CMAKE_BUILD_TYPE=Release
if errorlevel 1 (
    exit /b 1
)

cmake --build build --config Release
if errorlevel 1 (
    exit /b 1
)

ctest --test-dir build -C Release --output-on-failure
if errorlevel 1 (
    exit /b 1
)

>build\expected-output.txt echo Hello World
.\build\Release\hello.exe > build\actual-output.txt
if errorlevel 1 (
    exit /b 1
)

fc /b build\expected-output.txt build\actual-output.txt >nul
if errorlevel 1 (
    echo hello output did not match exactly: Hello World
    exit /b 1
)

type build\actual-output.txt
exit /b 0
