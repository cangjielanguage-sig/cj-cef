package cef.ffi

/// Container for a single image represented at different scale factors. All
/// image representations should be the same size in density independent pixel
/// (DIP) units. For example, if the image at scale factor 1.0 is 100x100 pixels
/// then the image at scale factor 2.0 should be 200x200 pixels -- both images
/// will display with a DIP size of 100x100 units. The functions of this
/// structure can be called on any browser process thread.
@C
public struct _cef_image_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Returns true (1) if this Image is NULL.
    /// int(CEF_CALLBACK* is_empty)(struct _cef_image_t* self);
    public var is_empty: CFunc<(self: CPointer<_cef_image_t>) -> Int32> = CFunc<(CPointer<_cef_image_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if this Image and |that| Image share the same underlying
    /// storage. Will also return true (1) if both images are NULL.
    /// int(CEF_CALLBACK* is_same)(struct _cef_image_t* self, struct _cef_image_t* that);
    public var is_same: CFunc<(self: CPointer<_cef_image_t>, that: CPointer<_cef_image_t>) -> Int32> = CFunc<(CPointer<_cef_image_t>,
            CPointer<_cef_image_t>) -> Int32>(CPointer<Int8>())
    ///
    /// Add a bitmap image representation for |scale_factor|. Only 32-bit
    /// RGBA/BGRA formats are supported. |pixel_width| and |pixel_height| are the
    /// bitmap representation size in pixel coordinates. |pixel_data| is the array
    /// of pixel data and should be |pixel_width| x |pixel_height| x 4 bytes in
    /// size. |color_type| and |alpha_type| values specify the pixel format.
    ///
    //   int(CEF_CALLBACK* add_bitmap)(struct _cef_image_t* self,
    //                                 float scale_factor,
    //                                 int pixel_width,
    //                                 int pixel_height,
    //                                 cef_color_type_t color_type,
    //                                 cef_alpha_type_t alpha_type,
    //                                 const void* pixel_data,
    //                                 size_t pixel_data_size);
    public var add_bitmap: CFunc<(self: CPointer<_cef_image_t>, scale_factor: Float32, pixel_width: Int32,
        pixel_height: Int32, color_type: cef_color_type_t, alpha_type: cef_color_type_t, pixel_data: CPointer<Unit>,
        pixel_data_size: Int32) -> Int32> = CFunc<(CPointer<_cef_image_t>, Float32, Int32, Int32, cef_color_type_t,
            cef_color_type_t, CPointer<Unit>, Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Add a PNG image representation for |scale_factor|. |png_data| is the image
    /// data of size |png_data_size|. Any alpha transparency in the PNG data will
    /// be maintained.
    ///
    //   int(CEF_CALLBACK* add_png)(struct _cef_image_t* self,
    //                              float scale_factor,
    //                              const void* png_data,
    //                              size_t png_data_size);
    public var add_png: CFunc<(self: CPointer<_cef_image_t>, scale_factor: Float32, png_data: CPointer<Unit>,
        png_data_size: Int32) -> Int32> = CFunc<(CPointer<_cef_image_t>, Float32, CPointer<Unit>, Int32) -> Int32>(
        CPointer<Int8>())
    ///
    /// Create a JPEG image representation for |scale_factor|. |jpeg_data| is the
    /// image data of size |jpeg_data_size|. The JPEG format does not support
    /// transparency so the alpha byte will be set to 0xFF for all pixels.
    ///
    //   int(CEF_CALLBACK* add_jpeg)(struct _cef_image_t* self,
    //                               float scale_factor,
    //                               const void* jpeg_data,
    //                               size_t jpeg_data_size);
    public var add_jpeg: CFunc<(self: CPointer<_cef_image_t>, scale_factor: Float32, jpeg_data: CPointer<Unit>,
        jpeg_data_size: Int32) -> Int32> = CFunc<(CPointer<_cef_image_t>, Float32, CPointer<Unit>, Int32) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns the image width in density independent pixel (DIP) units.
    ///  size_t(CEF_CALLBACK* get_width)(struct _cef_image_t* self);
    public var get_width: CFunc<(self: CPointer<_cef_image_t>) -> UIntNative> = CFunc<(CPointer<_cef_image_t>) -> UIntNative>(
        CPointer<Int8>())
    ///
    /// Returns the image height in density independent pixel (DIP) units.
    /// size_t(CEF_CALLBACK* get_height)(struct _cef_image_t* self);
    public var get_height: CFunc<(self: CPointer<_cef_image_t>) -> UIntNative> = CFunc<(CPointer<_cef_image_t>) -> UIntNative>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if this image contains a representation for
    /// |scale_factor|.
    ///
    //   int(CEF_CALLBACK* has_representation)(struct _cef_image_t* self,
    // float scale_factor);
    public var has_representation: CFunc<(self: CPointer<_cef_image_t>, scale_factor: Float32) -> Int32> = CFunc<(CPointer<_cef_image_t>,
            Float32) -> Int32>(CPointer<Int8>())
    ///
    /// Removes the representation for |scale_factor|. Returns true (1) on
    /// success.
    ///
    //   int(CEF_CALLBACK* remove_representation)(struct _cef_image_t* self,
    //                                            float scale_factor);
    public var remove_representation: CFunc<(self: CPointer<_cef_image_t>, scale_factor: Float32) -> Int32> = CFunc<(CPointer<_cef_image_t>,
            Float32) -> Int32>(CPointer<Int8>())
    ///
    /// Returns information for the representation that most closely matches
    /// |scale_factor|. |actual_scale_factor| is the actual scale factor for the
    /// representation. |pixel_width| and |pixel_height| are the representation
    /// size in pixel coordinates. Returns true (1) on success.
    ///
    //   int(CEF_CALLBACK* get_representation_info)(struct _cef_image_t* self,
    //                                              float scale_factor,
    //                                              float* actual_scale_factor,
    //                                              int* pixel_width,
    //                                              int* pixel_height);
    public var get_representation_info: CFunc<(self: CPointer<_cef_image_t>, scale_factor: Float32, actual_scale_factor: CPointer<Float32>,
        pixel_width: CPointer<Int32>, pixel_height: CPointer<Int32>) -> Int32> = CFunc<(CPointer<_cef_image_t>, Float32,
            CPointer<Float32>, CPointer<Int32>, CPointer<Int32>) -> Int32>(CPointer<Int8>())
    ///
    /// Returns the bitmap representation that most closely matches
    /// |scale_factor|. Only 32-bit RGBA/BGRA formats are supported. |color_type|
    /// and |alpha_type| values specify the desired output pixel format.
    /// |pixel_width| and |pixel_height| are the output representation size in
    /// pixel coordinates. Returns a cef_binary_value_t containing the pixel data
    /// on success or NULL on failure.
    ///
    //   struct _cef_binary_value_t*(CEF_CALLBACK* get_as_bitmap)(
    //       struct _cef_image_t* self,
    //       float scale_factor,
    //       cef_color_type_t color_type,
    //       cef_alpha_type_t alpha_type,
    //       int* pixel_width,
    //       int* pixel_height);
    public var get_as_bitmap: CFunc<(self: CPointer<_cef_image_t>, scale_factor: Float32, color_type: cef_color_type_t,
        alpha_type: cef_alpha_type_t, pixel_width: CPointer<Int32>, pixel_height: CPointer<Int32>) -> CPointer<_cef_binary_value_t>> = CFunc<(CPointer<_cef_image_t>,
            Float32, cef_color_type_t, cef_alpha_type_t, CPointer<Int32>, CPointer<Int32>) -> CPointer<_cef_binary_value_t>>(
        CPointer<Int8>())
    ///
    /// Returns the PNG representation that most closely matches |scale_factor|.
    /// If |with_transparency| is true (1) any alpha transparency in the image
    /// will be represented in the resulting PNG data. |pixel_width| and
    /// |pixel_height| are the output representation size in pixel coordinates.
    /// Returns a cef_binary_value_t containing the PNG image data on success or
    /// NULL on failure.
    ///
    //   struct _cef_binary_value_t*(CEF_CALLBACK* get_as_png)(
    //       struct _cef_image_t* self,
    //       float scale_factor,
    //       int with_transparency,
    //       int* pixel_width,
    //       int* pixel_height);
    public var get_as_png: CFunc<(self: CPointer<_cef_image_t>, scale_factor: Float32, with_transparency: Int32,
        pixel_width: CPointer<Int32>, pixel_height: CPointer<Int32>) -> CPointer<_cef_binary_value_t>> = CFunc<(CPointer<_cef_image_t>,
            Float32, Int32, CPointer<Int32>, CPointer<Int32>) -> CPointer<_cef_binary_value_t>>(CPointer<Int8>())
    ///
    /// Returns the JPEG representation that most closely matches |scale_factor|.
    /// |quality| determines the compression level with 0 == lowest and 100 ==
    /// highest. The JPEG format does not support alpha transparency and the alpha
    /// channel, if any, will be discarded. |pixel_width| and |pixel_height| are
    /// the output representation size in pixel coordinates. Returns a
    /// cef_binary_value_t containing the JPEG image data on success or NULL on
    /// failure.
    ///
    //   struct _cef_binary_value_t*(CEF_CALLBACK* get_as_jpeg)(
    //       struct _cef_image_t* self,
    //       float scale_factor,
    //       int quality,
    //       int* pixel_width,
    //       int* pixel_height);
    public var get_as_jpeg: CFunc<(self: CPointer<_cef_image_t>, scale_factor: Float32, quality: Int32, pixel_width: CPointer<Int32>,
        pixel_height: CPointer<Int32>) -> CPointer<_cef_binary_value_t>> = CFunc<(CPointer<_cef_image_t>, Float32, Int32,
            CPointer<Int32>, CPointer<Int32>) -> CPointer<_cef_binary_value_t>>(CPointer<Int8>())
}

public type cef_image_t = _cef_image_t
