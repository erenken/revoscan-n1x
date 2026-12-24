param([string]$LogFolder = "$HOME\AppData\Local\Revopoint\RevoScan6\logs")
$ErrorActionPreference = 'Stop'
# Output only fixed labels and numeric values. Never print raw log lines.
$rules = [ordered]@{
    FilterRejected = 'DeviceQuery returned no NVIDIA discrete GPU after filter'
    CUDADevice = 'selected CUDA device id=(\d+)'
    FusionRequested = 'fusion_useGpuTsdf=(\d+)'
    BackendReady = 'GPU backend pre-init SUCC'
    CompletedFrames = 'actualFrameCount=(\d+)'
    BenchmarkFPS = 'm_calcFps:(\d+(?:\.\d+)?)'
    DepthTimeout = 'Depth stream wait recv first frame timeout'
}
foreach ($file in 'RevoScan6.log','sdk.log') {
    $path = Join-Path $LogFolder $file
    if (!(Test-Path -LiteralPath $path -PathType Leaf)) { Write-Warning "Missing $file"; continue }
    $events = foreach ($line in (Get-Content -LiteralPath $path -Tail 30000)) {
        if ($line -notmatch '^\[?(\d{4}-\d\d-\d\d \d\d:\d\d:\d\d)') { continue }
        $time = $Matches[1]
        foreach ($key in $rules.Keys) {
            if ($line -match $rules[$key]) {
                [pscustomobject]@{Time=$time; Event=$key; Value=$Matches[1]}
            }
        }
    }
    $events | Select-Object -Last 25
}
