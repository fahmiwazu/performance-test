@echo off
setlocal

REM === CONFIGURATION ===
set BASE_DIR=C:\Fahmi\Repository\Sandbox\JMeter
REM set JMETER_PATH=C:\apache-jmeter-5.6.3\bin\jmeter.bat
set TEST_PLAN=%BASE_DIR%\jmeter-test-plan\simple-crud.jmx
set REPORT_DIR=%BASE_DIR%\reports
set JTL_FILE=%REPORT_DIR%\report.jtl
set HTML_REPORT=%REPORT_DIR%\HTML
set JMETER_LOG=%BASE_DIR%\reports\jmeter.log

echo Cleaning old reports...
if exist "%JTL_FILE%" del /f /q "%JTL_FILE%"
if exist "%HTML_REPORT%" rmdir /s /q "%HTML_REPORT%"
if exist "%JMETER_LOG%" del /f /q "%JMETER_LOG%"

echo Running JMeter test...
jmeter -n -t "%TEST_PLAN%" -l "%JTL_FILE%" -e -o "%HTML_REPORT%" -j "%JMETER_LOG%"

echo Done.
endlocal
pause
