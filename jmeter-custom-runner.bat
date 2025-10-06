@echo off
setlocal

REM === CONFIGURATION ===
set BASE_DIR=C:\Fahmi\Repository\Sandbox\JMeter
set TEST_PLAN=%BASE_DIR%\jmeter-test-plan\simple-crud.jmx
set REPORT_DIR=%BASE_DIR%\reports
set JTL_FILE=%REPORT_DIR%\report.jtl
set HTML_REPORT=%REPORT_DIR%\HTML
set JMETER_LOG=%BASE_DIR%\reports\jmeter.log

echo ================================
echo   CUSTOM JMETER TEST RUNNER
echo ================================

REM === Ask user for Thread Group Parameters ===
set /p THREADS="Enter Number of Threads (users): "
set /p RAMPUP="Enter Ramp-up Period (seconds): "
set /p LOOP="Enter Loop Count (0 for Infinite): "
set /p DURATION="Enter Duration (seconds, 0 to ignore): "
set /p STARTUP_DELAY="Enter Startup Delay (seconds, 0 to ignore): "

echo.
echo Running with:
echo Threads: %THREADS%
echo Ramp-up: %RAMPUP%
echo Loop: %LOOP%
echo Duration: %DURATION%
echo Startup Delay: %STARTUP_DELAY%
echo.

REM Fix the loop count logic - remove spaces around equals
if "%LOOP%"=="0" (
    set LOOP=-1
    echo Loop count set to infinite (-1)
)

REM === Create reports directory if it doesn't exist ===
if not exist "%REPORT_DIR%" mkdir "%REPORT_DIR%"

REM === Clean old reports ===
if exist "%JTL_FILE%" del /f /q "%JTL_FILE%"
if exist "%HTML_REPORT%" rmdir /s /q "%HTML_REPORT%"
if exist "%JMETER_LOG%" del /f /q "%JMETER_LOG%"

REM === Run JMeter with custom properties ===
echo Starting JMeter test...
jmeter -n -t "%TEST_PLAN%" ^
  -l "%JTL_FILE%" -e -o "%HTML_REPORT%" -j "%JMETER_LOG%" ^
  -Jthreads=%THREADS% -Jrampup=%RAMPUP% -Jloop=%LOOP% -Jduration=%DURATION% -Jstartup_delay=%STARTUP_DELAY%

REM === Check if test generated any results ===
if exist "%JTL_FILE%" (
    echo.
    echo Checking JTL file size...
    for %%A in ("%JTL_FILE%") do set size=%%~zA
    if !size! GTR 1000 (
        echo Test completed successfully. Reports saved in %HTML_REPORT%
    ) else (
        echo WARNING: JTL file is very small. Test may not have executed properly.
        echo Check the jmeter.log file for errors: %JMETER_LOG%
    )
) else (
    echo ERROR: No JTL file generated. Test failed to run.
    echo Check the jmeter.log file for errors: %JMETER_LOG%
)

endlocal
pause