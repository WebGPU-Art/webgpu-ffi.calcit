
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
        'BufferUsage $ %{} 'CodeEntry
          :doc "|Typed GPUBufferUsage bitflags wrapper implementing JsDictScalar."
          :code $ quote $ defstruct BufferUsage (:bits Number) (:impls JsDictScalar)
          :examples $ []
          :schema $ quote StructDef
        'BufferUsageScalar $ %{} 'CodeEntry
          :doc "|JsDictScalar implementation encoding BufferUsage to its numeric bitmask."
          :code $ quote $ defimpl BufferUsage JsDictScalar
            .to-js-scalar $ fn (self)
              fn-type $ Fn BufferUsage $ -> Number
              :bits self
          :examples $ []
          :schema $ quote Impl
        'ShaderStage $ %{} 'CodeEntry
          :doc "|Typed GPUShaderStage bitflags wrapper implementing JsDictScalar."
          :code $ quote $ defstruct ShaderStage (:bits Number) (:impls JsDictScalar)
          :examples $ []
          :schema $ quote StructDef
        'ShaderStageScalar $ %{} 'CodeEntry
          :doc "|JsDictScalar implementation encoding ShaderStage to its numeric bitmask."
          :code $ quote $ defimpl ShaderStage JsDictScalar
            .to-js-scalar $ fn (self)
              fn-type $ Fn ShaderStage $ -> Number
              :bits self
          :examples $ []
          :schema $ quote Impl
        'TextureUsage $ %{} 'CodeEntry
          :doc "|Typed GPUTextureUsage bitflags wrapper implementing JsDictScalar."
          :code $ quote $ defstruct TextureUsage (:bits Number) (:impls JsDictScalar)
          :examples $ []
          :schema $ quote StructDef
        'TextureUsageScalar $ %{} 'CodeEntry
          :doc "|JsDictScalar implementation encoding TextureUsage to its numeric bitmask."
          :code $ quote $ defimpl TextureUsage JsDictScalar
            .to-js-scalar $ fn (self)
              fn-type $ Fn TextureUsage $ -> Number
              :bits self
          :examples $ []
          :schema $ quote Impl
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
        'buffer-usage $ %{} 'CodeEntry
          :doc "|Construct a typed BufferUsage bitflags value from a numeric GPUBufferUsage mask."
          :code $ quote $ defn buffer-usage (bits) (BufferUsage :bits bits)
          :examples $ []
          :schema $ quote $ Fn Number (-> BufferUsage)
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
        'combine-buffer-usage $ %{} 'CodeEntry
          :doc "|Combine two typed BufferUsage bitflags values with bitwise OR."
          :code $ quote $ defn combine-buffer-usage (a b)
            BufferUsage :bits $ bit-or (:bits a) (:bits b)
          :examples $ []
          :schema $ quote $ Fn BufferUsage BufferUsage (-> BufferUsage)
          :tests $ [] $ %{} 'TestEntry (:name |bitflags-combine-and-scalar)
            :code $ quote $ do
              let
                  usage $ combine-buffer-usage (buffer-usage buffer-usage-vertex) (buffer-usage buffer-usage-copy-dst)
                assert= (:bits usage) 40
                assert= (.to-js-scalar usage) 40
              let
                  tex-usage $ combine-texture-usage (texture-usage texture-usage-texture-binding) (texture-usage texture-usage-render-attachment)
                assert= (:bits tex-usage) 20
                assert= (.to-js-scalar tex-usage) 20
              let
                  stages $ combine-shader-stage (shader-stage shader-stage-vertex) (shader-stage shader-stage-fragment)
                assert= (:bits stages) 3
                assert= (.to-js-scalar stages) 3
        'combine-shader-stage $ %{} 'CodeEntry
          :doc "|Combine two typed ShaderStage bitflags values with bitwise OR."
          :code $ quote $ defn combine-shader-stage (a b)
            ShaderStage :bits $ bit-or (:bits a) (:bits b)
          :examples $ []
          :schema $ quote $ Fn ShaderStage ShaderStage (-> ShaderStage)
        'combine-texture-usage $ %{} 'CodeEntry
          :doc "|Combine two typed TextureUsage bitflags values with bitwise OR."
          :code $ quote $ defn combine-texture-usage (a b)
            TextureUsage :bits $ bit-or (:bits a) (:bits b)
          :examples $ []
          :schema $ quote $ Fn TextureUsage TextureUsage (-> TextureUsage)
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
        'shader-stage $ %{} 'CodeEntry
          :doc "|Construct a typed ShaderStage bitflags value from a numeric GPUShaderStage mask."
          :code $ quote $ defn shader-stage (bits) (ShaderStage :bits bits)
          :examples $ []
          :schema $ quote $ Fn Number (-> ShaderStage)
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
        'texture-usage $ %{} 'CodeEntry
          :doc "|Construct a typed TextureUsage bitflags value from a numeric GPUTextureUsage mask."
          :code $ quote $ defn texture-usage (bits) (TextureUsage :bits bits)
          :examples $ []
          :schema $ quote $ Fn Number (-> TextureUsage)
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
    'webgpu-ffi.descriptors $ %{} 'FileEntry
      :defs $ {}
        'BindGroupDescriptor $ %{} 'CodeEntry
          :doc "|Typed WebGPU GPUBindGroupDescriptor for device.createBindGroup."
          :code $ quote $ defstruct BindGroupDescriptor
            :label $ Option String
            :layout webgpu-ffi.types/GpuBindGroupLayout
            :entries $ List BindGroupEntry
          :examples $ []
          :schema $ quote StructDef
        'BindGroupEntry $ %{} 'CodeEntry
          :doc "|Typed WebGPU GPUBindGroupEntry carrying a BindingResource host input union."
          :code $ quote $ defstruct BindGroupEntry (:binding Number) (:resource webgpu-ffi.types/BindingResource)
          :examples $ []
          :schema $ quote StructDef
        'BufferBinding $ %{} 'CodeEntry (:doc "|Typed WebGPU GPUBufferBinding dictionary.")
          :code $ quote $ defstruct BufferBinding (:buffer webgpu-ffi.types/GpuBuffer)
            :offset $ Option Number
            :size $ Option Number
          :examples $ []
          :schema $ quote StructDef
        'BufferDescriptor $ %{} 'CodeEntry
          :doc "|Typed WebGPU GPUBufferDescriptor for device.createBuffer."
          :code $ quote $ defstruct BufferDescriptor
            :label $ Option String
            :size Number
            :usage webgpu-ffi.constants/BufferUsage
            :mapped-at-creation $ Option Bool
          :examples $ []
          :schema $ quote StructDef
          :tests $ [] $ %{} 'TestEntry (:name |descriptor-struct-construction)
            :code $ quote $ do
              let
                  buf-desc $ BufferDescriptor :label (Some |vertices) :size 256 :usage (BufferUsage :bits 40) :mapped-at-creation None
                  tex-desc $ TextureDescriptor :label None :size
                    TextureExtent :width 512 :height 512 :depth-or-array-layers $ Some 1
                    , :mip-level-count (Some 1) :sample-count None :dimension
                      Some $ TextureDimension :d2
                      , :format (TextureFormat :rgba8unorm) :usage (TextureUsage :bits 20) :view-formats None
                  shader-desc $ ShaderModuleDescriptor :label (Some |basic-wgsl) :code "|@vertex fn main() -> @builtin(position) vec4<f32> { return vec4<f32>(0.0); }"
                  color $ ColorDict :r 0.1 :g 0.2 :b 0.3 :a 1.0
                assert= (:size buf-desc) 256
                assert=
                  :bits $ :usage buf-desc
                  , 40
                assert=
                  :width $ :size tex-desc
                  , 512
                assert= (:code shader-desc) "|@vertex fn main() -> @builtin(position) vec4<f32> { return vec4<f32>(0.0); }"
                assert= (:a color) 1.0
        'CanvasAlphaMode $ %{} 'CodeEntry
          :doc "|Typed WebGPU GPUCanvasAlphaMode wire enum implementing JsDictScalar."
          :code $ quote $ defenum CanvasAlphaMode (:opaque) (:premultiplied) (:impls JsDictScalar)
          :examples $ []
          :schema $ quote EnumDef
        'CanvasAlphaModeScalar $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defimpl CanvasAlphaMode JsDictScalar
            .to-js-scalar $ fn (self)
              fn-type $ Fn CanvasAlphaMode $ -> String
              match self
                (:opaque) |opaque
                (:premultiplied) |premultiplied
          :examples $ []
          :schema $ quote Impl
        'CanvasConfiguration $ %{} 'CodeEntry
          :doc "|Typed WebGPU GPUCanvasConfiguration for context.configure."
          :code $ quote $ defstruct CanvasConfiguration (:device webgpu-ffi.types/GpuDevice) (:format TextureFormat)
            :usage $ Option webgpu-ffi.constants/TextureUsage
            :alpha-mode $ Option CanvasAlphaMode
          :examples $ []
          :schema $ quote StructDef
        'ColorDict $ %{} 'CodeEntry (:doc "|WebGPU GPUColorDict RGBA clear value.")
          :code $ quote $ defstruct ColorDict (:r Number) (:g Number) (:b Number) (:a Number)
          :examples $ []
          :schema $ quote StructDef
        'ColorTargetState $ %{} 'CodeEntry (:doc "|Typed WebGPU GPUColorTargetState.")
          :code $ quote $ defstruct ColorTargetState (:format TextureFormat)
          :examples $ []
          :schema $ quote StructDef
        'CullMode $ %{} 'CodeEntry
          :doc "|Typed WebGPU GPUCullMode wire enum implementing JsDictScalar."
          :code $ quote $ defenum CullMode (:none) (:front) (:back) (:impls JsDictScalar)
          :examples $ []
          :schema $ quote EnumDef
        'CullModeScalar $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defimpl CullMode JsDictScalar
            .to-js-scalar $ fn (self)
              fn-type $ Fn CullMode $ -> String
              match self
                (:none) |none
                (:front) |front
                (:back) |back
          :examples $ []
          :schema $ quote Impl
        'FragmentState $ %{} 'CodeEntry (:doc "|Typed WebGPU GPUFragmentState.")
          :code $ quote $ defstruct FragmentState (:module webgpu-ffi.types/GpuShaderModule)
            :entry-point $ Option String
            :targets $ List ColorTargetState
          :examples $ []
          :schema $ quote StructDef
        'FrontFace $ %{} 'CodeEntry
          :doc "|Typed WebGPU GPUFrontFace wire enum implementing JsDictScalar."
          :code $ quote $ defenum FrontFace (:ccw) (:cw) (:impls JsDictScalar)
          :examples $ []
          :schema $ quote EnumDef
        'FrontFaceScalar $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defimpl FrontFace JsDictScalar
            .to-js-scalar $ fn (self)
              fn-type $ Fn FrontFace $ -> String
              match self
                (:ccw) |ccw
                (:cw) |cw
          :examples $ []
          :schema $ quote Impl
        'IndexFormat $ %{} 'CodeEntry
          :doc "|Typed WebGPU GPUIndexFormat wire enum implementing JsDictScalar."
          :code $ quote $ defenum IndexFormat (:uint16) (:uint32) (:impls JsDictScalar)
          :examples $ []
          :schema $ quote EnumDef
        'IndexFormatScalar $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defimpl IndexFormat JsDictScalar
            .to-js-scalar $ fn (self)
              fn-type $ Fn IndexFormat $ -> String
              match self
                (:uint16) |uint16
                (:uint32) |uint32
          :examples $ []
          :schema $ quote Impl
        'LoadOp $ %{} 'CodeEntry
          :doc "|Typed WebGPU GPULoadOp wire enum implementing JsDictScalar."
          :code $ quote $ defenum LoadOp (:load) (:clear) (:impls JsDictScalar)
          :examples $ []
          :schema $ quote EnumDef
        'LoadOpScalar $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defimpl LoadOp JsDictScalar
            .to-js-scalar $ fn (self)
              fn-type $ Fn LoadOp $ -> String
              match self
                (:load) |load
                (:clear) |clear
          :examples $ []
          :schema $ quote Impl
        'PrimitiveState $ %{} 'CodeEntry (:doc "|Typed WebGPU GPUPrimitiveState.")
          :code $ quote $ defstruct PrimitiveState
            :topology $ Option PrimitiveTopology
            :strip-index-format $ Option IndexFormat
            :front-face $ Option FrontFace
            :cull-mode $ Option CullMode
          :examples $ []
          :schema $ quote StructDef
        'PrimitiveTopology $ %{} 'CodeEntry
          :doc "|Typed WebGPU GPUPrimitiveTopology wire enum implementing JsDictScalar."
          :code $ quote $ defenum PrimitiveTopology (:point-list) (:line-list) (:line-strip) (:triangle-list) (:triangle-strip) (:impls JsDictScalar)
          :examples $ []
          :schema $ quote EnumDef
        'PrimitiveTopologyScalar $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defimpl PrimitiveTopology JsDictScalar
            .to-js-scalar $ fn (self)
              fn-type $ Fn PrimitiveTopology $ -> String
              match self
                (:point-list) |point-list
                (:line-list) |line-list
                (:line-strip) |line-strip
                (:triangle-list) |triangle-list
                (:triangle-strip) |triangle-strip
          :examples $ []
          :schema $ quote Impl
        'RenderPassColorAttachment $ %{} 'CodeEntry (:doc "|Typed WebGPU GPURenderPassColorAttachment.")
          :code $ quote $ defstruct RenderPassColorAttachment (:view webgpu-ffi.types/GpuTextureView)
            :resolve-target $ Option webgpu-ffi.types/GpuTextureView
            :clear-value $ Option ColorDict
            :load-op LoadOp
            :store-op StoreOp
          :examples $ []
          :schema $ quote StructDef
        'RenderPassDescriptor $ %{} 'CodeEntry
          :doc "|Typed WebGPU GPURenderPassDescriptor for encoder.beginRenderPass."
          :code $ quote $ defstruct RenderPassDescriptor
            :label $ Option String
            :color-attachments $ List RenderPassColorAttachment
          :examples $ []
          :schema $ quote StructDef
        'RenderPipelineDescriptor $ %{} 'CodeEntry
          :doc "|Typed WebGPU GPURenderPipelineDescriptor for device.createRenderPipeline."
          :code $ quote $ defstruct RenderPipelineDescriptor
            :label $ Option String
            :layout $ Option webgpu-ffi.types/GpuPipelineLayout
            :vertex VertexState
            :primitive $ Option PrimitiveState
            :fragment $ Option FragmentState
          :examples $ []
          :schema $ quote StructDef
        'ShaderModuleDescriptor $ %{} 'CodeEntry
          :doc "|Typed WebGPU GPUShaderModuleDescriptor for device.createShaderModule."
          :code $ quote $ defstruct ShaderModuleDescriptor
            :label $ Option String
            :code String
          :examples $ []
          :schema $ quote StructDef
        'StoreOp $ %{} 'CodeEntry
          :doc "|Typed WebGPU GPUStoreOp wire enum implementing JsDictScalar."
          :code $ quote $ defenum StoreOp (:store) (:discard) (:impls JsDictScalar)
          :examples $ []
          :schema $ quote EnumDef
        'StoreOpScalar $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defimpl StoreOp JsDictScalar
            .to-js-scalar $ fn (self)
              fn-type $ Fn StoreOp $ -> String
              match self
                (:store) |store
                (:discard) |discard
          :examples $ []
          :schema $ quote Impl
        'TextureDescriptor $ %{} 'CodeEntry
          :doc "|Typed WebGPU GPUTextureDescriptor for device.createTexture."
          :code $ quote $ defstruct TextureDescriptor
            :label $ Option String
            :size TextureExtent
            :mip-level-count $ Option Number
            :sample-count $ Option Number
            :dimension $ Option TextureDimension
            :format TextureFormat
            :usage webgpu-ffi.constants/TextureUsage
            :view-formats $ Option $ List TextureFormat
          :examples $ []
          :schema $ quote StructDef
        'TextureDimension $ %{} 'CodeEntry
          :doc "|Typed WebGPU GPUTextureDimension wire enum implementing JsDictScalar."
          :code $ quote $ defenum TextureDimension (:d1) (:d2) (:d3) (:impls JsDictScalar)
          :examples $ []
          :schema $ quote EnumDef
          :tests $ [] $ %{} 'TestEntry (:name |wire-enum-js-dict-scalars)
            :code $ quote $ do
              assert=
                .to-js-scalar $ TextureDimension :d1
                , |1d
              assert=
                .to-js-scalar $ TextureDimension :d2
                , |2d
              assert=
                .to-js-scalar $ TextureDimension :d3
                , |3d
              assert=
                .to-js-scalar $ TextureFormat :rgba8unorm
                , |rgba8unorm
              assert=
                .to-js-scalar $ TextureFormat :bgra8unorm
                , |bgra8unorm
              assert=
                .to-js-scalar $ TextureFormat :depth24plus
                , |depth24plus
              assert=
                .to-js-scalar $ LoadOp :clear
                , |clear
              assert=
                .to-js-scalar $ LoadOp :load
                , |load
              assert=
                .to-js-scalar $ StoreOp :store
                , |store
              assert=
                .to-js-scalar $ StoreOp :discard
                , |discard
              assert=
                .to-js-scalar $ PrimitiveTopology :triangle-list
                , |triangle-list
              assert=
                .to-js-scalar $ VertexStepMode :vertex
                , |vertex
              assert=
                .to-js-scalar $ VertexStepMode :instance
                , |instance
              assert=
                .to-js-scalar $ VertexFormat :float32x3
                , |float32x3
              assert=
                .to-js-scalar $ CullMode :back
                , |back
              assert=
                .to-js-scalar $ FrontFace :ccw
                , |ccw
              assert=
                .to-js-scalar $ IndexFormat :uint32
                , |uint32
              assert=
                .to-js-scalar $ CanvasAlphaMode :premultiplied
                , |premultiplied
        'TextureDimensionScalar $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defimpl TextureDimension JsDictScalar
            .to-js-scalar $ fn (self)
              fn-type $ Fn TextureDimension $ -> String
              match self
                (:d1) |1d
                (:d2) |2d
                (:d3) |3d
          :examples $ []
          :schema $ quote Impl
        'TextureExtent $ %{} 'CodeEntry (:doc "|WebGPU GPUExtent3DDict texture dimensions.")
          :code $ quote $ defstruct TextureExtent (:width Number) (:height Number)
            :depth-or-array-layers $ Option Number
          :examples $ []
          :schema $ quote StructDef
        'TextureFormat $ %{} 'CodeEntry
          :doc "|Typed WebGPU GPUTextureFormat wire enum implementing JsDictScalar."
          :code $ quote $ defenum TextureFormat (:rgba8unorm) (:bgra8unorm) (:rgba16float) (:depth24plus) (:depth32float) (:r32float) (:rg32float) (:rgba32float) (:impls JsDictScalar)
          :examples $ []
          :schema $ quote EnumDef
        'TextureFormatScalar $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defimpl TextureFormat JsDictScalar
            .to-js-scalar $ fn (self)
              fn-type $ Fn TextureFormat $ -> String
              match self
                (:rgba8unorm) |rgba8unorm
                (:bgra8unorm) |bgra8unorm
                (:rgba16float) |rgba16float
                (:depth24plus) |depth24plus
                (:depth32float) |depth32float
                (:r32float) |r32float
                (:rg32float) |rg32float
                (:rgba32float) |rgba32float
          :examples $ []
          :schema $ quote Impl
        'VertexAttribute $ %{} 'CodeEntry (:doc "|Typed WebGPU GPUVertexAttribute.")
          :code $ quote $ defstruct VertexAttribute (:format VertexFormat) (:offset Number) (:shader-location Number)
          :examples $ []
          :schema $ quote StructDef
        'VertexBufferLayout $ %{} 'CodeEntry (:doc "|Typed WebGPU GPUVertexBufferLayout.")
          :code $ quote $ defstruct VertexBufferLayout (:array-stride Number)
            :step-mode $ Option VertexStepMode
            :attributes $ List VertexAttribute
          :examples $ []
          :schema $ quote StructDef
        'VertexFormat $ %{} 'CodeEntry
          :doc "|Typed WebGPU GPUVertexFormat wire enum implementing JsDictScalar."
          :code $ quote $ defenum VertexFormat (:float32) (:float32x2) (:float32x3) (:float32x4) (:uint32) (:uint32x2) (:uint32x3) (:uint32x4) (:sint32) (:sint32x2) (:sint32x3) (:sint32x4) (:impls JsDictScalar)
          :examples $ []
          :schema $ quote EnumDef
        'VertexFormatScalar $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defimpl VertexFormat JsDictScalar
            .to-js-scalar $ fn (self)
              fn-type $ Fn VertexFormat $ -> String
              match self
                (:float32) |float32
                (:float32x2) |float32x2
                (:float32x3) |float32x3
                (:float32x4) |float32x4
                (:uint32) |uint32
                (:uint32x2) |uint32x2
                (:uint32x3) |uint32x3
                (:uint32x4) |uint32x4
                (:sint32) |sint32
                (:sint32x2) |sint32x2
                (:sint32x3) |sint32x3
                (:sint32x4) |sint32x4
          :examples $ []
          :schema $ quote Impl
        'VertexState $ %{} 'CodeEntry (:doc "|Typed WebGPU GPUVertexState.")
          :code $ quote $ defstruct VertexState (:module webgpu-ffi.types/GpuShaderModule)
            :entry-point $ Option String
            :buffers $ Option $ List VertexBufferLayout
          :examples $ []
          :schema $ quote StructDef
        'VertexStepMode $ %{} 'CodeEntry
          :doc "|Typed WebGPU GPUVertexStepMode wire enum implementing JsDictScalar."
          :code $ quote $ defenum VertexStepMode (:vertex) (:instance) (:impls JsDictScalar)
          :examples $ []
          :schema $ quote EnumDef
        'VertexStepModeScalar $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defimpl VertexStepMode JsDictScalar
            .to-js-scalar $ fn (self)
              fn-type $ Fn VertexStepMode $ -> String
              match self
                (:vertex) |vertex
                (:instance) |instance
          :examples $ []
          :schema $ quote Impl
        'begin-render-pass $ %{} 'CodeEntry
          :doc "|Begin a GpuRenderPassEncoder from a typed RenderPassDescriptor."
          :code $ quote $ defn begin-render-pass (encoder desc)
            .begin-render-pass encoder $ to-js-dict desc
          :examples $ []
          :schema $ quote $ Fn GpuCommandEncoder RenderPassDescriptor (-> GpuRenderPassEncoder) (:features :js-ffi)
        'configure-canvas! $ %{} 'CodeEntry
          :doc "|Configure a GpuCanvasContext from a typed CanvasConfiguration."
          :code $ quote $ defn configure-canvas! (ctx config)
            .configure ctx $ to-js-dict config
          :examples $ []
          :schema $ quote $ Fn GpuCanvasContext CanvasConfiguration (-> Unit) (:features :js-ffi)
        'create-bind-group $ %{} 'CodeEntry
          :doc "|Create a GpuBindGroup from a typed BindGroupDescriptor."
          :code $ quote $ defn create-bind-group (device desc)
            .create-bind-group device $ to-js-dict desc
          :examples $ []
          :schema $ quote $ Fn GpuDevice BindGroupDescriptor (-> GpuBindGroup) (:features :js-ffi)
        'create-buffer $ %{} 'CodeEntry
          :doc "|Create a GpuBuffer from a typed BufferDescriptor."
          :code $ quote $ defn create-buffer (device desc)
            .create-buffer device $ to-js-dict desc
          :examples $ []
          :schema $ quote $ Fn GpuDevice BufferDescriptor (-> GpuBuffer) (:features :js-ffi)
        'create-render-pipeline $ %{} 'CodeEntry
          :doc "|Create a GpuRenderPipeline from a typed RenderPipelineDescriptor."
          :code $ quote $ defn create-render-pipeline (device desc)
            .create-render-pipeline device $ to-js-dict desc
          :examples $ []
          :schema $ quote $ Fn GpuDevice RenderPipelineDescriptor (-> GpuRenderPipeline) (:features :js-ffi)
        'create-shader-module $ %{} 'CodeEntry
          :doc "|Create a GpuShaderModule from a typed ShaderModuleDescriptor."
          :code $ quote $ defn create-shader-module (device desc)
            .create-shader-module device $ to-js-dict desc
          :examples $ []
          :schema $ quote $ Fn GpuDevice ShaderModuleDescriptor (-> GpuShaderModule) (:features :js-ffi)
        'create-texture $ %{} 'CodeEntry
          :doc "|Create a GpuTexture from a typed TextureDescriptor."
          :code $ quote $ defn create-texture (device desc)
            .create-texture device $ to-js-dict desc
          :examples $ []
          :schema $ quote $ Fn GpuDevice TextureDescriptor (-> GpuTexture) (:features :js-ffi)
        'encode-bind-group-descriptor $ %{} 'CodeEntry
          :doc "|Encode a typed BindGroupDescriptor into a plain JS WebGPU dictionary via to-js-dict."
          :code $ quote $ defn encode-bind-group-descriptor (desc) (to-js-dict desc)
          :examples $ []
          :schema $ quote $ Fn BindGroupDescriptor (-> JsObject) (:features :js-ffi)
        'encode-buffer-binding $ %{} 'CodeEntry
          :doc "|Encode a typed BufferBinding into a GpuBufferBindingHost suitable for BindingResource."
          :code $ quote $ defn encode-buffer-binding (binding)
            js-cast (to-js-dict binding) GpuBufferBindingHost
          :examples $ []
          :schema $ quote $ Fn BufferBinding (-> GpuBufferBindingHost) (:features :js-ffi)
        'encode-buffer-descriptor $ %{} 'CodeEntry
          :doc "|Encode a typed BufferDescriptor into a plain JS WebGPU dictionary via to-js-dict."
          :code $ quote $ defn encode-buffer-descriptor (desc) (to-js-dict desc)
          :examples $ []
          :schema $ quote $ Fn BufferDescriptor (-> JsObject) (:features :js-ffi)
        'encode-canvas-configuration $ %{} 'CodeEntry
          :doc "|Encode a typed CanvasConfiguration into a plain JS WebGPU dictionary via to-js-dict."
          :code $ quote $ defn encode-canvas-configuration (config) (to-js-dict config)
          :examples $ []
          :schema $ quote $ Fn CanvasConfiguration (-> JsObject) (:features :js-ffi)
        'encode-render-pass-descriptor $ %{} 'CodeEntry
          :doc "|Encode a typed RenderPassDescriptor into a plain JS WebGPU dictionary via to-js-dict."
          :code $ quote $ defn encode-render-pass-descriptor (desc) (to-js-dict desc)
          :examples $ []
          :schema $ quote $ Fn RenderPassDescriptor (-> JsObject) (:features :js-ffi)
        'encode-render-pipeline-descriptor $ %{} 'CodeEntry
          :doc "|Encode a typed RenderPipelineDescriptor into a plain JS WebGPU dictionary via to-js-dict."
          :code $ quote $ defn encode-render-pipeline-descriptor (desc) (to-js-dict desc)
          :examples $ []
          :schema $ quote $ Fn RenderPipelineDescriptor (-> JsObject) (:features :js-ffi)
        'encode-shader-module-descriptor $ %{} 'CodeEntry
          :doc "|Encode a typed ShaderModuleDescriptor into a plain JS WebGPU dictionary via to-js-dict."
          :code $ quote $ defn encode-shader-module-descriptor (desc) (to-js-dict desc)
          :examples $ []
          :schema $ quote $ Fn ShaderModuleDescriptor (-> JsObject) (:features :js-ffi)
        'encode-texture-descriptor $ %{} 'CodeEntry
          :doc "|Encode a typed TextureDescriptor into a plain JS WebGPU dictionary via to-js-dict."
          :code $ quote $ defn encode-texture-descriptor (desc) (to-js-dict desc)
          :examples $ []
          :schema $ quote $ Fn TextureDescriptor (-> JsObject) (:features :js-ffi)
        'request-adapter-and-device $ %{} 'CodeEntry
          :doc "|Request a WebGPU adapter and device using typed JsPromise<T> and js-await."
          :code $ quote $ defn request-adapter-and-device (gpu)
            let
                raw-adapter $ calcit.js/js-await $ .request-adapter gpu
              match (js-nullish->option raw-adapter)
                (:some adapter)
                  let
                      device $ calcit.js/js-await $ .request-device adapter
                    Some device
                (:none) None
          :examples $ []
          :schema $ quote $ Fn GpuApi
            -> $ Option GpuDevice
            :features :js-ffi
            :async
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns webgpu-ffi.descriptors
          :require
            webgpu-ffi.types :refer $ BindingResource GpuApi GpuBindGroup GpuBindGroupLayout GpuBuffer GpuBufferBindingHost GpuCanvasContext GpuCommandEncoder GpuDevice GpuPipelineLayout GpuRenderPassEncoder GpuRenderPipeline GpuShaderModule GpuTexture GpuTextureView
            webgpu-ffi.constants :refer $ BufferUsage TextureUsage
    'webgpu-ffi.interop $ %{} 'FileEntry
      :defs $ {}
        'JsArrayHost $ %{} 'CodeEntry
          :doc "|External-object capability for mutable JS Array supporting .length and .push."
          :code $ quote $ deftrait JsArrayHost (:length Number)
            .push $ Fn JsArrayHost JsValue $ -> Number
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'JsArrayLikeHost $ %{} 'CodeEntry
          :doc "|External-object capability for JS array-like objects exposing numeric .length."
          :code $ quote $ deftrait JsArrayLikeHost (:length Number)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'js-arr-len $ %{} 'CodeEntry
          :doc "|Read the numeric .length property of a JS array without js-cast."
          :code $ quote $ defn js-arr-len (arr)
            match (js-value:as-object arr)
              (:some js-obj)
                .-length $ js-cast js-obj JsArrayLikeHost
              (:none) (contract/expect-number |array.length arr)
          :examples $ []
          :ffi $ {} (:backend :js) (:target :browser)
          :schema $ quote $ Fn JsValue (-> Number) (:features :js-ffi)
        'js-arr-push! $ %{} 'CodeEntry
          :doc "|Append a value to a JS array by index without js-cast."
          :code $ quote $ defn js-arr-push! (arr val)
            let
                host $ js-cast arr JsArrayHost
              .push host val
              , &unit
          :examples $ []
          :ffi $ {} (:backend :js) (:target :browser)
          :schema $ quote $ Fn JsObject JsValue (-> Unit) (:features :js-ffi)
        'js-prop $ %{} 'CodeEntry
          :doc "|Safely read an optional JS property by dynamic key string, returning JsValue."
          :code $ quote $ defn js-prop (obj key)
            match (js-value:as-object obj)
              (:some js-obj)
                js-value:from $ contract/object-field key js-obj key
              (:none) (js-value:from &unit)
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
          :require (webgpu-ffi.types :as types) (webgpu-ffi.constants :as constants) (webgpu-ffi.descriptors :as descriptors) (webgpu-ffi.interop :as interop)
    'webgpu-ffi.types $ %{} 'FileEntry
      :defs $ {}
        'ArrayBufferHost $ %{} 'CodeEntry
          :doc "|Type alias for canonical js-ffi.typed-arrays/ArrayBufferHost external-object capability."
          :code $ quote $ deftype ArrayBufferHost js-ffi.typed-arrays/ArrayBufferHost
          :examples $ []
        'BindingResource $ %{} 'CodeEntry
          :doc "|WebGPU GPUBindingResource host input union (sampler, texture view, external texture, buffer binding)."
          :code $ quote $ defunion BindingResource GpuSampler GpuTextureView GpuExternalTexture GpuBufferBindingHost
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-union) (:target :browser)
          :schema $ quote UnionDef
        'BufferSource $ %{} 'CodeEntry
          :doc "|WebGPU BufferSource host input union unifying js-ffi.typed-arrays ArrayBufferHost, TypedArrayHost (Float32/Uint8/Uint16/Uint32/Int32), and DataViewHost."
          :code $ quote $ defunion BufferSource ta/ArrayBufferHost TypedArrayHost ta/Float32ArrayHost ta/Uint8ArrayHost ta/Uint16ArrayHost ta/Uint32ArrayHost ta/Int32ArrayHost ta/DataViewHost
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-union) (:target :browser)
          :schema $ quote UnionDef
          :tests $ [] $ %{} 'TestEntry (:name |zero-cast-js-ffi-typed-arrays)
            :code $ quote $ let
                _upload $ fn (queue buf dest layout size typed-arr ta-bs alias-f32)
                  fn-type $ Fn GpuQueue GpuBuffer JsObject JsObject JsObject TypedArrayHost ta/BufferSource Float32ArrayHost (-> ta/Float32ArrayHost) (:features :js-ffi)
                  let
                      f32 $ ta/alloc-float32 16
                      u8 $ ta/alloc-uint8 64
                      u16 $ ta/alloc-uint16 16
                      u32 $ ta/alloc-uint32 16
                      i32 $ ta/alloc-int32 16
                      ab $ ta/alloc-array-buffer 64
                      dv $ ta/data-view ab 0 64
                      mapped $ .get-mapped-range buf
                    .write-buffer queue buf 0 f32
                    .write-buffer queue buf 0 u8
                    .write-buffer queue buf 0 u16
                    .write-buffer queue buf 0 u32
                    .write-buffer queue buf 0 i32
                    .write-buffer queue buf 0 ab
                    .write-buffer queue buf 0 dv
                    .write-buffer queue buf 0 typed-arr
                    .write-buffer queue buf 0 ta-bs
                    .write-buffer queue buf 0 alias-f32
                    .write-texture queue dest u8 layout size
                    .write-texture queue dest f32 layout size
                    .write-texture queue dest typed-arr layout size
                    ta/float32-view mapped 0 4
              assert= true true
        'CanvasElement $ %{} 'CodeEntry
          :doc "|HTMLCanvasElement external-object capability for WebGPU context acquisition and sizing."
          :code $ quote $ deftrait CanvasElement (:width Number) (:height Number) (:style CanvasStyle)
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
        'CopyExternalImageSource $ %{} 'CodeEntry
          :doc "|WebGPU GPUCopyExternalImageSource host input union (HTMLCanvasElement, ImageBitmap)."
          :code $ quote $ defunion CopyExternalImageSource CanvasElement ImageBitmapHost
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-union) (:target :browser)
          :schema $ quote UnionDef
        'DataViewHost $ %{} 'CodeEntry
          :doc "|Type alias for canonical js-ffi.typed-arrays/DataViewHost external-object capability."
          :code $ quote $ deftype DataViewHost js-ffi.typed-arrays/DataViewHost
          :examples $ []
        'DocumentHost $ %{} 'CodeEntry
          :doc "|Document external-object capability for querying canvas elements."
          :code $ quote $ deftrait DocumentHost
            .get-element-by-id $ Fn DocumentHost String $ -> (JsNullish JsObject)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'Float32ArrayHost $ %{} 'CodeEntry
          :doc "|Type alias for canonical js-ffi.typed-arrays/Float32ArrayHost external-object capability."
          :code $ quote $ deftype Float32ArrayHost js-ffi.typed-arrays/Float32ArrayHost
          :examples $ []
        'GpuAdapter $ %{} 'CodeEntry (:doc "|WebGPU GPUAdapter capability.")
          :code $ quote $ deftrait GpuAdapter
            .request-device $ Fn GpuAdapter $ -> (JsPromise GpuDevice)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GpuApi $ %{} 'CodeEntry (:doc "|WebGPU navigator.gpu entry capability.")
          :code $ quote $ deftrait GpuApi
            .request-adapter $ Fn GpuApi $ ->
              JsPromise $ JsNullish GpuAdapter
            .get-preferred-canvas-format $ Fn GpuApi $ -> String
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GpuBindGroup $ %{} 'CodeEntry (:doc "|WebGPU GPUBindGroup capability.")
          :code $ quote $ deftrait GpuBindGroup (:label String)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GpuBindGroupLayout $ %{} 'CodeEntry (:doc "|WebGPU GPUBindGroupLayout capability.")
          :code $ quote $ deftrait GpuBindGroupLayout (:label String)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GpuBuffer $ %{} 'CodeEntry (:doc "|WebGPU GPUBuffer capability.")
          :code $ quote $ deftrait GpuBuffer
            .map-async $ Fn GpuBuffer Number $ -> (JsPromise Unit)
            .get-mapped-range $ Fn GpuBuffer $ -> ta/ArrayBufferHost
            .unmap $ Fn GpuBuffer $ -> Unit
            .destroy $ Fn GpuBuffer $ -> Unit
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GpuBufferBindingHost $ %{} 'CodeEntry
          :doc "|WebGPU GPUBufferBinding dictionary host view for BindingResource."
          :code $ quote $ deftrait GpuBufferBindingHost (:buffer GpuBuffer)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GpuCanvasContext $ %{} 'CodeEntry (:doc "|WebGPU GPUCanvasContext capability.")
          :code $ quote $ deftrait GpuCanvasContext
            .configure $ Fn GpuCanvasContext JsObject $ -> Unit
            .get-current-texture $ Fn GpuCanvasContext $ -> GpuTexture
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GpuCommandBuffer $ %{} 'CodeEntry (:doc "|WebGPU GPUCommandBuffer capability.")
          :code $ quote $ deftrait GpuCommandBuffer (:label String)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GpuCommandEncoder $ %{} 'CodeEntry (:doc "|WebGPU GPUCommandEncoder capability.")
          :code $ quote $ deftrait GpuCommandEncoder
            .begin-render-pass $ Fn GpuCommandEncoder JsObject $ -> GpuRenderPassEncoder
            .begin-compute-pass $ Fn GpuCommandEncoder $ -> GpuComputePassEncoder
            .finish $ Fn GpuCommandEncoder $ -> GpuCommandBuffer
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GpuCompilationInfo $ %{} 'CodeEntry (:doc "|WebGPU GPUCompilationInfo capability.")
          :code $ quote $ deftrait GpuCompilationInfo (:messages JsObject)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GpuComputePassEncoder $ %{} 'CodeEntry (:doc "|WebGPU GPUComputePassEncoder capability.")
          :code $ quote $ deftrait GpuComputePassEncoder
            .set-pipeline $ Fn GpuComputePassEncoder GpuComputePipeline $ -> Unit
            .set-bind-group $ Fn GpuComputePassEncoder Number GpuBindGroup $ -> Unit
            .dispatch-workgroups $ Fn GpuComputePassEncoder Number $ -> Unit
            .end $ Fn GpuComputePassEncoder $ -> Unit
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GpuComputePipeline $ %{} 'CodeEntry (:doc "|WebGPU GPUComputePipeline capability.")
          :code $ quote $ deftrait GpuComputePipeline (:label String)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GpuDevice $ %{} 'CodeEntry (:doc "|WebGPU GPUDevice capability.")
          :code $ quote $ deftrait GpuDevice (:queue GpuQueue)
            :lost $ JsPromise GpuDeviceLostInfo
            .create-buffer $ Fn GpuDevice JsObject $ -> GpuBuffer
            .create-texture $ Fn GpuDevice JsObject $ -> GpuTexture
            .create-shader-module $ Fn GpuDevice JsObject $ -> GpuShaderModule
            .create-bind-group-layout $ Fn GpuDevice JsObject $ -> GpuBindGroupLayout
            .create-pipeline-layout $ Fn GpuDevice JsObject $ -> GpuPipelineLayout
            .create-render-pipeline $ Fn GpuDevice JsObject $ -> GpuRenderPipeline
            .create-compute-pipeline $ Fn GpuDevice JsObject $ -> GpuComputePipeline
            .create-bind-group $ Fn GpuDevice JsObject $ -> GpuBindGroup
            .create-sampler $ Fn GpuDevice JsObject $ -> GpuSampler
            .create-command-encoder $ Fn GpuDevice JsObject $ -> GpuCommandEncoder
            .push-error-scope $ Fn GpuDevice String $ -> Unit
            .pop-error-scope $ Fn GpuDevice $ ->
              JsPromise $ JsNullish GpuError
            .destroy $ Fn GpuDevice $ -> Unit
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GpuDeviceLostInfo $ %{} 'CodeEntry
          :doc "|WebGPU GPUDeviceLostInfo capability resolved from device.lost."
          :code $ quote $ deftrait GpuDeviceLostInfo (:reason String) (:message String)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GpuError $ %{} 'CodeEntry
          :doc "|WebGPU GPUError capability returned by popErrorScope."
          :code $ quote $ deftrait GpuError (:message String)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GpuExternalTexture $ %{} 'CodeEntry (:doc "|WebGPU GPUExternalTexture capability.")
          :code $ quote $ deftrait GpuExternalTexture (:label String)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GpuPipelineLayout $ %{} 'CodeEntry (:doc "|WebGPU GPUPipelineLayout capability.")
          :code $ quote $ deftrait GpuPipelineLayout (:label String)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GpuQueue $ %{} 'CodeEntry (:doc "|WebGPU GPUQueue capability.")
          :code $ quote $ deftrait GpuQueue
            .submit $ Fn GpuQueue JsObject $ -> Unit
            .write-buffer $ Fn GpuQueue GpuBuffer Number BufferSource $ -> Unit
            .write-texture $ Fn GpuQueue JsObject BufferSource JsObject JsObject $ -> Unit
            .copy-external-image-to-texture $ Fn GpuQueue JsObject JsObject JsObject $ -> Unit
            .on-submitted-work-done $ Fn GpuQueue $ -> (JsPromise Unit)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GpuRenderPassEncoder $ %{} 'CodeEntry (:doc "|WebGPU GPURenderPassEncoder capability.")
          :code $ quote $ deftrait GpuRenderPassEncoder
            .set-pipeline $ Fn GpuRenderPassEncoder GpuRenderPipeline $ -> Unit
            .set-bind-group $ Fn GpuRenderPassEncoder Number GpuBindGroup $ -> Unit
            .set-vertex-buffer $ Fn GpuRenderPassEncoder Number GpuBuffer $ -> Unit
            .set-index-buffer $ Fn GpuRenderPassEncoder GpuBuffer String $ -> Unit
            .draw $ Fn GpuRenderPassEncoder Number $ -> Unit
            .draw-indexed $ Fn GpuRenderPassEncoder Number $ -> Unit
            .end $ Fn GpuRenderPassEncoder $ -> Unit
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GpuRenderPipeline $ %{} 'CodeEntry (:doc "|WebGPU GPURenderPipeline capability.")
          :code $ quote $ deftrait GpuRenderPipeline (:label String)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GpuSampler $ %{} 'CodeEntry (:doc "|WebGPU GPUSampler capability.")
          :code $ quote $ deftrait GpuSampler (:label String)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GpuShaderModule $ %{} 'CodeEntry (:doc "|WebGPU GPUShaderModule capability.")
          :code $ quote $ deftrait GpuShaderModule
            .get-compilation-info $ Fn GpuShaderModule $ -> (JsPromise GpuCompilationInfo)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GpuTexture $ %{} 'CodeEntry (:doc "|WebGPU GPUTexture capability.")
          :code $ quote $ deftrait GpuTexture
            .create-view $ Fn GpuTexture $ -> GpuTextureView
            .destroy $ Fn GpuTexture $ -> Unit
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GpuTextureView $ %{} 'CodeEntry (:doc "|WebGPU GPUTextureView capability.")
          :code $ quote $ deftrait GpuTextureView (:label String)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'ImageBitmapHost $ %{} 'CodeEntry (:doc "|Browser ImageBitmap external-object capability.")
          :code $ quote $ deftrait ImageBitmapHost (:width Number) (:height Number)
            .close $ Fn ImageBitmapHost $ -> Unit
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'Int32ArrayHost $ %{} 'CodeEntry
          :doc "|Type alias for canonical js-ffi.typed-arrays/Int32ArrayHost external-object capability."
          :code $ quote $ deftype Int32ArrayHost js-ffi.typed-arrays/Int32ArrayHost
          :examples $ []
        'NavigatorHost $ %{} 'CodeEntry
          :doc "|Navigator external-object capability exposing navigator.gpu."
          :code $ quote $ deftrait NavigatorHost
            :gpu $ JsNullish GpuApi
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'PromiseHost $ %{} 'CodeEntry
          :doc "|Legacy untyped JS Promise external-object capability; prefer parameterized JsPromise<T> with calcit.js/js-await in Calcit 0.74+."
          :code $ quote $ deftrait PromiseHost
            .then $ Fn PromiseHost
              Fn JsValue (-> Unit) (:features :js-ffi)
              -> JsObject
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'TypedArrayHost $ %{} 'CodeEntry
          :doc "|WebGPU TypedArray host input union unifying js-ffi.typed-arrays Float32ArrayHost, Uint8ArrayHost, Uint16ArrayHost, Uint32ArrayHost, and Int32ArrayHost."
          :code $ quote $ defunion TypedArrayHost ta/Float32ArrayHost ta/Uint8ArrayHost ta/Uint16ArrayHost ta/Uint32ArrayHost ta/Int32ArrayHost
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-union) (:target :browser)
          :schema $ quote UnionDef
          :tests $ [] $ %{} 'TestEntry (:name |accepts-all-js-ffi-typed-arrays)
            :code $ quote $ let
                _accept $ fn (arr)
                  fn-type $ Fn TypedArrayHost (-> Unit) (:features :js-ffi)
                  , &unit
                _contract $ fn ()
                  fn-type $ Fn (-> Unit) (:features :js-ffi)
                  _accept $ ta/alloc-float32 4
                  _accept $ ta/alloc-uint8 4
                  _accept $ ta/alloc-uint16 4
                  _accept $ ta/alloc-uint32 4
                  _accept $ ta/alloc-int32 4
              assert= true true
        'Uint16ArrayHost $ %{} 'CodeEntry
          :doc "|Type alias for canonical js-ffi.typed-arrays/Uint16ArrayHost external-object capability."
          :code $ quote $ deftype Uint16ArrayHost js-ffi.typed-arrays/Uint16ArrayHost
          :examples $ []
        'Uint32ArrayHost $ %{} 'CodeEntry
          :doc "|Type alias for canonical js-ffi.typed-arrays/Uint32ArrayHost external-object capability."
          :code $ quote $ deftype Uint32ArrayHost js-ffi.typed-arrays/Uint32ArrayHost
          :examples $ []
        'Uint8ArrayHost $ %{} 'CodeEntry
          :doc "|Type alias for canonical js-ffi.typed-arrays/Uint8ArrayHost external-object capability."
          :code $ quote $ deftype Uint8ArrayHost js-ffi.typed-arrays/Uint8ArrayHost
          :examples $ []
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
          :require $ js-ffi.typed-arrays :as ta
