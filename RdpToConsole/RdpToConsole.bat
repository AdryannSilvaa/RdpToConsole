@echo off
:: Script para manter a GUI ativa após desconexão RDP
for /f "tokens=2 delims= " %%a in ('query session ^| findstr rdp-tcp') do (
    tscon %%a /dest:console
)