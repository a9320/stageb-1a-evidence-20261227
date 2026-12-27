$ErrorActionPreference = 'Stop'
$script = 'D:\desk-top\NVIDIA DGX Spark黑客松\ic27-tmp\g1a-20261227\evidence-stageb\1a\scripts\guard_fault_injection_setup.ps1'
try {
    $arg = '-NoProfile -ExecutionPolicy Bypass -File "' + $script + '"'
    $p = Start-Process -FilePath 'powershell.exe' -ArgumentList $arg -Verb RunAs -PassThru -Wait
    Write-Output "elevated_exit=$($p.ExitCode)"
} catch { Write-Output "ELEVATION_FAILED: $($_.Exception.Message)" }
