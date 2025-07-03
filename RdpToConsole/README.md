# RdpToConsole

Este projeto mantém a sessão gráfica ativa no Windows após o fechamento do RDP.

🧩 Útil para:
- Captura com html2canvas
- Ambientes headless (sem monitor físico)
- Scripts que dependem de interface gráfica (ex: Chrome, OBS)

## Como usar

1. Execute `RdpToConsole.ps1` com permissão de administrador.
2. Ou execute `RdpToConsole.bat` como administrador.
3. Para automação, use o exemplo de tarefa agendada incluído.

## Automação

Importe `autorun-example.xml` no Agendador de Tarefas para execução automática ao logar.