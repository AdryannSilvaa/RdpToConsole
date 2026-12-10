# 🖥️ RdpToConsole

Mantém a sessão gráfica do Windows **ativa** depois de sair do RDP (Remote Desktop Protocol).

## O problema

Quando você fecha a janela do RDP, a sessão fica *desconectada*: o Windows para de renderizar a área de trabalho. Isso quebra tudo que depende da interface gráfica, como automações de UI, capturas de tela (`html2canvas`, Selenium/Chrome), gravação no OBS etc.

## A solução

O comando `tscon` transfere a sessão RDP para o **console local**. A conexão remota é encerrada, mas a sessão continua logada e com a interface gráfica ativa, como se houvesse um monitor ligado.

## Arquivos

| Arquivo | Descrição |
|---|---|
| `RdpToConsole/RdpToConsole.ps1` | Script principal. Obtém o Id da sessão atual, verifica privilégios de administrador e executa o `tscon`. |
| `RdpToConsole/RdpToConsole.bat` | Atalho que chama o script PowerShell (útil para "Executar como administrador"). |
| `RdpToConsole/autorun-example.xml` | Tarefa agendada de exemplo, sob demanda e já elevada, para rodar sem prompt de UAC. |

## Como usar

**Opção 1: manual**

1. Dentro da sessão RDP, clique com o botão direito em `RdpToConsole.bat` e escolha **Executar como administrador**.
2. A janela do RDP fecha, mas a sessão continua ativa no servidor.

**Opção 2: atalho sem UAC (recomendado)**

1. Copie a pasta para `C:\RdpToConsole`.
2. Importe `autorun-example.xml` no **Agendador de Tarefas** com o nome `RdpToConsole`.
3. Crie um atalho na área de trabalho apontando para:
   ```
   schtasks /run /tn "RdpToConsole"
   ```
4. Use esse atalho no lugar de fechar a janela do RDP.

> O script também aceita um Id de sessão específico: `.\RdpToConsole.ps1 -SessionId 2`

## Importante

- Precisa de permissão de **administrador**.
- O computador remoto fica com a sessão desbloqueada no console. Use apenas em máquinas de confiança ou em servidores sem acesso físico.
- Testado em Windows 10/11 e Windows Server.

## Histórico de correções

- O Id da sessão era lido do texto do `query session` com `split`. Em linhas sem `>` o script pegava o **nome do usuário** no lugar do Id, e também tentava conectar o *listener* `rdp-tcp` (Id 65536). Agora o Id vem do próprio processo, sem depender do idioma do Windows.
- A tarefa de exemplo usava gatilho de **logon**, o que derrubava a conexão RDP logo ao entrar. Agora ela é executada sob demanda.
- Adicionadas verificação de administrador e mensagens de erro claras.

![PowerShell](https://img.shields.io/badge/PowerShell-5391FE?style=flat&logo=powershell&logoColor=white)
![Windows](https://img.shields.io/badge/Windows-0078D6?style=flat&logo=windows&logoColor=white)
