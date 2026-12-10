@echo off
rem Prints CAVE_DIVER_project_report.html (in this folder) to a PDF with Microsoft Edge.
rem Use it after editing the title page details in the HTML file.
set "HERE=%~dp0"
set "EDGE=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
if not exist "%EDGE%" set "EDGE=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
if not exist "%EDGE%" (
  echo Microsoft Edge was not found.
  exit /b 1
)
set "URL=file:///%HERE:\=/%CAVE_DIVER_project_report.html"
"%EDGE%" --headless=new --disable-gpu --no-pdf-header-footer --print-to-pdf="%HERE%CAVE_DIVER_project_report_reprint.pdf" "%URL%"
echo Written: %HERE%CAVE_DIVER_project_report_reprint.pdf
