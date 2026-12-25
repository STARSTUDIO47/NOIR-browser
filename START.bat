@echo off
chcp 65001 >nul
title NOIR 1.3 beta
cd /d "%~dp0"

if exist node_modules\electron\dist\electron.exe goto run

echo ============================================
echo  NOIR: nachalnaya nastroyka. Odin raz.
echo  Jdite 2-5 minut, ne zakryvajte okno!
echo ============================================

if not exist node_modules\noir.flag (
  if not exist node_modules mkdir node_modules
  echo [1/3] Ustanavlivaem pakety...
  call npm install --no-audit --no-fund
  echo ok > node_modules\noir.flag
)

if not exist node_modules\electron\dist\electron.exe (
  echo [2/3] Skachivaem dvizhok Electron. Odin raz. Jdite!
  if exist dl.zip del dl.zip
  powershell -Command "$ProgressPreference='SilentlyContinue'; [Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri 'https://npmmirror.com/mirrors/electron/31.7.7/electron-v31.7.7-win32-x64.zip' -OutFile dl.zip"
  if not exist dl.zip goto err
  echo Raspakovyvaem...
  if not exist node_modules\electron\dist mkdir node_modules\electron\dist
  powershell -Command "Expand-Archive -Path dl.zip -DestinationPath node_modules\electron\dist -Force"
  if not exist node_modules\electron\dist\electron.exe goto err
  echo electron.exe> node_modules\electron\path.txt
  del dl.zip
)

echo [3/3] Gotovo!
:run
echo Zapusk NOIR...
node_modules\electron\dist\electron.exe .
echo.
echo ============================================
echo  NOIR zakrylsya. Esli vyshe byl krasnyj
echo  tekst - sfotografirujte i otpravte Alise.
echo ============================================
pause
exit

:err
echo.
echo OSHIBKA: ne udalos skachat dvizhok.
echo Proverte internet i zapustite fail eshche raz.
pause
