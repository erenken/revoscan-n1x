$ErrorActionPreference = 'Stop'
$compiler = Join-Path $env:windir 'Microsoft.NET\Framework64\v4.0.30319\csc.exe'
& $compiler /nologo /platform:x64 /optimize+ /out:RevoCudaCheck.exe (Join-Path $PSScriptRoot 'RevoCudaCheck.cs')
if ($LASTEXITCODE) { throw 'Compilation failed' }
Get-FileHash .\RevoCudaCheck.exe -Algorithm SHA256
