@echo off
title Limpar Cache Temporario do Windows e Dos apps
color 0b

echo ========================================================
echo WARNING / AVISO:
echo This script only works on Windows with the Windows normal folder and installed on C:
echo Esse Script so funciona no Windows Com A Pasta Windows, Normal E instalado No Drive C:
echo ========================================================
echo.

set /p choice="Do you wanna use? (S/N): "

if /i "%choice%"=="S" goto :continuar
if /i "%choice%"=="N" goto :cancelar

:continuar
echo.
echo Voce escolheu continuar. O script prosseguiria com a limpeza aqui.
net session >nul 2>&1
if %errorLevel% neq 0 (
    powershell -Command "Start-Process -FilePath '%0' -Verb RunAs"
    exit /b
)
cd /d "%~dp0"
echo Limpando arquivos temporarios...
del /s /f /q %temp%\*.*
for /d %%p in (%temp%\*) do rmdir /s /q "%%p"
del /s /f /q C:\Windows\Temp\*.*
for /d %%p in (C:\Windows\Temp\*) do rmdir /s /q "%%p"
echo Limpeza concluida 1/2
if exist "C:\ESLogFile" (
    echo Limpando audios de erro em C:\ESLogFile...
    del /s /f /q "C:\ESLogFile\*.*"
    for /d %%p in ("C:\ESLogFile\*") do rmdir /s /q "%%p"
)
echo Limpeza Concluida! Seu PC está Limpo
pause
exit /b

:cancelar
echo.
echo Voce Cancelou. Seu PC Não está limpo
pause
exit /b