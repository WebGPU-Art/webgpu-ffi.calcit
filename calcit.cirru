
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |webgpu-ffi
  :entries $ {} $ :default
    {} (:description |) (:init-fn 'webgpu-ffi.main/main!) (:mode :js) (:reload-fn 'webgpu-ffi.main/reload!) (:target :browser)
      :feature-policy $ {}
      :modules $ [] |js-ffi/calcit.cirru
      :type-slots $ {}
  :files $ {}
    'webgpu-ffi.constants $ %{} 'FileEntry
      :defs $ {}
        'align-byte-size $ %{} 'CodeEntry
          :doc "|Align a byte size upward to a 4-byte WebGPU buffer boundary (minimum 4 bytes)."
          :code $ quote $ defn align-byte-size (raw-bytes)
            let
                rem4 $ - raw-bytes $ *
                  floor $ / raw-bytes 4
                  , 4
                aligned $ if (= rem4 0) raw-bytes $ + raw-bytes (- 4 rem4)
              if (< aligned 4) 4 aligned
          :examples $ []
          :schema $ quote $ Fn Number (-> Number)
          :tests $ [] $ %{} 'TestEntry (:name |align-4-bytes)
            :code $ quote $ do
              assert= (align-byte-size 0) 4
              assert= (align-byte-size 3) 4
              assert= (align-byte-size 4) 4
              assert= (align-byte-size 5) 8
              assert= (align-byte-size 16) 16
        'buffer-usage-copy-dst $ %{} 'CodeEntry (:doc "|GPUBufferUsage.COPY_DST (0x0008)")
          :code $ quote $ def buffer-usage-copy-dst 8
          :examples $ []
          :schema $ quote Number
        'buffer-usage-copy-src $ %{} 'CodeEntry (:doc "|GPUBufferUsage.COPY_SRC (0x0004)")
          :code $ quote $ def buffer-usage-copy-src 4
          :examples $ []
          :schema $ quote Number
        'buffer-usage-index $ %{} 'CodeEntry (:doc "|GPUBufferUsage.INDEX (0x0010)")
          :code $ quote $ def buffer-usage-index 16
          :examples $ []
          :schema $ quote Number
        'buffer-usage-indirect $ %{} 'CodeEntry (:doc "|GPUBufferUsage.INDIRECT (0x0100)")
          :code $ quote $ def buffer-usage-indirect 256
          :examples $ []
          :schema $ quote Number
        'buffer-usage-map-read $ %{} 'CodeEntry (:doc "|GPUBufferUsage.MAP_READ (0x0001)")
          :code $ quote $ def buffer-usage-map-read 1
          :examples $ []
          :schema $ quote Number
        'buffer-usage-map-write $ %{} 'CodeEntry (:doc "|GPUBufferUsage.MAP_WRITE (0x0002)")
          :code $ quote $ def buffer-usage-map-write 2
          :examples $ []
          :schema $ quote Number
        'buffer-usage-query-resolve $ %{} 'CodeEntry (:doc "|GPUBufferUsage.QUERY_RESOLVE (0x0200)")
          :code $ quote $ def buffer-usage-query-resolve 512
          :examples $ []
          :schema $ quote Number
        'buffer-usage-storage $ %{} 'CodeEntry (:doc "|GPUBufferUsage.STORAGE (0x0080)")
          :code $ quote $ def buffer-usage-storage 128
          :examples $ []
          :schema $ quote Number
        'buffer-usage-uniform $ %{} 'CodeEntry (:doc "|GPUBufferUsage.UNIFORM (0x0040)")
          :code $ quote $ def buffer-usage-uniform 64
          :examples $ []
          :schema $ quote Number
        'buffer-usage-vertex $ %{} 'CodeEntry (:doc "|GPUBufferUsage.VERTEX (0x0020)")
          :code $ quote $ def buffer-usage-vertex 32
          :examples $ []
          :schema $ quote Number
        'read-format-size $ %{} 'CodeEntry
          :doc "|Return byte stride for a WebGPU GPUVertexFormat string."
          :code $ quote $ defn read-format-size (fmt)
            cond
                or (= fmt |float32) (= fmt |uint32) (= fmt |sint32)
                , 4
              (or (= fmt |float32x2) (= fmt |uint32x2) (= fmt |sint32x2))
                , 8
              (or (= fmt |float32x3) (= fmt |uint32x3) (= fmt |sint32x3))
                , 12
              (or (= fmt |float32x4) (= fmt |uint32x4) (= fmt |sint32x4))
                , 16
              true 4
          :examples $ []
          :schema $ quote $ Fn String (-> Number)
          :tests $ [] $ %{} 'TestEntry (:name |vertex-format-byte-sizes)
            :code $ quote $ do
              assert= (read-format-size |float32) 4
              assert= (read-format-size |float32x2) 8
              assert= (read-format-size |float32x3) 12
              assert= (read-format-size |float32x4) 16
              assert= (read-format-size |uint32) 4
        'shader-stage-compute $ %{} 'CodeEntry (:doc "|GPUShaderStage.COMPUTE (0x0004)")
          :code $ quote $ def shader-stage-compute 4
          :examples $ []
          :schema $ quote Number
        'shader-stage-fragment $ %{} 'CodeEntry (:doc "|GPUShaderStage.FRAGMENT (0x0002)")
          :code $ quote $ def shader-stage-fragment 2
          :examples $ []
          :schema $ quote Number
        'shader-stage-vertex $ %{} 'CodeEntry (:doc "|GPUShaderStage.VERTEX (0x0001)")
          :code $ quote $ def shader-stage-vertex 1
          :examples $ []
          :schema $ quote Number
        'texture-usage-copy-dst $ %{} 'CodeEntry (:doc "|GPUTextureUsage.COPY_DST (0x0002)")
          :code $ quote $ def texture-usage-copy-dst 2
          :examples $ []
          :schema $ quote Number
        'texture-usage-copy-src $ %{} 'CodeEntry (:doc "|GPUTextureUsage.COPY_SRC (0x0001)")
          :code $ quote $ def texture-usage-copy-src 1
          :examples $ []
          :schema $ quote Number
        'texture-usage-render-attachment $ %{} 'CodeEntry (:doc "|GPUTextureUsage.RENDER_ATTACHMENT (0x0010)")
          :code $ quote $ def texture-usage-render-attachment 16
          :examples $ []
          :schema $ quote Number
        'texture-usage-storage-binding $ %{} 'CodeEntry (:doc "|GPUTextureUsage.STORAGE_BINDING (0x0008)")
          :code $ quote $ def texture-usage-storage-binding 8
          :examples $ []
          :schema $ quote Number
        'texture-usage-texture-binding $ %{} 'CodeEntry (:doc "|GPUTextureUsage.TEXTURE_BINDING (0x0004)")
          :code $ quote $ def texture-usage-texture-binding 4
          :examples $ []
          :schema $ quote Number
      :ns $ %{} 'NsEntry
        :doc "|WebGPU bitmask constants and vertex format helpers."
        :code $ quote $ ns webgpu-ffi.constants
    'webgpu-ffi.interop $ %{} 'FileEntry
      :defs $ {}
        'js-arr-len $ %{} 'CodeEntry
          :doc "|Read the numeric .length property of a JS array without js-cast."
          :code $ quote $ defn js-arr-len (arr)
            contract/expect-number |array.length $ js-prop arr |length
          :examples $ []
          :ffi $ {} (:backend :js) (:target :browser)
          :schema $ quote $ Fn JsValue (-> Number) (:features :js-ffi)
        'js-arr-push! $ %{} 'CodeEntry
          :doc "|Append a value to a JS array by index without js-cast."
          :code $ quote $ defn js-arr-push! (arr val)
            let
                n $ js-arr-len $ js-value:from arr
              calcit.js/aset arr n val
              , &unit
          :examples $ []
          :ffi $ {} (:backend :js) (:target :browser)
          :schema $ quote $ Fn JsObject JsValue (-> Unit) (:features :js-ffi)
        'js-prop $ %{} 'CodeEntry
          :doc "|Safely read an optional JS property by dynamic key string, returning JsValue."
          :code $ quote $ defn js-prop (obj key)
            js-value:from $ calcit.js/js-get obj key
          :examples $ []
          :ffi $ {} (:backend :js) (:target :browser)
          :schema $ quote $ Fn JsValue String (-> JsValue) (:features :js-ffi)
      :ns $ %{} 'NsEntry
        :doc "|Safe JS property and array helpers for WebGPU FFI boundaries."
        :code $ quote $ ns webgpu-ffi.interop
          :require $ js-ffi.contract :as contract
    'webgpu-ffi.main $ %{} 'FileEntry
      :defs $ {}
        'main! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn main! () &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit)
        'reload! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reload! () &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns webgpu-ffi.main
          :require (webgpu-ffi.types :as types) (webgpu-ffi.constants :as constants) (webgpu-ffi.interop :as interop)
    'webgpu-ffi.types $ %{} 'FileEntry
      :defs $ {}
        'CanvasElement $ %{} 'CodeEntry
          :doc "|HTMLCanvasElement external-object capability for WebGPU context acquisition and sizing."
          :code $ quote $ deftrait CanvasElement (:width Number) (:height Number) (:style JsObject)
            .get-context $ Fn CanvasElement String $ -> (JsNullish JsObject)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :writable $ #{} :height :width
          :schema $ quote Trait
        'CanvasStyle $ %{} 'CodeEntry
          :doc "|CSSStyleDeclaration subset for canvas width/height styling."
          :code $ quote $ deftrait CanvasStyle (:width String) (:height String)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :writable $ #{} :height :width
          :schema $ quote Trait
        'DocumentHost $ %{} 'CodeEntry
          :doc "|Document external-object capability for querying canvas elements."
          :code $ quote $ deftrait DocumentHost
            .get-element-by-id $ Fn DocumentHost String $ -> (JsNullish JsObject)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GpuAdapter $ %{} 'CodeEntry (:doc "|WebGPU GPUAdapter capability.")
          :code $ quote $ deftrait GpuAdapter
            .request-device $ Fn GpuAdapter (-> JsObject) (:async)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GpuApi $ %{} 'CodeEntry (:doc "|WebGPU navigator.gpu entry capability.")
          :code $ quote $ deftrait GpuApi
            .request-adapter $ Fn GpuApi
              -> $ JsNullish JsObject
              :async
            .get-preferred-canvas-format $ Fn GpuApi $ -> String
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GpuBuffer $ %{} 'CodeEntry (:doc "|WebGPU GPUBuffer capability.")
          :code $ quote $ deftrait GpuBuffer
            .get-mapped-range $ Fn GpuBuffer $ -> JsObject
            .unmap $ Fn GpuBuffer $ -> Unit
            .destroy $ Fn GpuBuffer $ -> Unit
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GpuCanvasContext $ %{} 'CodeEntry (:doc "|WebGPU GPUCanvasContext capability.")
          :code $ quote $ deftrait GpuCanvasContext
            .configure $ Fn GpuCanvasContext JsObject $ -> Unit
            .get-current-texture $ Fn GpuCanvasContext $ -> JsObject
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GpuCommandEncoder $ %{} 'CodeEntry (:doc "|WebGPU GPUCommandEncoder capability.")
          :code $ quote $ deftrait GpuCommandEncoder
            .begin-render-pass $ Fn GpuCommandEncoder JsObject $ -> JsObject
            .begin-compute-pass $ Fn GpuCommandEncoder $ -> JsObject
            .finish $ Fn GpuCommandEncoder $ -> JsObject
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GpuComputePassEncoder $ %{} 'CodeEntry (:doc "|WebGPU GPUComputePassEncoder capability.")
          :code $ quote $ deftrait GpuComputePassEncoder
            .set-pipeline $ Fn GpuComputePassEncoder JsObject $ -> Unit
            .set-bind-group $ Fn GpuComputePassEncoder Number JsObject $ -> Unit
            .dispatch-workgroups $ Fn GpuComputePassEncoder Number $ -> Unit
            .end $ Fn GpuComputePassEncoder $ -> Unit
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GpuDevice $ %{} 'CodeEntry (:doc "|WebGPU GPUDevice capability.")
          :code $ quote $ deftrait GpuDevice (:queue JsObject) (:lost JsObject)
            .create-buffer $ Fn GpuDevice JsObject $ -> JsObject
            .create-texture $ Fn GpuDevice JsObject $ -> JsObject
            .create-shader-module $ Fn GpuDevice JsObject $ -> JsObject
            .create-bind-group-layout $ Fn GpuDevice JsObject $ -> JsObject
            .create-pipeline-layout $ Fn GpuDevice JsObject $ -> JsObject
            .create-render-pipeline $ Fn GpuDevice JsObject $ -> JsObject
            .create-compute-pipeline $ Fn GpuDevice JsObject $ -> JsObject
            .create-bind-group $ Fn GpuDevice JsObject $ -> JsObject
            .create-sampler $ Fn GpuDevice JsObject $ -> JsObject
            .create-command-encoder $ Fn GpuDevice JsObject $ -> JsObject
            .destroy $ Fn GpuDevice $ -> Unit
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GpuQueue $ %{} 'CodeEntry (:doc "|WebGPU GPUQueue capability.")
          :code $ quote $ deftrait GpuQueue
            .submit $ Fn GpuQueue JsObject $ -> Unit
            .write-buffer $ Fn GpuQueue JsObject Number JsObject $ -> Unit
            .copy-external-image-to-texture $ Fn GpuQueue JsObject JsObject JsObject $ -> Unit
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GpuRenderPassEncoder $ %{} 'CodeEntry (:doc "|WebGPU GPURenderPassEncoder capability.")
          :code $ quote $ deftrait GpuRenderPassEncoder
            .set-pipeline $ Fn GpuRenderPassEncoder JsObject $ -> Unit
            .set-bind-group $ Fn GpuRenderPassEncoder Number JsObject $ -> Unit
            .set-vertex-buffer $ Fn GpuRenderPassEncoder Number JsObject $ -> Unit
            .set-index-buffer $ Fn GpuRenderPassEncoder JsObject String $ -> Unit
            .draw $ Fn GpuRenderPassEncoder Number $ -> Unit
            .draw-indexed $ Fn GpuRenderPassEncoder Number $ -> Unit
            .end $ Fn GpuRenderPassEncoder $ -> Unit
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GpuShaderModule $ %{} 'CodeEntry (:doc "|WebGPU GPUShaderModule capability.")
          :code $ quote $ deftrait GpuShaderModule
            .get-compilation-info $ Fn GpuShaderModule $ -> JsObject
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GpuTexture $ %{} 'CodeEntry (:doc "|WebGPU GPUTexture capability.")
          :code $ quote $ deftrait GpuTexture
            .create-view $ Fn GpuTexture $ -> JsObject
            .destroy $ Fn GpuTexture $ -> Unit
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'NavigatorHost $ %{} 'CodeEntry
          :doc "|Navigator external-object capability exposing navigator.gpu."
          :code $ quote $ deftrait NavigatorHost
            :gpu $ JsNullish JsObject
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'PromiseHost $ %{} 'CodeEntry (:doc "|JS Promise external-object capability.")
          :code $ quote $ deftrait PromiseHost
            .then $ Fn PromiseHost
              Fn JsValue (-> Unit) (:features :js-ffi)
              -> JsObject
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'TypedArrayHost $ %{} 'CodeEntry
          :doc "|TypedArray (Float32Array / Uint32Array) external-object capability."
          :code $ quote $ deftrait TypedArrayHost (:length Number) (:byte-length Number)
            .set $ Fn TypedArrayHost JsObject $ -> Unit
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'WindowHost $ %{} 'CodeEntry
          :doc "|Window viewport dimensions and devicePixelRatio capability."
          :code $ quote $ deftrait WindowHost (:inner-width Number) (:inner-height Number)
            :device-pixel-ratio $ JsNullish Number
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
      :ns $ %{} 'NsEntry
        :doc "|WebGPU and browser GPU host external-object type definitions."
        :code $ quote $ ns webgpu-ffi.types
