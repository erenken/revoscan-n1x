# What changed on the test machine

Surface Laptop Ultra, Windows 11 26H1 ARM64, NVIDIA RTX Spark N1X (6,144 Blackwell GPU cores), driver 621.24, POP 4. The Windows x64 application was Revo Scan 6.4.8, executable file version 6.4.81271. Results apply to this combination only.

## Device selection

The app reported roughly 62 GiB of dedicated GPU memory and recognized the adapter by name. An x64 test using its CUDA 12.8 runtime enumerated one device with compute capability 12.1 and integrated flag 1. The raw algorithm device query returned a record. The application-level query in common.dll returned an empty list, consistent with the log entry at RvGPUUtils.cpp:364.

In a separate copy, the experiment changed the integrated-device exclusion in the CUDA list filter while retaining the NVIDIA name check. Direct testing of the selection function changed from an empty backend and index -1 to cuda and index 0. This was a local experiment, not a general recommendation to accept every integrated GPU.

## GPU code

The prelinked image in RPAGPUAlgorithm.dll 2.2.586.2 included sm_75, sm_86, sm_89 and sm_90. Direct loading returned CUDA_ERROR_NO_BINARY_FOR_GPU. Six other embedded modules contained PTX, an intermediate representation the driver can compile. The driver linked all six using cuLinkAddData_v2 and cuLinkComplete. The resulting 2,148,928-byte image loaded and cuFuncLoad succeeded for 151 functions. The test copy used this linked image. The existing point-cloud fusion module included sm_120 and loaded 180 functions.

Loading a prelinked image directly can skip fallback behavior available through the full runtime. A scan using only the selection change is still needed to determine whether rebuilding the algorithm image was necessary. The number of loaded functions and the number of captured frames happened to match.

## What the session demonstrated

| Stage | Evidence |
| --- | --- |
| Selection | N1X appeared in Options and the app logged CUDA device 0 |
| Fusion | fusion_useGpuTsdf=1, laserGpuMode=1, gpuTsdfBackendOk=1 and successful backend pre-initialization |
| Capture | One project finished with 151 accumulated frames |
| Start Check | A three-second test logged 51.9282 FPS. The UI showed Average and a compatibility warning. The rating criteria remain unknown. |
| Depth stream | Six 20-second first-frame timeouts occurred before the successful experiment, four with acceleration requested and two with it disabled. Causation is unresolved. |

Kernel execution, speedup, accuracy, long scans, meshing and texturing remain unverified. Forcing useGpuAcceleration in the configuration alone did not establish successful selection.

## Original signed files

SHA-256 identifiers for comparison only. A different build needs fresh testing.

~~~text
2B7DDAFBC5AD14E7ACEA1F462F4B4C550362AC444EEB1B173A77B0C95FD211D2  common.dll
B441088E92B32B345D4BC20DFDB1A363B7A8A10E29B12CA88BF90FAD68A6F5B7  RPAGPUAlgorithm.dll
~~~

For Revopoint engineering, the most useful tests would be a build admitting the N1X through device selection alone, followed by a build with explicit Blackwell targets. Compare identical projects and profile the kernels.

[NVIDIA Windows on Arm porting guide](https://docs.nvidia.com/rtx-spark/rtx-spark-porting-guide/latest/index.html) · [Unified memory](https://docs.nvidia.com/rtx-spark/rtx-spark-porting-guide/latest/uma/) · [CUDA on integrated RTX hardware](https://docs.nvidia.com/rtx-spark/rtx-spark-porting-guide/latest/uma/umacuda.html)
