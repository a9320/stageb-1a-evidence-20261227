$ErrorActionPreference = 'Stop'
$ev = 'D:\desk-top\NVIDIA DGX Spark黑客松\ic27-tmp\g1a-20261227\evidence-stageb\1a'
$probe = Join-Path $ev 'scripts\system_firewall_probe.ps1'
$taskName = 'BenchPilot-1a-SystemProbe-20261227'
$id = [Security.Principal.WindowsIdentity]::GetCurrent()
$pr = New-Object Security.Principal.WindowsPrincipal($id)
Write-Output "is_admin=$($pr.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) user=$($id.Name)"
if (-not $pr.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) { Write-Output 'NOT_ADMIN'; exit 2 }
$triggerAt = (Get-Date).AddSeconds(12)
$action = New-ScheduledTaskAction -Execute 'powershell.exe' -Argument ('-NoProfile -ExecutionPolicy Bypass -File "' + $probe + '"')
$trigger = New-ScheduledTaskTrigger -Once -At $triggerAt
$principal = New-ScheduledTaskPrincipal -UserId 'SYSTEM' -LogonType ServiceAccount -RunLevel Highest
$settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -StartWhenAvailable -ExecutionTimeLimit (New-TimeSpan -Minutes 3)
Register-ScheduledTask -TaskName $taskName -Action $action -Trigger $trigger -Principal $principal -Settings $settings -Force | Out-Null
Write-Output "task_registered trigger_at=$($triggerAt.ToString('o'))"
Start-ScheduledTask -TaskName $taskName
for ($i = 0; $i -lt 30; $i++) { Start-Sleep -Seconds 2; $t = Get-ScheduledTask -TaskName $taskName -ErrorAction SilentlyContinue; if ($t -and $t.State -ne 'Running' -and (Test-Path (Join-Path $ev 'system_probe_output.txt'))) { break } }
try { Unregister-ScheduledTask -TaskName $taskName -Confirm:$false -ErrorAction SilentlyContinue } catch {}
Write-Output "task_unregistered"
# elevated-user hash for comparison
$rules = Get-NetFirewallRule | Select-Object Name,DisplayName,Direction,Action,Enabled,Profile | Sort-Object Name
$text = ($rules | ForEach-Object { "$($_.Name)|$($_.DisplayName)|$($_.Direction)|$($_.Action)|$($_.Enabled)|$($_.Profile)" }) -join "`n"
$sha=[System.Security.Cryptography.SHA256]::Create(); $h=([BitConverter]::ToString($sha.ComputeHash([Text.Encoding]::UTF8.GetBytes($text))) -replace '-','').ToLower()
Write-Output ("elevated_user_hash=$h count=$(@($rules).Count)")
$sum = @("probe_done=$(Get-Date -Format o)", "elevated_user_hash=$h")
$sum | Set-Content (Join-Path $ev 'system_probe_elevated_hash.txt') -Encoding UTF8
