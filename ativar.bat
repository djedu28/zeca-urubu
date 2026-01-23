:: @echo off
:: Caminho do novo som de conexão
set "NOVO_SOM=anime-ahh.wav"
set "CAMINHO_ABSOLUTO=%~dp0%NOVO_SOM%"

:: Comando PowerShell invocado pelo CMD
powershell -Command "Set-Item -Path \"HKCU:\AppEvents\Schemes\Apps\.Default\DeviceConnect\.Current\" -Value \"%CAMINHO_ABSOLUTO%\""


:: para desconexão
:: Para som de desconexão (Remover USB):
:: Set-Item -Path "HKCU:\AppEvents\Schemes\Apps\.Default\DeviceDisconnect\.Current" -Value "C:\Sons\usb_removido.wav"

echo Som de USB alterado com sucesso!
pause