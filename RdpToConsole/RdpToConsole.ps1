# RdpToConsole.ps1
# Script para manter sessão gráfica ativa após desconexão RDP

$sessions = query session | Where-Object { $_ -match "rdp-tcp" }

foreach ($session in $sessions) {
    $parts = $session -split '\s+'
    $sessionId = $parts[2]

    Write-Host "Desanexando sessão RDP ativa: $sessionId"
    tscon $sessionId /dest:console
}