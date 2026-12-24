# PowerShell field guide

Run these from the extracted repository root. These checks work without replacing files. A custom install needs a different $app path. Only load DLLs from a trusted installation.

## Record the baseline

~~~powershell
$app = 'C:\Program Files\Revo Scan 6'
$local = Join-Path $HOME 'AppData\Local\Revopoint\RevoScan6'
$logs = Join-Path $local 'logs'
(Get-Item "$app\RevoScan6.exe").VersionInfo.FileVersion
foreach ($name in 'common.dll','RPAGPUAlgorithm.dll','cudart64_12.dll') {
    $file = Join-Path $app $name
    Get-FileHash $file -Algorithm SHA256
    Get-AuthenticodeSignature $file | Select-Object Status,Path
}
(Get-Content "$local\config\revoscan.cfg" -Raw | ConvertFrom-Json).performance |
    Select-Object scannerDeviceType,useGpuAcceleration
~~~

Compare with [the original build](FINDINGS.md). Settings record a preference. They cannot establish actual device selection.

## Watch a single session

Open a separate PowerShell window and run this before launching Revo Scan. Stop with Ctrl+C. The output may contain private information. Keep it local.

~~~powershell
Get-Content "$HOME\AppData\Local\Revopoint\RevoScan6\logs\RevoScan6.log" -Tail 0 -Wait |
    Select-String 'selected CUDA device|DeviceQuery|fusion_useGpuTsdf|GPU backend pre-init|actualFrameCount|m_calcFps|CUDA_ERROR'
~~~

To sample system-wide GPU utilization once a second in another terminal, run the following. Some drivers report N/A. Other applications and rendering can contribute to the numbers.

~~~powershell
nvidia-smi --query-gpu=timestamp,name,utilization.gpu,memory.used --format=csv -l 1
~~~

To review just the numeric events later, use the included reader. For a saved log folder, pass -LogFolder followed by its path.

~~~powershell
.\tools\Read-RevoLog.ps1 | Sort-Object Time | Format-Table -AutoSize
~~~

## Compare results

1. Record the scanner, firmware, connection, app build, driver and scan mode. Use a spare project and a small static object.
2. Capture a CPU baseline. Record time to first depth frame, frame count, fusion time and visible defects.
3. If the UI offers GPU acceleration, select it and save. Keep the object, distance, lighting and scan settings fixed. Use a fresh project.
4. Compare the event timestamps, exported geometry and repeatability. A benchmark score alone cannot confirm hardware acceleration.
5. If video disappears, stop the test, close the app, and restore the previous acceleration mode in Options. Restart the original installation. If the UI is inaccessible, restore only a known-good backup of your own settings with the app closed. Keep project files intact.
6. Report failures as well as successes. Avoid installing modified DLLs from strangers. Prefer an official test build.
