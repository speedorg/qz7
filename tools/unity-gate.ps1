# Compile the project and run its EditMode tests in one batch Editor run. Prints only a short, path-free summary.
param([string]$Unity = $env:UNITY_EXE)
$root = (Get-Location).Path; $out = Join-Path $root 'out'
New-Item -ItemType Directory -Force $out | Out-Null
Remove-Item "$out\r.xml", "$out\u.log" -ErrorAction SilentlyContinue
$warm = Test-Path "$root\Library\ArtifactDB"
Remove-Item Env:_CLUSTER_NETWORK_NAME_ -ErrorAction SilentlyContinue
$t = Get-Date
$a = "-batchmode -nographics -automated -projectPath `"$root`" -runTests -testPlatform EditMode -testResults `"$out\r.xml`" -logFile `"$out\u.log`""
$p = Start-Process -FilePath $Unity -ArgumentList $a -PassThru -WindowStyle Hidden
$h = $p.Handle
Set-Content "$out\unity.pid" $p.Id
if (-not $p.WaitForExit(1500000)) { Stop-Process -Id $p.Id -Force; Write-Output 'unity-gate: TIMEOUT'; exit 1 }
$s = [int]((Get-Date) - $t).TotalSeconds
Write-Output "unity-gate: Library warm=$warm, Editor run ${s}s, exit $($p.ExitCode)"
Select-String -Path "$out\u.log" -Pattern 'error CS\d+' | Where-Object { $_.Line -notmatch '^##utp' } | ForEach-Object { $_.Line.Replace("$root\\", '') } | Sort-Object -Unique | Select-Object -First 20
if (-not (Test-Path "$out\r.xml")) { Write-Output 'unity-gate: no test results (compile error or Editor failure): FAIL'; exit 1 }
$x = ([xml](Get-Content "$out\r.xml")).'test-run'
Write-Output "unity-gate: tests total=$($x.total) passed=$($x.passed) failed=$($x.failed)"
if ([int]$x.failed -ne 0 -or [int]$x.passed -lt 1 -or $p.ExitCode -ne 0) { exit 1 }
exit 0
