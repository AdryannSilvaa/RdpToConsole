# RdpToConsole

Manter a sessão gráfica do Windows ativa após desconexão do RDP (Remote Desktop Protocol).

## O que é

Quando você acessa um PC via RDP e desconecta, a sessão gráfica pode "desligar" — isso atrapalha quem precisa que a interface continue ativa, como para capturas de tela, gravação, ou uso de apps que dependem de GUI.

Este projeto usa o comando `tscon` para "desanexar" a sessão RDP e passar o controle para o console local, mantendo a GUI ativa.

## Arquivos do projeto

- `rdptoconsole.ps1`: Script PowerShell para manter a sessão ativa.
- `rdptoconsole.bat`: Script batch equivalente para o mesmo fim.
- `autorun-example.xml`: Exemplo de tarefa agendada do Windows para executar o script automaticamente no logon.
- `README.md`: Este arquivo de documentação.

## Como usar

1. Execute o script PowerShell `rdptoconsole.ps1` como Administrador para manter a sessão ativa após desconexão.
2. Ou execute `rdptoconsole.bat` como Administrador.
3. Para automação, importe o arquivo `autorun-example.xml` no Agendador de Tarefas do Windows.

## Para que serve

- Manter sessões GUI ativas em servidores/headless (sem monitor físico).
- Permitir que softwares como `html2canvas`, Chrome, OBS, entre outros, funcionem corretamente em sessões remotas.
- Evitar que aplicações gráficas parem após desconexão do RDP.

## Importante

- Precisa ser executado com permissão de administrador.
- Testado em Windows 10/11 e Windows Server.
- O comando `tscon` transfere a sessão para o console local — por isso funciona apenas localmente.
