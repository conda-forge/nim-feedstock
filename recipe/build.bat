@echo on
setlocal
cd nim
if errorlevel 1 exit /b 1

set ARCH=64
call build.bat
if errorlevel 1 exit /b 1

type "%RECIPE_DIR%\windows.cfg" >> config\nim.cfg
if errorlevel 1 exit /b 1

bin\nim.exe c koch
if errorlevel 1 exit /b 1
koch.exe boot -d:release
if errorlevel 1 exit /b 1
koch.exe tools
if errorlevel 1 exit /b 1

copy /y bin\*.exe "%LIBRARY_BIN%\"
if errorlevel 1 exit /b 1
xcopy /e /i /y config "%LIBRARY_PREFIX%\config"
if errorlevel 1 exit /b 1
xcopy /e /i /y lib "%LIBRARY_PREFIX%\lib\nim"
if errorlevel 1 exit /b 1
xcopy /e /i /y doc "%LIBRARY_PREFIX%\doc"
if errorlevel 1 exit /b 1
xcopy /e /i /y compiler "%LIBRARY_PREFIX%\compiler"
if errorlevel 1 exit /b 1
copy /y nim.nimble "%LIBRARY_PREFIX%\"
if errorlevel 1 exit /b 1

rem Keep the Nim standard library separate from other conda libraries.
echo lib="$nim/lib/nim">> "%LIBRARY_PREFIX%\config\nim.cfg"
if errorlevel 1 exit /b 1
