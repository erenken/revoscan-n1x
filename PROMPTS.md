# Prompts for your own AI assistant

Use one block at a time. A chat-only assistant can interpret sanitized output. An assistant with local access can run tests. Review proposed changes and keep scanner data private.

## 1. Diagnose my installation

> Help me test Revo Scan 6 GPU detection on this Windows computer. Start read-only.
>
> Read the community findings at https://github.com/erenken/revoscan-n1x and independently check my app version, CPU architecture, scanner, NVIDIA driver, GPU model, original DLL hashes and signatures.
>
> Review the C# diagnostic and PowerShell reader before running anything. Prefer building the x64 diagnostic from source in a scratch directory.
>
> Compare the bundled CUDA device count, compute capability and integrated flag with the app's selection logs for a single launch. Distinguish device detection, backend initialization, completed frames and actual GPU execution.
>
> Do not upload files or modify my settings. Summarize the first failure and the smallest useful next test.

<details>
<summary>Copy this prompt</summary>

~~~text
Help me test Revo Scan 6 GPU detection on this Windows computer.
Start read-only.

Read the community findings at
https://github.com/erenken/revoscan-n1x and independently check my
app version, CPU architecture, scanner, NVIDIA driver, GPU model,
original DLL hashes and signatures.

Review the C# diagnostic and PowerShell reader before running
anything. Prefer building the x64 diagnostic from source in a scratch
directory.

Compare the bundled CUDA device count, compute capability and
integrated flag with the app's selection logs for a single launch.
Distinguish device detection, backend initialization, completed
frames and actual GPU execution.

Do not upload files or modify my settings. Summarize the first
failure and the smallest useful next test.
~~~

</details>

## 2. Try a reversible selection change

> I want to reproduce the Revo Scan N1X compatibility experiment on my own installation. Confirm the exact build and check whether an official update already fixes selection.
>
> Preserve my original signed files and back up settings with the app closed. Work only in a separate local test copy. Show me the proposed change, risks and rollback before applying it.
>
> If device enumeration succeeds but the app excludes the N1X because it is integrated, target only that eligibility decision for this device. Preserve vendor and capability checks. Prefer source or an official test build if available.
>
> Never assume offsets from someone else's build or disable system security. If the cause cannot be verified, stop and explain what evidence is missing.
>
> Test selection alone before changing CUDA code. Verify the chosen backend and device ID, and provide a PowerShell launcher that starts the test copy from its own directory. Do not distribute vendor files or change my installed application.

<details>
<summary>Copy this prompt</summary>

~~~text
I want to reproduce the Revo Scan N1X compatibility experiment on my
own installation. Confirm the exact build and check whether an
official update already fixes selection.

Preserve my original signed files and back up settings with the app
closed. Work only in a separate local test copy. Show me the proposed
change, risks and rollback before applying it.

If device enumeration succeeds but the app excludes the N1X because
it is integrated, target only that eligibility decision for this
device. Preserve vendor and capability checks. Prefer source or an
official test build if available.

Never assume offsets from someone else's build or disable system
security. If the cause cannot be verified, stop and explain what
evidence is missing.

Test selection alone before changing CUDA code. Verify the chosen
backend and device ID, and provide a PowerShell launcher that starts
the test copy from its own directory. Do not distribute vendor files
or change my installed application.
~~~

</details>

## 3. Investigate GPU code only if needed

> With GPU selection verified, compare the original algorithm library's normal runtime behavior against a direct CUDA module load. Check for native architecture targets, PTX and runtime linking. Do not assume a direct load error proves the application needs a replacement.
>
> If the normal workflow fails with a confirmed kernel compatibility error, test whether the local driver can link the available PTX for my GPU in isolation. Report module and function load results separately from kernel execution.
>
> Propose a second isolated test only if necessary. Keep both the baseline and the selection-only test intact. Do not copy any vendor code into a public repository.

<details>
<summary>Copy this prompt</summary>

~~~text
With GPU selection verified, compare the original algorithm library's
normal runtime behavior against a direct CUDA module load. Check for
native architecture targets, PTX and runtime linking. Do not assume a
direct load error proves the application needs a replacement.

If the normal workflow fails with a confirmed kernel compatibility
error, test whether the local driver can link the available PTX for
my GPU in isolation. Report module and function load results
separately from kernel execution.

Propose a second isolated test only if necessary. Keep both the
baseline and the selection-only test intact. Do not copy any vendor
code into a public repository.
~~~

</details>

## 4. Turn my test into a useful report

> Compare my CPU and GPU runs using the same object and settings. Separate benchmark FPS from capture speed. Note missing evidence, visual defects and depth timeouts in either mode.
>
> Draft a short compatibility report with my software versions, which change was tested, and numeric results. Strip usernames, paths, timestamps, device serials, project identifiers and images. Show me the draft without posting it.

<details>
<summary>Copy this prompt</summary>

~~~text
Compare my CPU and GPU runs using the same object and settings.
Separate benchmark FPS from capture speed. Note missing evidence,
visual defects and depth timeouts in either mode.

Draft a short compatibility report with my software versions, which
change was tested, and numeric results. Strip usernames, paths,
timestamps, device serials, project identifiers and images. Show me
the draft without posting it.
~~~

</details>
