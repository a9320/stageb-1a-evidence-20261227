$ErrorActionPreference = 'Stop'
$ev = 'D:\desk-top\NVIDIA DGX Spark黑客松\ic27-tmp\g1a-20261227\evidence-stageb\1a'
$group = 'bench-pilot-1a-temp'
$taskName = 'BenchPilot-1a-Guard-FaultTest-20261227'
$restoreScript = Join-Path $ev 'scripts\restore_guard.ps1'
$curl = Join-Path $ev 'tools\curl-1a.exe'
$baselineHash = '6c7568966b044c752f5bf031e2679eaa09417602b2afee9f8a6343a743f0556e'
$log = @()
function L($s){ $script:log += "$(Get-Date -Format o) $s"; Write-Output "$(Get-Date -Format o) $s" }
trap {
  $e = "$(Get-Date -Format o) TRAP: $($_.Exception.Message) | $($_.InvocationInfo.PositionMessage)"
  try { $script:log += $e; $script:log | Set-Content (Join-Path $ev 'guard_fault_setup_log.txt') -Encoding UTF8 } catch { }
  try { $e | Set-Content (Join-Path $ev 'guard_fault_setup_ERROR.txt') -Encoding UTF8 } catch { }
  exit 1
}
$id = [Security.Principal.WindowsIdentity]::GetCurrent()
$pr = New-Object Security.Principal.WindowsPrincipal($id)
L "is_admin=$($pr.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) user=$($id.Name)"
if (-not $pr.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) { L 'NOT_ADMIN_ABORT'; exit 2 }
if (-not (Test-Path $curl)) { Copy-Item 'C:\Windows\System32\curl.exe' $curl; L "curl_copied=$((Get-FileHash $curl -Algorithm SHA256).Hash.ToLower())" }
$rules = Get-NetFirewallRule | Select-Object Name,DisplayName,Direction,Action,Enabled,Profile | Sort-Object Name
$text = ($rules | ForEach-Object { "$($_.Name)|$($_.DisplayName)|$($_.Direction)|$($_.Action)|$($_.Enabled)|$($_.Profile)" }) -join "`n"
$sha=[System.Security.Cryptography.SHA256]::Create(); $h=([BitConverter]::ToString($sha.ComputeHash([Text.Encoding]::UTF8.GetBytes($text))) -replace '-','').ToLower()
L "pre_rules_count=$(@($rules).Count) pre_hash=$h match_baseline=$($h -eq $baselineHash)"
$preGroup = @(Get-NetFirewallRule -Group $group -ErrorAction SilentlyContinue).Count
L "pre_group_count=$preGroup"
$rule = New-NetFirewallRule -DisplayName 'bench-pilot-1a-dummy-block' -Group $group -Direction Outbound -Action Block -Program $curl -Profile Any -Enabled True -ErrorAction Stop
L "dummy_rule_created name=$($rule.Name) display=$($rule.DisplayName)"
$now = Get-Date
$triggerAt = $now.AddSeconds(90)
$arg = '-NoProfile -ExecutionPolicy Bypass -File "' + $restoreScript + '"'
$action = New-ScheduledTaskAction -Execute 'powershell.exe' -Argument $arg
$trigger = New-ScheduledTaskTrigger -Once -At $triggerAt
$principal = New-ScheduledTaskPrincipal -UserId 'SYSTEM' -LogonType ServiceAccount -RunLevel Highest
$settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -StartWhenAvailable -ExecutionTimeLimit (New-TimeSpan -Minutes 5)
Register-ScheduledTask -TaskName $taskName -Action $action -Trigger $trigger -Principal $principal -Settings $settings -Force | Out-Null
L "task_registered name=$taskName trigger_at=$($triggerAt.ToString('o')) restore_script=$restoreScript"
try { (Export-ScheduledTask -TaskName $taskName) | Set-Content (Join-Path $ev 'guard_task.xml') -Encoding UTF8 } catch { L "export_xml_failed=$($_.Exception.Message)" }
$main = Start-Process -FilePath 'powershell.exe' -ArgumentList '-NoProfile','-Command','Start-Sleep -Seconds 600' -PassThru
L "main_pid=$($main.Id) main_started=$((Get-Date).ToString('o'))"
Start-Sleep -Seconds 2
Stop-Process -Id $main.Id -Force -ErrorAction SilentlyContinue
L "main_killed=$($main.Id) at=$((Get-Date).ToString('o'))"
$setupObj = [ordered]@{ timestamp = $now.ToString('o'); trigger_at = $triggerAt.ToString('o'); task_name = $taskName; dummy_rule_id = $rule.Name; dummy_rule_display = $rule.DisplayName; curl = $curl; curl_sha256 = (Get-FileHash $curl -Algorithm SHA256).Hash.ToLower(); main_pid = $main.Id; pre_total = @($rules).Count; pre_hash = $h; pre_group_count = $preGroup }
$setupObj | ConvertTo-Json -Depth 4 | Set-Content (Join-Path $ev 'guard_fault_setup.json') -Encoding UTF8
$log | Set-Content (Join-Path $ev 'guard_fault_setup_log.txt') -Encoding UTF8
