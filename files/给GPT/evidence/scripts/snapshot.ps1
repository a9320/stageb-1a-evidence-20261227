$ErrorActionPreference = 'Continue'
$ev = 'D:\desk-top\NVIDIA DGX Spark黑客松\ic27-tmp\g1a-20261227\evidence-stageb\1a'
$out = @()
$out += "timestamp=$(Get-Date -Format o)"
$out += '--- firewall profiles ---'
$p = Get-NetFirewallProfile | Select-Object Name,Enabled,DefaultInboundAction,DefaultOutboundAction | Sort-Object Name
$p | ConvertTo-Json | Set-Content (Join-Path $ev 'firewall_profiles.json') -Encoding UTF8
$p | Format-Table -AutoSize | Out-String | ForEach-Object { $out += $_.Trim() }
$rules = Get-NetFirewallRule | Select-Object Name,DisplayName,Direction,Action,Enabled,Profile | Sort-Object Name
$rules | ConvertTo-Json -Depth 4 | Set-Content (Join-Path $ev 'firewall_rules_snapshot.json') -Encoding UTF8
$text = ($rules | ForEach-Object { "$($_.Name)|$($_.DisplayName)|$($_.Direction)|$($_.Action)|$($_.Enabled)|$($_.Profile)" }) -join "`n"
$sha = [System.Security.Cryptography.SHA256]::Create()
$h = ([BitConverter]::ToString($sha.ComputeHash([Text.Encoding]::UTF8.GetBytes($text))) -replace '-','').ToLower()
$out += "rules_count=$(@($rules).Count) rules_hash=$h"
$procs = Get-CimInstance Win32_Process | Where-Object { $_.Name -match 'docker|wsl|vmmem|vpnkit|llama|inference' } | Select-Object ProcessId,ParentProcessId,Name,ExecutablePath,CreationDate | Sort-Object ProcessId
$procs | ConvertTo-Json -Depth 4 | Set-Content (Join-Path $ev 'process_inventory.json') -Encoding UTF8
$out += "related_process_count=$(@($procs).Count)"
$out | Set-Content (Join-Path $ev '00_state_before.txt') -Encoding UTF8
$out | Write-Output
