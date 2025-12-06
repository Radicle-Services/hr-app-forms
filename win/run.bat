REM Usage: run.bat

SET BASE_DIR=%~dp0
SET BASE_DIR=%BASE_DIR:~0,-1%

java -jar "%BASE_DIR%\..\lib\frmsal.jar" -url "https://tecnimont.radicle.services/forms/frmservlet?config=hr-app"
