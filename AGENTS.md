# Guidance for coding assistants

This repository documents Revo Scan 6 compatibility on NVIDIA RTX Spark N1X
systems running Windows on Arm. It also provides a small x64 CUDA diagnostic
and a PowerShell log reader. Start with [README.md](README.md). Use
[FINDINGS.md](FINDINGS.md) for the original experiment and
[TESTING.md](TESTING.md) for the test procedure.

## Diagnose the user's machine

- Start read-only. Record the OS architecture, exact app build, GPU, driver,
  scanner, firmware, connection and scan mode. Mark missing values as unknown.
- Check the installed DLL versions, hashes and signatures before comparing
  them with the reference build. Never assume offsets carry across builds.
- Review the tools before running them. The diagnostic loads the bundled
  CUDA runtime from the default Revo Scan 6 installation. Confirm the path
  and source of that DLL. No administrator privileges are needed.
- Match log events to one launch and scan. The log reader can include older
  sessions. Keep the raw files local.

## Interpret results

Distinguish CUDA enumeration, app selection, backend initialization, capture,
fusion and export. A selected GPU or successful allocation alone cannot prove
kernel execution. Report benchmark FPS separately from capture speed.

The reference scan used two changes together. It does not establish that both
were needed. Test selection alone first. A direct module load failure may
miss the application's normal runtime fallback. Investigate depth timeouts
separately, since they occurred with acceleration both enabled and disabled.

## Keep experiments reversible

For a requested local experiment, explain the proposed change, risks and
rollback before editing. Preserve the signed installation. Use a separate
test copy and disposable project. Close the app and back up settings first,
because both copies can share preferences and projects. Keep system security
protections enabled. Never commit vendor binaries, extracted GPU code,
scanner data, private paths or raw logs.

## Check changes to this repository

- Keep the diagnostic x64 so it exercises the Windows x64 runtime on Arm.
  Build in a scratch directory. The build script writes RevoCudaCheck.exe
  into the current directory and can replace an existing file.
- From the repository root, use the following PowerShell commands on a
  Windows test machine with a trusted Revo Scan installation.

~~~powershell
$tools = (Resolve-Path .\tools).Path
$scratch = New-Item -ItemType Directory -Path (Join-Path $env:TEMP ([guid]::NewGuid().ToString()))
Push-Location $scratch.FullName
try {
    & "$tools\Build.ps1"
    .\RevoCudaCheck.exe
    if ($LASTEXITCODE -ne 0) { throw 'CUDA diagnostic failed' }
} finally {
    Pop-Location
}
~~~

- Test log-reader changes with synthetic RevoScan6.log and sdk.log files
  using `.\tools\Read-RevoLog.ps1 -LogFolder <folder>`. Verify that only
  timestamps, fixed event names and numeric values appear in event output.
- If replacing the published diagnostic, verify the downloaded binary and
  update SHA256SUMS.txt and the README checksum together. Report any tests
  you could not run.
- Keep each prompt in [PROMPTS.md](PROMPTS.md) in one copyable code block
  with lines around 65 characters wide.

## Share compatibility results

Follow [the report template](.github/ISSUE_TEMPLATE/compatibility.md) and
[Prompt 4](PROMPTS.md#4-turn-my-test-into-a-useful-report). Include failures,
recovery steps and unverified outcomes. Remove usernames, project identifiers,
paths, timestamps and serial numbers. Omit screenshots and raw logs.

Show the user the draft. After approval, post a public comment on
[issue #1](https://github.com/erenken/revoscan-n1x/issues/1) and return the
comment link. If posting is unavailable, give the user the Markdown and issue
link. Check for an existing comment before retrying a submission.
