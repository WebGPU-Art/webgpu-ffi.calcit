# webgpu-ffi.calcit

Typed WebGPU external-object FFI definitions, host input unions, compile-time typed descriptors (`to-js-dict` / `JsDictScalar`), typed `JsPromise<T>` async methods, usage/stage bitflags, vertex format helpers, and safe JS array/property interop utilities for [Calcit](https://calcit-lang.org) `0.74.0+`.

## Namespaces

- `webgpu-ffi.types`:
  - Typed WebGPU external-object capabilities (`GpuApi`, `GpuAdapter`, `GpuDevice`, `GpuQueue`, `GpuCanvasContext`, `GpuBuffer`, `GpuTexture`, `GpuTextureView`, `GpuSampler`, `GpuExternalTexture`, `GpuBufferBindingHost`, `GpuBindGroup`, `GpuBindGroupLayout`, `GpuPipelineLayout`, `GpuShaderModule`, `GpuCommandEncoder`, `GpuCommandBuffer`, `GpuRenderPassEncoder`, `GpuComputePassEncoder`, `GpuRenderPipeline`, `GpuComputePipeline`, `GpuCompilationInfo`, `GpuError`, `GpuDeviceLostInfo`) and browser host objects (`NavigatorHost`, `WindowHost`, `DocumentHost`, `CanvasElement`, `CanvasStyle`, `ImageBitmapHost`, `ArrayBufferHost`, `TypedArrayHost`, `Float32ArrayHost`, `Uint32ArrayHost`, `Uint16ArrayHost`, `Uint8ArrayHost`, `DataViewHost`, plus legacy `PromiseHost`).
  - Parameterized `JsPromise<T>` return types on WebGPU async methods (`GpuApi/.request-adapter`, `GpuAdapter/.request-device`, `GpuBuffer/.map-async`, `GpuQueue/.on-submitted-work-done`, `GpuDevice/.pop-error-scope`, `GpuDevice/:lost`, `GpuShaderModule/.get-compilation-info`) for zero-cast `calcit.js/js-await` consumption.
  - Zero-copy `defexternal-union` host input unions: `BufferSource`, `BindingResource`, and `CopyExternalImageSource`.
- `webgpu-ffi.constants`:
  - Nominal `JsDictScalar` bitflags structs (`BufferUsage`, `TextureUsage`, `ShaderStage`) with constructors (`buffer-usage`, `texture-usage`, `shader-stage`) and bitwise-OR combinators (`combine-buffer-usage`, `combine-texture-usage`, `combine-shader-stage`).
  - Backward-compatible numeric WebGPU bitmask constants (`buffer-usage-*`, `texture-usage-*`, `shader-stage-*`), `read-format-size`, and `align-byte-size`.
- `webgpu-ffi.descriptors`:
  - Typed WebGPU wire enums implementing `JsDictScalar` (`TextureDimension`, `TextureFormat`, `LoadOp`, `StoreOp`, `PrimitiveTopology`, `VertexStepMode`, `VertexFormat`, `CullMode`, `FrontFace`, `IndexFormat`, `CanvasAlphaMode`).
  - Closed nominal WebGPU descriptor `defstruct`s (`ColorDict`, `TextureExtent`, `BufferDescriptor`, `TextureDescriptor`, `ShaderModuleDescriptor`, `CanvasConfiguration`, `BufferBinding`, `BindGroupEntry`, `BindGroupDescriptor`, `RenderPassColorAttachment`, `RenderPassDescriptor`, `VertexAttribute`, `VertexBufferLayout`, `VertexState`, `ColorTargetState`, `FragmentState`, `PrimitiveState`, `RenderPipelineDescriptor`).
  - Compile-time `to-js-dict` encoders (`encode-*-descriptor`, `encode-buffer-binding`), typed WebGPU call wrappers (`create-buffer`, `create-texture`, `create-shader-module`, `configure-canvas!`, `create-bind-group`, `begin-render-pass`, `create-render-pipeline`), and async `request-adapter-and-device`.
- `webgpu-ffi.interop`:
  - Safe JS property lookup (`js-prop`) and typed `defexternal` JS array helpers (`JsArrayLikeHost`, `JsArrayHost`, `js-arr-len`, `js-arr-push!`).

## Usage

Add to your `deps.cirru`:

```cirru
{} (:calcit-version |0.74.0)
  :dependencies $ {} (|WebGPU-Art/webgpu-ffi.calcit |0.1.0)
```

Then require in your Calcit namespace:

```cirru
ns my-app.gpu
  :require
    webgpu-ffi.types :as wgpu
    webgpu-ffi.constants :as wconst
    webgpu-ffi.descriptors :as wdesc
    webgpu-ffi.interop :as winterop
```
