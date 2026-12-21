# webgpu-ffi.calcit

Typed WebGPU external-object FFI definitions, host input unions, compile-time typed descriptors (`to-js-dict` / `JsDictScalar`), typed `JsPromise<T>` async methods, usage/stage bitflags, vertex format helpers, and safe JS array/property interop utilities for [Calcit](https://calcit-lang.org) `0.74.3+`.

## Namespaces

- `webgpu-ffi.types`:
  - Typed WebGPU external-object capabilities (`GpuApi`, `GpuAdapter`, `GpuDevice`, `GpuQueue`, `GpuCanvasContext`, `GpuBuffer`, `GpuTexture`, `GpuTextureView`, `GpuSampler`, `GpuExternalTexture`, `GpuBufferBindingHost`, `GpuBindGroup`, `GpuBindGroupLayout`, `GpuPipelineLayout`, `GpuShaderModule`, `GpuCommandEncoder`, `GpuCommandBuffer`, `GpuRenderPassEncoder`, `GpuComputePassEncoder`, `GpuRenderPipeline`, `GpuComputePipeline`, `GpuCompilationInfo`, `GpuError`, `GpuDeviceLostInfo`) and browser host objects (`NavigatorHost`, `WindowHost`, `DocumentHost`, `CanvasElement`, `CanvasStyle`, `ImageBitmapHost`, plus legacy `PromiseHost`).
  - Unified zero-copy `TypedArray` / `BufferSource` interop with `calcit-lang/js-ffi` `0.2.55+` (`js-ffi.typed-arrays`): `GpuBuffer/.get-mapped-range` returns canonical `js-ffi.typed-arrays/ArrayBufferHost`; `GpuQueue/.write-buffer` and `GpuQueue/.write-texture` accept `BufferSource` covering `js-ffi.typed-arrays` host handles directly with zero `js-cast`; `TypedArrayHost` is an external-union over `Float32ArrayHost` / `Uint8ArrayHost` / `Uint16ArrayHost` / `Uint32ArrayHost` / `Int32ArrayHost`; and `ArrayBufferHost`, `DataViewHost`, `Float32ArrayHost`, `Uint8ArrayHost`, `Uint16ArrayHost`, `Uint32ArrayHost`, and `Int32ArrayHost` are re-exported as `deftype` aliases to `js-ffi.typed-arrays`.
  - Parameterized `JsPromise<T>` return types on WebGPU async methods (`GpuApi/.request-adapter`, `GpuAdapter/.request-device`, `GpuBuffer/.map-async`, `GpuQueue/.on-submitted-work-done`, `GpuDevice/.pop-error-scope`, `GpuDevice/:lost`, `GpuShaderModule/.get-compilation-info`) for zero-cast `calcit.js/js-await` consumption.
  - Zero-copy `defexternal-union` host input unions: `BufferSource`, `TypedArrayHost`, `BindingResource`, and `CopyExternalImageSource`.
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

Add to your `deps.cirru` (pulls `calcit-lang/js-ffi` `0.2.55+` with unified `js-ffi.typed-arrays`):

```cirru
{} (:calcit-version |0.74.3)
  :dependencies $ {}
    |WebGPU-Art/webgpu-ffi.calcit |0.3.0
    |calcit-lang/js-ffi |0.2.55
```

Then require in your Calcit namespace — buffers allocated via `js-ffi.typed-arrays` pass directly to `GpuQueue/.write-buffer` and `GpuQueue/.write-texture`, and `GpuBuffer/.get-mapped-range` views directly via `js-ffi.typed-arrays/*-view` with zero `js-cast`:

```cirru
ns my-app.gpu
  :require
    js-ffi.typed-arrays :refer $ alloc-float32 float32-array-set-at! float32-view
    webgpu-ffi.types :as wgpu
    webgpu-ffi.constants :as wconst
    webgpu-ffi.descriptors :as wdesc
    webgpu-ffi.interop :as winterop

defn upload-vertices! (queue buf)
  fn-type $ Fn wgpu/GpuQueue wgpu/GpuBuffer (-> Unit) (:features :js-ffi)
  let
      verts $ alloc-float32 6
    float32-array-set-at! verts 0 0.0
    float32-array-set-at! verts 1 0.5
    .write-buffer queue buf 0 verts
```
