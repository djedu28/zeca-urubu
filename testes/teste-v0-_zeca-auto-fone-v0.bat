@echo off
setlocal enabledelayedexpansion

REM Cria tarefa agendada para detectar conexão de dispositivo de áudio
@REM schtasks /create /tn "ZecaUrubuAudioConnect" /tr "\"%~dp0zerando-a-maldade.bat\"" /sc onevent /ec "Microsoft-Windows-Kernel-PnP/Configuration" /mo "*[System[Provider[@Name='Microsoft-Windows-Kernel-PnP'] and EventID=400]]" /rl highest /f

@REM O comando acima é para criar uma tarefa agendada no Windows usando schtasks.exe. Aqui está a explicação detalhada:

@REM schtasks /create: Cria uma nova tarefa no Agendador de Tarefas.
@REM /tn "ZecaUrubuAudioConnect": Define o nome da tarefa como "ZecaUrubuAudioConnect".
@REM /tr "\"%~dp0zerando-a-maldade.bat\"": Especifica o comando a executar (o script zerando-a-maldade.bat com caminho absoluto via %~dp0).
@REM /sc onevent: Define o gatilho como um evento (não baseado em tempo).
@REM /ec "Microsoft-Windows-Kernel-PnP/Configuration": Indica o log de eventos a monitorar (configuração de dispositivos PnP).
@REM /mo "*[System[Provider[@Name='Microsoft-Windows-Kernel-PnP'] and EventID=400]]": Filtro XPath para o evento específico (ID 400, chegada de dispositivo).
@REM /rl highest: Executa a tarefa com privilégios elevados (necessário para alterações no sistema).
@REM /f: Força a criação, sobrescrevendo uma tarefa existente com o mesmo nome.
@REM Essa tarefa dispara automaticamente quando um dispositivo de áudio é conectado, executando o script. Execute como administrador para criá-la. Para ativar, remova o @REM e execute o script.

