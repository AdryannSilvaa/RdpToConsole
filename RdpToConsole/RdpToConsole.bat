@echo off
:: Mantém a GUI ativa após sair do RDP.
:: Execute como Administrador DE DENTRO da sessão RDP, no lugar de fechar a janela.
::
:: CORREÇÃO: a versão anterior usava "tokens=2" na saída do "query session", que retorna
:: o NOME DO USUÁRIO (e não o Id da sessão) e ainda pegava a linha do listener rdp-tcp.
:: Agora o .bat apenas chama o script PowerShell, que obtém o Id de forma confiável.
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0RdpToConsole.ps1" %*
if errorlevel 1 pause
