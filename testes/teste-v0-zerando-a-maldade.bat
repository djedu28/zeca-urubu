@echo off
setlocal enabledelayedexpansion

@REM REM Cria tarefa agendada para detectar conexão de dispositivo de áudio
@REM schtasks /create /tn "ZecaUrubuAudioConnect" /tr "\"%~dp0zerando-a-maldade.bat\"" /sc onevent /ec "Microsoft-Windows-Kernel-PnP/Configuration" /mo "*[System[Provider[@Name='Microsoft-Windows-Kernel-PnP'] and EventID=400]]" /rl highest /f

REM Script para detectar conexão de fone de ouvido e reproduzir som
REM Compatível com fones USB, 3.5mm e Bluetooth

@REM powershell -Command "Add-Type –AssemblyName System.Windows.Forms; [System.Media.SoundPlayer]::new('anime-ahh.wav').PlaySync()"

:loop
REM Verifica dispositivos de áudio conectados
for /f "tokens=*" %%A in ('wmic path win32_sounddevice get name ^| findstr /i "headphone\|headset\|fone\|bluetooth"') do (
    set "device=%%A"
    if not "!device!"=="" (
        echo Fone detectado: !device!
        
        REM Aguarda 2 segundos
        timeout /t 2 /nobreak
        
        REM Reproduz o arquivo de áudio
        powershell -Command "Add-Type –AssemblyName System.Windows.Forms; [System.Media.SoundPlayer]::new('anime-aah.wav').PlaySync()"
        
        REM Aguarda antes de verificar novamente
        timeout /t 5 /nobreak
    )
)

@REM REM Verifica a cada 10 segundos
timeout /t 10 /nobreak
goto loop