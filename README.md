# webgpu-ffi.calcit

Typed WebGPU external-object FFI definitions, usage/stage bitmask constants, vertex format helpers, and safe JS array/property interop utilities for [Calcit](https://calcit-lang.org).

## Namespaces

- `webgpu-ffi.types`: External-object traits (`defexternal` / `:kind :external-object`) for WebGPU (`GpuApi`, `GpuAdapter`, `GpuDevice`, `GpuQueue`, `GpuCanvasContext`, `GpuBuffer`, `GpuTexture`, `GpuShaderModule`, `GpuCommandEncoder`, `GpuRenderPassEncoder`, `GpuComputePassEncoder`) and browser GPU host objects (`NavigatorHost`, `WindowHost`, `DocumentHost`, `CanvasElement`, `CanvasStyle`, `PromiseHost`, `TypedArrayHost`).
- `webgpu-ffi.constants`: Pure Calcit WebGPU bitmask constants (`buffer-usage-*`, `texture-usage-*`, `shader-stage-*`), `read-format-size`, and `align-byte-size`.
- `webgpu-ffi.interop`: Safe JS property lookup (`js-prop`) and JS array helpers (`js-arr-len`, `js-arr-push!`) that work cleanly with Calcit's strict `js-cast` contract.

## Usage

Add to your `deps.cirru`:

```cirru
{} (:calcit-version |0.72.0)
  :dependencies $ {} (|WebGPU-Art/webgpu-ffi.calcit |0.1.0)
```

Then require in your Calcit namespace:

```cirru
ns my-app.gpu
  :require
    webgpu-ffi.types :as wgpu
    webgpu-ffi.constants :as wconst
    webgpu-ffi.interop :as winterop
```
