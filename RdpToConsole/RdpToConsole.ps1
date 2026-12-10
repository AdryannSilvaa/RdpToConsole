<#
.SYNOPSIS
    Mantém a sessão gráfica do Windows ativa após sair do RDP.

.DESCRIPTION
    Transfere a sessão RDP atual para o console local com o comando tscon.
    A conexão RDP é encerrada, mas a sessão continua logada e com a interface
    gráfica ativa (útil para automações, capturas de tela, OBS, Chrome etc.).

    Execute DE DENTRO da sessão RDP, como Administrador, no lugar de fechar a janela do RDP.

.PARAMETER SessionId
    Opcional. Id da sessão a transferir. Se omitido, usa a sessão do próprio script.

.NOTES
    CORREÇÕES em relação à versão anterior:
    - A versão anterior lia o Id com "query session" + split por espaços. Quando a linha
      não começava com ">", o primeiro item ficava vazio e o script pegava o NOME DO
      USUÁRIO no lugar do Id. Ela também pegava a linha do listener "rdp-tcp" (Id 65536).
      Agora o Id vem do próprio processo, sem depender do texto (nem do idioma) do Windows.
    - Verifica se está rodando como Administrador e se a sessão é mesmo uma sessão RDP.
#>
[CmdletBinding()]
param(
    [int]$SessionId = (Get-Process -Id $PID).SessionId
)

$ErrorActionPreference = 'Stop'

$principal = New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())
if (-not $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Error "Execute este script como Administrador (o tscon exige privilégios elevados)."
    exit 1
}

# Quando executado pelo Agendador de Tarefas a variável SESSIONNAME pode não existir;
# nesse caso seguimos com o Id da sessão do processo.
if (-not $PSBoundParameters.ContainsKey('SessionId') -and $env:SESSIONNAME -and $env:SESSIONNAME -notlike 'RDP-Tcp*') {
    Write-Warning "A sessão atual ('$env:SESSIONNAME') não parece ser uma sessão RDP. Nada a fazer."
    exit 0
}

Write-Host "Transferindo a sessão $SessionId para o console local..."
& "$env:SystemRoot\System32\tscon.exe" $SessionId /dest:console

if ($LASTEXITCODE -ne 0) {
    Write-Error "tscon retornou o código $LASTEXITCODE. A sessão não foi transferida."
    exit $LASTEXITCODE
}
