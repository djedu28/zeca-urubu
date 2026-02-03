# Zeca Urubu - acessibilidade com indicação sonora de dispositivos periféricos conectados ao windows

Este projeto oferece ferramentas para adicionar indicações sonoras personalizadas quando dispositivos periféricos são conectados ao seu sistema Windows, melhorando a acessibilidade e a experiência do usuário com um toque de humor HUE BR.

<details>

<summary>Ferramenta para os marotos</summary>

![gif do Zeca Urubu](assets/urubu-zeca.gif)

</details>

## 🌟1ª ferramenta - sinalizador sonoro de dispositivo USB conectado

### 🟢 para ativar

Abra o CMD (linha de comando) nessa pasta e execute o comando

```cmd
ativar.bat
```

> ou execute o arquivo [ativar.bat](ativar.bat) clicando 2 vezes no arquivo pelo **explorer**

### 🔴 para desativar

basta usar os mesmos passos anterior, com o arquivo [desativar.bat](desativar.bat)

## 🌟 2ª ferramenta - sinalizador sonoro de fones de ouvido conectados

Esta ferramenta cria uma tarefa agendada que monitora eventos de conexão de fones de ouvido (EventID 65) e executa um script personalizado.

Para executar esta ação, é necessário escutar os eventos do sistema, e por isso precisará executar com privilégios de administrador.

Execute o powershell como administrador, navegue até a pasta deste projeto, depois execute o script

[`./criar-task-on-plug.ps1`](criar-task-on-plug.ps1)

> Basta escrever `./criar-task-on-plug.ps1` com o `./` no começo para a linha de comando interpretar como um script local.

<details>

<summary>Como funciona:</summary>

> O script `criar-task-on-plug.ps1` configura uma tarefa agendada que é ativada pelo Evento ID 65 do log "Microsoft-Windows-Audio/Operational", especificamente quando o `NewState` é '1' (indicando que um dispositivo de áudio foi conectado). Quando este evento ocorre, o script `zeca-play.bat` é executado.

</details>

## 🚀 Personalização

1. ferramenta 1 - [`ativar.bat`](ativar.bat#L3)
    Para trocar o audio. Você pode modificar [`ativar.bat`](ativar.bat#L3), atualizando a variável [`NOVO_SOM.bat`](ativar.bat#L3) para executar qualquer outro audio., exemplo:

    ```diff
    - 8 | set "NOVO_SOM=anime-ahh.wav"
    + 8 | set "NOVO_SOM=som-conectado.wav"
    ```

2. ferramenta 2 - [`zeca-play.bat`](zeca-play.bat)
    O script `criar-task-on-plug.ps1` está configurado para executar o arquivo `zeca-play.bat` que deve estar na mesma pasta. Certifique-se de que `zeca-play.bat` contenha o comando para reproduzir o som desejado.
    (recomendo usar um arquivo `.wav`). Você pode modificar [`zeca-play.bat`](zeca-play.bat), atualizando a variável [`NOVO_SOM`](zeca-play.bat#L6) para executar qualquer outro audio, seguindo o para a ferramenta 1.

⚠️ O novo som precisa estar na mesma pasta do script

## A ferramenta dos marotos

<details>
<summary>Detalhes sobre o nome do projeto</summary>

![gif do Zeca Urubu](assets/urubu-zeca.gif)

O nome do projeto a as referencias são por conta do audio de exemplo, seguindo a diretiva HUE BR reconhecido pela comunidade nerd.

Audio padrão quando o dispositivo é espetado 🌚 <audio controls src="anime-ahh.wav" title="Audio padrão"></audio>

![alt text](assets/hue-br.jpeg)

</details>

## ⚠️ AVISO ⚠️

- 🛑 **Use por sua própria conta e risco;**
- ❌ Não recomendo usar o audio padrão no dispositivo de trabalho;
- 🙈 Os autores não se responsabilizam pelo uso indevido destes scripts e/ou ferramentas.

----

## 🌟 Sugestões e melhorias

> PRs são bem-vindas

- Sistema de aviso para bateria baixa
- Sistema de aviso para bateria cheia
- Validar aviso para fones Bluetooth

> ### Para **Adaptar o alerta aos dispositivos desconectados**
>
> Este recurso é facilmente realizado lendo os comentários nos scripts e atualizando onde é indicado.
>
>
