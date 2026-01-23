:: @echo off
:: Caminho do novo som antigo
set "ANTIGO_SOM=C:\Windows\Media\Windows Hardware Insert.wav"

:: Comando PowerShell invocado pelo CMD
powershell -Command "Set-Item -Path \"HKCU:\AppEvents\Schemes\Apps\.Default\DeviceConnect\.Current\" -Value \"%ANTIGO_SOM%\""

:: para desconexão
:: Para som de desconexão (Remover USB):
:: Set-Item -Path "HKCU:\AppEvents\Schemes\Apps\.Default\DeviceDisconnect\.Current" -Value "C:\Sons\usb_removido.wav"

echo Som de USB alterado com sucesso!
pause