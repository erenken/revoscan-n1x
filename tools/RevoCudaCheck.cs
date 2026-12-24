using System;
using System.Runtime.InteropServices;

class RevoCudaCheck {
    const string Lib = @"C:\Program Files\Revo Scan 6\cudart64_12.dll";
    [DllImport(Lib)] static extern int cudaGetDeviceCount(out int n);
    [DllImport(Lib)] static extern int cudaRuntimeGetVersion(out int n);
    [DllImport(Lib)] static extern int cudaDeviceGetAttribute(out int n,int attr,int gpu);
    [DllImport(Lib)] static extern IntPtr cudaGetErrorString(int e);
    [DllImport(Lib)] static extern int cudaMalloc(out IntPtr ptr,UIntPtr size);
    [DllImport(Lib)] static extern int cudaFree(IntPtr ptr);

    static void Check(int e) {
        if(e!=0) throw new Exception("CUDA "+e+" "+Marshal.PtrToStringAnsi(cudaGetErrorString(e)));
    }
    static int Attribute(int id, int gpu) {
        int value;
        Check(cudaDeviceGetAttribute(out value,id,gpu));
        return value;
    }
    static int Main() {
        try {
            int n;
            Check(cudaRuntimeGetVersion(out n));
            Console.WriteLine("CUDA runtime version code = "+n);
            Check(cudaGetDeviceCount(out n));
            Console.WriteLine("CUDA devices = "+n);
            if(n<1) return 1;
            for(int i=0;i<n;i++)
                Console.WriteLine("Device {0} / compute {1}.{2} / integrated = {3}",
                    i,Attribute(75,i),Attribute(76,i),Attribute(18,i));
            IntPtr p;
            Check(cudaMalloc(out p,new UIntPtr(1048576u)));
            Check(cudaFree(p));
            Console.WriteLine("Default device allocated and freed 1 MiB. No scanning kernels tested.");
            return 0;
        } catch(Exception e) {
            Console.Error.WriteLine(e.Message);
            return 1;
        }
    }
}
