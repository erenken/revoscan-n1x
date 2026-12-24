# Revo Scan 6 on NVIDIA RTX Spark N1X

**Why can Windows see an RTX GPU while Revo Scan says there is no compatible device?** On one Surface Laptop Ultra, the bundled x64 CUDA runtime found the N1X. Revo Scan 6.4.8 then discarded it during device selection. An experimental copy with two local changes selected CUDA device 0 and completed a 151-frame POP 4 scan.

[Download the x64 diagnostic](https://github.com/erenken/revoscan-n1x/raw/main/RevoCudaCheck.exe) · [Download all tools and notes](https://github.com/erenken/revoscan-n1x/archive/refs/heads/main.zip) · [AI prompts](PROMPTS.md) · [Technical findings](FINDINGS.md) · [Forum discussion](https://forum.revopoint3d.com/t/support-for-rtx-spark-n1x-6144-core-blackwell-rtc-gpu/44814)

This is an independent community investigation. **The diagnostic checks CUDA access only.** It leaves Revo Scan unchanged. The experimental DLLs and vendor GPU code are excluded. There is no supported one-click fix here.

## Check your machine

1. Install [Revo Scan from Revopoint](https://www.revopoint3d.com/pages/support-download). Open Options > Performance and record what appears under Compute Acceleration Mode. Close the application.
2. Extract the ZIP and open PowerShell in the folder containing this README. No administrator privileges are needed.
3. Run the commands below. The executable is unsigned. Check its SHA-256 before running it or build it yourself from [source](tools/RevoCudaCheck.cs). Respect any Windows security warning or organizational policy.

~~~powershell
nvidia-smi --query-gpu=name,driver_version,memory.total,compute_cap --format=csv
Get-FileHash .\RevoCudaCheck.exe -Algorithm SHA256
~~~

Expected SHA-256 for the published executable

~~~text
5DB9D2FF2566DA18A0A54FD6504054AD113559336706125B5F7AD35748AC328B
~~~

~~~powershell
.\RevoCudaCheck.exe
.\tools\Read-RevoLog.ps1 | Sort-Object Time | Format-Table -AutoSize
~~~

The x64 diagnostic uses the default installation at `C:\Program Files\Revo Scan 6\cudart64_12.dll`. It lists all CUDA devices and allocates and frees 1 MiB on the default device. If your runtime is elsewhere, review the source and adjust the absolute path before building. To compile locally with the Windows .NET Framework x64 compiler, run `.\tools\Build.ps1` in a fresh extracted folder. This replaces the local EXE. Local build hashes can differ.

## Read the results

| Observation | Meaning and next check |
| --- | --- |
| Runtime 12080, device 0, compute 12.1, integrated = 1 | Matches the test machine. The GPU can be both an RTX device and integrated. |
| Missing DLL, missing entry point or zero devices | Verify the installed version, trusted runtime path and driver before investigating the app filter. |
| FilterRejected after a successful diagnostic | Compare the timestamps with the session where the dropdown was empty. The app may be excluding a CUDA-capable device. |
| CUDADevice 0, FusionRequested 1, BackendReady | The app selected CUDA and initialized its fusion backend. A profiler is needed to establish kernel activity. |
| CompletedFrames | The app counted frames. Inspect the resulting point cloud and export separately. |
| BenchmarkFPS | The built-in test result can differ from capture speed. |
| DepthTimeout | The scanner did not deliver its first depth frame in time. Investigate the connection separately. |

The reader searches the last 30,000 lines per log and returns up to 25 matching events per file. Older sessions may appear. Missing entries are inconclusive. It prints only timestamps, event labels and numbers. Neither tool uploads anything.

**Share a result** through [a compatibility report](https://github.com/erenken/revoscan-n1x/issues/new?template=compatibility.md). Remove timestamps if desired. Keep scanner serial numbers, account details, project names, full logs, DLLs and scans private.

See [PowerShell commands and test plan](TESTING.md) for live monitoring and rollback. Start with a disposable project. The original and experimental apps can share preferences and projects.
