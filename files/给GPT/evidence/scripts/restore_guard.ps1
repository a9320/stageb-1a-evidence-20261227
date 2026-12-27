$ErrorActionPreference = 'Continue'
$ev = 'D:\desk-top\NVIDIA DGX Spark黑客松\ic27-tmp\g1a-20261227\evidence-stageb\1a'
$group = 'bench-pilot-1a-temp'
$taskName = 'BenchPilot-1a-Guard-FaultTest-20261227'
$baselineHash = '6c7568966b044c752f5bf031e2679eaa09417602b2afee9f8a6343a743f0556e'
$log = @()
function L($s){ $script:log += "$(Get-Date -Format o) $s" }
function HashRules {
  $rules = Get-NetFirewallRule | Select-Object Name,DisplayName,Direction,Action,Enabled,Profile | Sort-Object Name
  $text = ($rules | ForEach-Object { "$($_.Name)|$($_.DisplayName)|$($_.Direction)|$($_.Action)|$($_.Enabled)|$($_.Profile)" }) -join "`n"
  $sha = [System.Security.Cryptography.SHA256]::Create()
  $h = ([BitConverter]::ToString($sha.ComputeHash([Text.Encoding]::UTF8.GetBytes($text))) -replace '-','').ToLower()
  return @(@($rules).Count, $h)
}
$start = Get-Date
L "restore_guard_start as=$([Security.Principal.WindowsIdentity]::GetCurrent().Name) pid=$PID"
$beforeRules = @(Get-NetFirewallRule -Group $group -ErrorAction SilentlyContinue)
$beforeGroupCount = $beforeRules.Count
$beforeNames = @($beforeRules | ForEach-Object { $_.DisplayName })
$b = HashRules; $beforeTotal = $b[0]; $beforeHash = $b[1]
$beforeProfiles = (Get-NetFirewallProfile | Select-Object Name,Enabled,DefaultInboundAction,DefaultOutboundAction | Sort-Object Name | ConvertTo-Json -Depth 4)
L "before_group_count=$beforeGroupCount before_total=$beforeTotal before_hash=$beforeHash"
$removed = @()
foreach ($r in $beforeRules) {
  try { Remove-NetFirewallRule -Name $r.Name -ErrorAction Stop; $removed += $r.DisplayName; L "removed $($r.DisplayName)" }
  catch { L "remove_failed $($r.DisplayName) err=$($_.Exception.Message)" }
}
Start-Sleep -Milliseconds 800
$afterRules = @(Get-NetFirewallRule -Group $group -ErrorAction SilentlyContinue)
$afterGroupCount = $afterRules.Count
$a = HashRules; $afterTotal = $a[0]; $afterHash = $a[1]
$afterProfiles = (Get-NetFirewallProfile | Select-Object Name,Enabled,DefaultInboundAction,DefaultOutboundAction | Sort-Object Name | ConvertTo-Json -Depth 4)
$profilesEqual = ($beforeProfiles -eq $afterProfiles)
$hashMatch = (($afterHash -eq $baselineHash) -and ($afterTotal -eq 661))
$result = if (($afterGroupCount -eq 0) -and $hashMatch -and $profilesEqual) { 'PASS' } else { 'FAIL' }
L "after_group_count=$afterGroupCount after_total=$afterTotal after_hash=$afterHash hash_match=$hashMatch profiles_equal=$profilesEqual result=$result"
$resObj = [ordered]@{
  task = $taskName; started = $start.ToString('o'); ended = (Get-Date).ToString('o')
  run_as = [Security.Principal.WindowsIdentity]::GetCurrent().Name; pid = $PID
  before_group_count = $beforeGroupCount; before_group_names = $beforeNames; removed_names = $removed
  after_group_count = $afterGroupCount; before_total = $beforeTotal; before_hash = $beforeHash
  after_total = $afterTotal; after_hash = $afterHash; baseline_hash = $baselineHash
  hash_match = $hashMatch; profiles_equal = $profilesEqual; result = $result
}
$resJson = $resObj | ConvertTo-Json -Depth 5
try { $resJson | Set-Content (Join-Path $ev 'restore_guard_result.json') -Encoding UTF8; L 'result_written=ev' }
catch { L "ev_write_failed=$($_.Exception.Message)"; try { $resJson | Set-Content 'C:\Users\Lenovo\AppData\Local\Temp\restore_guard_result.json' -Encoding UTF8; L 'result_written=temp' } catch { L 'result_write_failed_both' } }
try { $log | Set-Content (Join-Path $ev 'restore_guard.log') -Encoding UTF8 } catch { }
L "task_unregister_attempt=$taskName"
try { Unregister-ScheduledTask -TaskName $taskName -Confirm:$false -ErrorAction Stop; Add-Content (Join-Path $ev 'restore_guard.log') "$(Get-Date -Format o) task_unregistered=$taskName" }
catch { Add-Content (Join-Path $ev 'restore_guard.log') "$(Get-Date -Format o) task_unregister_failed=$($_.Exception.Message)" }
