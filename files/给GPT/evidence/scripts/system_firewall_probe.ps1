$ErrorActionPreference = 'Continue'
$ev = 'D:\desk-top\NVIDIA DGX Spark黑客松\ic27-tmp\g1a-20261227\evidence-stageb\1a'
$out = @()
$out += "ts=$(Get-Date -Format o)"
$out += "whoami=$([Security.Principal.WindowsIdentity]::GetCurrent().Name) pid=$PID"
$out += "culture=$([System.Threading.Thread]::CurrentThread.CurrentCulture.Name) ui=$([System.Threading.Thread]::CurrentThread.CurrentUICulture.Name)"
$rules = Get-NetFirewallRule | Select-Object Name,DisplayName,Direction,Action,Enabled,Profile | Sort-Object Name
$out += "count=$(@($rules).Count)"
$text = ($rules | ForEach-Object { "$($_.Name)|$($_.DisplayName)|$($_.Direction)|$($_.Action)|$($_.Enabled)|$($_.Profile)" }) -join "`n"
$sha=[System.Security.Cryptography.SHA256]::Create()
$h=([BitConverter]::ToString($sha.ComputeHash([Text.Encoding]::UTF8.GetBytes($text))) -replace '-','').ToLower()
$out += "hash=$h"
$out += "first5=" + (($rules | Select-Object -First 5 | ForEach-Object { "$($_.Name)|$($_.DisplayName)|$($_.Direction)|$($_.Action)" }) -join ' ;; ')
$out += "dir_type=" + $rules[0].Direction.GetType().FullName + " dir_value=" + $rules[0].Direction
$out -join "`n" | Set-Content (Join-Path $ev 'system_probe_output.txt') -Encoding UTF8
