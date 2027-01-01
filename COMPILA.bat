@echo off
cd /d "%~dp0"
for /d %%D in ("%ProgramFiles%\Eclipse Adoptium\jdk-25*" "%ProgramFiles%\Java\jdk-25*" "%ProgramFiles%\Microsoft\jdk-25*" "%ProgramFiles%\Zulu\zulu-25*") do set "JAVA_HOME=%%~D"
if not exist "%JAVA_HOME%\release" goto nojava
findstr /b /c:"JAVA_VERSION=\"25" "%JAVA_HOME%\release" >nul || goto nojava
echo Uso Java da: %JAVA_HOME%
echo Compilazione in corso, attendi qualche minuto...
call gradlew.bat :fabric:build > build-log.txt 2>&1
if errorlevel 1 goto errore
echo Compilazione riuscita. Si apre la cartella con il jar.
explorer "%~dp0fabric\build\libs"
goto fine
:nojava
echo JDK 25 non trovato. Installalo da https://adoptium.net scegliendo la versione 25.
goto fine
:errore
type build-log.txt
echo.
echo COMPILAZIONE FALLITA. Invia il file build-log.txt
:fine
pause
