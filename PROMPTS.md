# Prompts for your own AI assistant

Use one block at a time. A chat-only assistant can interpret sanitized output. An assistant with local access can run tests. Review proposed changes and keep scanner data private.

## 1. Diagnose my installation

~~~text
Help me test Revo Scan 6 GPU detection on this Windows computer.
Start read-only.

Read the community findings at
https://github.com/erenken/revoscan-n1x and independently check
my app version, CPU architecture, scanner, NVIDIA driver, GPU
model, original DLL hashes and signatures.

Review the C# diagnostic and PowerShell reader before running
anything. Prefer building the x64 diagnostic from source in a
scratch directory.

Compare the bundled CUDA device count, compute capability and
integrated flag with the app's selection logs for a single
launch. Distinguish device detection, backend initialization,
completed frames and actual GPU execution.

Do not upload files or modify my settings. Summarize the first
failure and the smallest useful next test.
~~~

## 2. Try a reversible selection change

~~~text
I want to reproduce the Revo Scan N1X compatibility experiment on
my own installation. Confirm the exact build and check whether an
official update already fixes selection.

Preserve my original signed files and back up settings with the
app closed. Work only in a separate local test copy. Show me the
proposed change, risks and rollback before applying it.

If device enumeration succeeds but the app excludes the N1X
because it is integrated, target only that eligibility decision
for this device. Preserve vendor and capability checks. Prefer
source or an official test build if available.

Never assume offsets from someone else's build or disable system
security. If the cause cannot be verified, stop and explain what
evidence is missing.

Test selection alone before changing CUDA code. Verify the chosen
backend and device ID, and provide a PowerShell launcher that
starts the test copy from its own directory. Do not distribute
vendor files or change my installed application.
~~~

## 3. Investigate GPU code only if needed

~~~text
With GPU selection verified, compare the original algorithm
library's normal runtime behavior against a direct CUDA module
load. Check for native architecture targets, PTX and runtime
linking. Do not assume a direct load error proves the application
needs a replacement.

If the normal workflow fails with a confirmed kernel
compatibility error, test whether the local driver can link the
available PTX for my GPU in isolation. Report module and function
load results separately from kernel execution.

Propose a second isolated test only if necessary. Keep both the
baseline and the selection-only test intact. Do not copy any
vendor code into a public repository.
~~~

## 4. Turn my test into a useful report

Share your results in [the compatibility thread (issue #1)](https://github.com/erenken/revoscan-n1x/issues/1) so others can compare setups.

~~~text
Draft a short compatibility report for this GitHub issue:
https://github.com/erenken/revoscan-n1x/issues/1

Include my computer, OS, GPU, driver, Revo Scan version,
scanner, firmware, connection and scan mode. Describe which
build or changes I tested and whether CUDA was selected.

Compare CPU and GPU runs if I used the same object and settings.
Separate benchmark FPS from capture speed. Include preview,
frame count, fusion, export, defects, timeouts and recovery.
Mark missing results as unverified.

Remove usernames, paths, timestamps, serial numbers and project
identifiers. Leave out raw logs, images and binaries.

Show me the draft for review. Once I approve it, post it as a
public comment on issue #1 at the URL above. Do not open a new
issue. Return the comment link. If you cannot post, give me
the approved Markdown and the issue link so I can paste it.
~~~

## 5. Reproduce the complete N1X compatibility experiment

~~~text
Reproduce the Revo Scan N1X compatibility experiment on my
Windows computer. Implement and test the necessary changes in
local test copies. Read AGENTS.md, FINDINGS.md and TESTING.md at
https://github.com/erenken/revoscan-n1x before starting.

1. Establish a baseline
Check my OS, GPU, driver, scanner and exact Revo Scan build.
Verify the original DLL signatures and SHA-256 hashes. Compare
them with the reference build. Run the x64 CUDA diagnostic and
compare its results with one launch of the original app.
If the current app already works, skip unnecessary changes.

2. Protect the original
Explain the changes, risks and rollback before editing. Close
Revo Scan, back up shared settings and create a separate local
test copy. Use disposable projects. Keep the signed installation
and system security settings intact. Never reuse another build's
offsets. Keep vendor binaries and extracted GPU code local.

3. Implement and test device selection first
Compare the raw CUDA query with the filtered device list in
common.dll. If the integrated flag excludes my N1X, change only
that eligibility decision for this GPU in the test copy. Keep
the NVIDIA and capability checks. Verify that the app selects
the correct CUDA device ID. Leave RPAGPUAlgorithm.dll unchanged
for this first test. If the cause differs, explain the evidence
before making a different change.

4. Create a PowerShell launcher for each test copy
Check that Revo Scan is closed and the expected files exist.
Start the test EXE with its own folder as the working directory.
Support -WhatIf and show me the exact command to run.

5. Test a short scan
Have me connect the scanner, select GPU acceleration in Options
and scan a small object. Wait for my results if physical input
is needed. Check the same session's logs for CUDA selection,
preview, frame count, fusion and errors. If this works, keep
the selection-only build and skip step 6.

6. Address confirmed CUDA kernel failures
Check the normal runtime path, native targets and PTX fallback.
A direct module load error alone is inconclusive. If the app
has a confirmed architecture mismatch, use the local NVIDIA
driver to link the available PTX for my GPU. Verify the image,
function names and loads before integrating the linked image
into RPAGPUAlgorithm.dll in a second isolated copy. Preserve
the selection-only copy. Repeat the same scan with the second
launcher. If you cannot verify compatibility, stop and explain
what is missing.

7. Compare and report
Compare the original and test builds. Check the fused geometry
and reopen an export if available. Separate benchmark FPS from
capture speed and kernel loading from actual GPU execution.
Report untested steps, failures and how to restore my settings.

Draft a sanitized compatibility report using the repo template.
Show it to me first. Only after I approve, post a comment at
https://github.com/erenken/revoscan-n1x/issues/1
and return the comment link. If posting is unavailable, give
me the approved Markdown and the issue link.
~~~
