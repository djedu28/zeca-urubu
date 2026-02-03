$ScriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
$CaminhoDoSeuScript = Join-Path $ScriptPath "zeca-play.bat"


Write-Host "caminho: $CaminhoDoSeuScript" -ForegroundColor Green