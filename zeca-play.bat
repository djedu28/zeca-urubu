@echo off
setlocal enabledelayedexpansion
color 0A

@REM ==================================== só altere aqui
set "NOVO_SOM=anime-ahh.wav"
@REM ===================================================

set "CAMINHO_ABSOLUTO=%~dp0%NOVO_SOM%"

echo "Play no audio %CAMINHO_ABSOLUTO%"

REM Aguarda 2 segundos
timeout /t 2 /nobreak

powershell -Command "[System.Media.SoundPlayer]::new('%CAMINHO_ABSOLUTO%').PlaySync()"
