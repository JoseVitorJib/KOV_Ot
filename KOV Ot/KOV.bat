@echo off
chcp 65001 >nul
title KOV OPTIMIZER PRO
color 0A
mode con: cols=100 lines=35

:: ================= ADMIN CHECK =================
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo [ERRO] Execute como ADMINISTRADOR!
    pause
    exit
)

:: ================= LOG =================
set LOG=%~dp0kov_log.txt
echo ============================ >> %LOG%
echo Execucao: %date% %time% >> %LOG%

:: ================= MENU =================
:menu
cls
echo ============================================================
echo                 KOV OPTIMIZER - PRO EDITION
echo ============================================================
echo.
echo [1] Limpeza Completa do Sistema
echo [2] Otimizacao de Inicializacao
echo [3] Otimizacao de Memoria
echo [4] Otimizacao de Rede
echo [5] Otimizacao de Servicos
echo [6] Verificacao e Reparacao do Windows
echo [7] Limpeza de Disco Avancada
echo [8] OTIMIZACAO TOTAL AUTOMATICA
echo [0] Sair
echo.
echo ============================================================

set /p op=Escolha: 

if "%op%"=="1" goto limpeza
if "%op%"=="2" goto init
if "%op%"=="3" goto mem
if "%op%"=="4" goto rede
if "%op%"=="5" goto serv
if "%op%"=="6" goto reparo
if "%op%"=="7" goto disco
if "%op%"=="8" goto tudo
if "%op%"=="0" exit

goto menu

:: ================= LOADING =================
:loading
cls
echo.
echo   Processando...
echo   [##########.........................]
timeout /t 1 >nul
cls
echo   Processando...
echo   [####################...............]
timeout /t 1 >nul
cls
echo   Processando...
echo   [##################################]
timeout /t 1 >nul
goto :eof

:: ================= LIMPEZA =================
:limpeza
call :loading
echo Limpando arquivos temporarios...
del /s /f /q %temp%\* >nul 2>&1
del /s /f /q C:\Windows\Temp\* >nul 2>&1
del /s /f /q C:\Windows\Prefetch\* >nul 2>&1
cleanmgr /sagerun:1 >nul 2>&1
echo ✔ Limpeza concluida!
echo LIMPEZA OK >> %LOG%
pause
goto menu

:: ================= INICIALIZACAO =================
:init
call :loading
echo Otimizando inicializacao...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Serialize" /v StartupDelayInMSec /t REG_DWORD /d 0 /f >nul
echo ✔ Inicializacao otimizada!
echo INIT OK >> %LOG%
pause
goto menu

:: ================= MEMORIA =================
:mem
call :loading
echo Ajustando memoria virtual...
wmic computersystem where name="%computername%" set AutomaticManagedPagefile=True >nul
echo ✔ Memoria otimizada!
echo MEMORIA OK >> %LOG%
pause
goto menu

:: ================= REDE =================
:rede
call :loading
echo Resetando rede...
ipconfig /flushdns >nul
ipconfig /release >nul
ipconfig /renew >nul
netsh int ip reset >nul
netsh winsock reset >nul
echo ✔ Rede otimizada!
echo REDE OK >> %LOG%
pause
goto menu

:: ================= SERVICOS =================
:serv
call :loading
echo Ajustando servicos...

sc stop DiagTrack >nul
sc config DiagTrack start=disabled >nul

sc stop SysMain >nul
sc config SysMain start=disabled >nul

:: OBS: WSearch NAO FOI ALTERADO (indexacao preservada)

echo ✔ Servicos ajustados!
echo SERVICOS OK >> %LOG%
pause
goto menu

:: ================= REPARO =================
:reparo
echo.
echo Verificando integridade do sistema...
sfc /scannow
echo Executando DISM...
DISM /Online /Cleanup-Image /RestoreHealth
echo ✔ Sistema verificado!
echo REPARO OK >> %LOG%
pause
goto menu

:: ================= DISCO =================
:disco
echo.
echo Verificando disco...
chkdsk C: /f
echo ✔ Disco verificado!
echo DISCO OK >> %LOG%
pause
goto menu

:: ================= TUDO =================
:tudo
call :loading

echo Executando otimizacao completa...

call :limpeza
call :init
call :mem
call :rede
call :serv

echo.
echo ============================================================
echo        OTIMIZACAO FINALIZADA COM SUCESSO
echo ============================================================
echo.
echo           DESENVOLVIDO POR KOVEIRO
echo.

echo FINAL OK >> %LOG%
pause
goto menu