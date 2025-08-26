@echo off
setlocal EnableDelayedExpansion

rem Configura caminhos do wrapper e Maven sem aspas embutidas
set "WRAPPER_JAR=%~dp0.mvn\wrapper\maven-wrapper.jar"
set "WRAPPER_URL=https://repo.maven.apache.org/maven2/io/takari/maven-wrapper/0.5.6/maven-wrapper-0.5.6.jar"
set "MAVEN_DIR=%~dp0.mvn\apache-maven-3.9.6"
set "MAVEN_ZIP_URL=https://repo.maven.apache.org/maven2/org/apache/maven/apache-maven/3.9.6/apache-maven-3.9.6-bin.zip"

if not exist "%WRAPPER_JAR%" (
  powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-WebRequest -UseBasicParsing -Uri '%WRAPPER_URL%' -OutFile '%WRAPPER_JAR%'" || (
    echo Falha ao baixar o Maven Wrapper.
    exit /b 1
  )
)

if not exist "%MAVEN_DIR%" (
  set "TMP_ZIP=%TEMP%\maven.zip"
  powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-WebRequest -UseBasicParsing -Uri '%MAVEN_ZIP_URL%' -OutFile '%TMP_ZIP%'" || (
    echo Falha ao baixar o Apache Maven.
    exit /b 1
  )
  powershell -NoProfile -ExecutionPolicy Bypass -Command "Expand-Archive -Path '%TMP_ZIP%' -DestinationPath '%~dp0.mvn' -Force" || (
    echo Falha ao extrair o Apache Maven.
    exit /b 1
  )
  for /d %%D in ("%~dp0.mvn\apache-maven-3.9.6*") do (
    if /i not "%%~fD"=="%MAVEN_DIR%" (
      ren "%%~fD" "apache-maven-3.9.6" >nul 2>nul
    )
  )
)

set "MAVEN_HOME=%MAVEN_DIR%"
set "PATH=%MAVEN_HOME%\bin;%PATH%"

where java >nul 2>nul
if errorlevel 1 (
  echo Java (JDK) nao encontrado no PATH. Por favor, instale o JDK 11+ e tente novamente.
  exit /b 1
)

mvn %*