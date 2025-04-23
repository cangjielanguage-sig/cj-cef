package cef.ffi

///
/// Structure representing print settings.
@C
public struct _cef_print_settings_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Returns true (1) if this object is valid. Do not call any other functions
    /// if this function returns false (0).
    /// int(CEF_CALLBACK* is_valid)(struct _cef_print_settings_t* self);
    public var is_valid: CFunc<(self: CPointer<_cef_print_settings_t>) -> Int32> = CFunc<(self: CPointer<_cef_print_settings_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if the values of this object are read-only. Some APIs may
    /// expose read-only objects.
    /// int(CEF_CALLBACK* is_read_only)(struct _cef_print_settings_t* self);
    public var is_read_only: CFunc<(self: CPointer<_cef_print_settings_t>) -> Int32> = CFunc<(self: CPointer<_cef_print_settings_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Set the page orientation.
    /// void(CEF_CALLBACK* set_orientation)(struct _cef_print_settings_t* self, int landscape);
    public var set_orientation: CFunc<(self: CPointer<_cef_print_settings_t>, landscape: Int32) -> Unit> = CFunc<(self: CPointer<_cef_print_settings_t>,
            landscape: Int32) -> Unit>(CPointer<Int8>())
    ///
    /// Returns true (1) if the orientation is landscape.
    /// int(CEF_CALLBACK* is_landscape)(struct _cef_print_settings_t* self);
    public var is_landscape: CFunc<(self: CPointer<_cef_print_settings_t>) -> Int32> = CFunc<(self: CPointer<_cef_print_settings_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Set the printer printable area in device units. Some platforms already
    /// provide flipped area. Set |landscape_needs_flip| to false (0) on those
    /// platforms to avoid double flipping.
    ///
    //   void(CEF_CALLBACK* set_printer_printable_area)(
    //       struct _cef_print_settings_t* self,
    //       const cef_size_t* physical_size_device_units,
    //       const cef_rect_t* printable_area_device_units,
    //       int landscape_needs_flip);
    public var set_printer_printable_area: CFunc<(self: CPointer<_cef_print_settings_t>, physical_size_device_units: CPointer<cef_size_t>,
        printable_area_device_units: CPointer<cef_rect_t>, landscape_needs_flip: Int32) -> Unit> = CFunc<(self: CPointer<_cef_print_settings_t>,
            physical_size_device_units: CPointer<cef_size_t>, printable_area_device_units: CPointer<cef_rect_t>,
            landscape_needs_flip: Int32) -> Unit>(CPointer<Int8>())
    ///
    /// Set the device name.
    ///
    //   void(CEF_CALLBACK* set_device_name)(struct _cef_print_settings_t* self,
    //                                       const cef_string_t* name);
    public var set_device_name: CFunc<(self: CPointer<_cef_print_settings_t>, name: CPointer<cef_string_t>) -> Unit> = CFunc<(self: CPointer<_cef_print_settings_t>,
            name: CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Get the device name.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_device_name)(struct _cef_print_settings_t* self);
    public var get_device_name: CFunc<(self: CPointer<_cef_print_settings_t>) -> CPointer<cef_string_userfree_t>> = CFunc<(self: CPointer<_cef_print_settings_t>) -> CPointer<cef_string_userfree_t>>(
        CPointer<Int8>())
    ///
    /// Set the DPI (dots per inch).
    ///  void(CEF_CALLBACK* set_dpi)(struct _cef_print_settings_t* self, int dpi);
    public var set_dpi: CFunc<(self: CPointer<_cef_print_settings_t>, dpi: Int32) -> Unit> = CFunc<(self: CPointer<_cef_print_settings_t>,
            dpi: Int32) -> Unit>(CPointer<Int8>())
    ///
    /// Get the DPI (dots per inch).
    /// int(CEF_CALLBACK* get_dpi)(struct _cef_print_settings_t* self);
    public var get_dpi: CFunc<(self: CPointer<_cef_print_settings_t>) -> Int32> = CFunc<(self: CPointer<_cef_print_settings_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Set the page ranges.
    ///
    //   void(CEF_CALLBACK* set_page_ranges)(struct _cef_print_settings_t* self,
    //                                       size_t rangesCount,
    //                                       cef_range_t const* ranges);
    public var set_page_ranges: CFunc<(self: CPointer<_cef_print_settings_t>, rangesCount: UIntNative, ranges: CPointer<cef_range_t>) -> Unit> = CFunc<(CPointer<_cef_print_settings_t>,
            UIntNative, CPointer<cef_range_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Returns the number of page ranges that currently exist.
    /// size_t(CEF_CALLBACK* get_page_ranges_count)(struct _cef_print_settings_t* self);
    public var get_page_ranges_count: CFunc<(self: CPointer<_cef_print_settings_t>) -> Int32> = CFunc<(self: CPointer<_cef_print_settings_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Retrieve the page ranges.
    ///
    //   void(CEF_CALLBACK* get_page_ranges)(struct _cef_print_settings_t* self,
    //                                       size_t* rangesCount,
    //                                       cef_range_t* ranges);
    public var get_page_ranges: CFunc<(self: CPointer<_cef_print_settings_t>, rangesCount: CPointer<Int32>, ranges: CPointer<cef_range_t>) -> Unit> = CFunc<(self: CPointer<_cef_print_settings_t>,
            rangesCount: CPointer<Int32>, ranges: CPointer<cef_range_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Set whether only the selection will be printed.
    ///  void(CEF_CALLBACK* set_selection_only)(struct _cef_print_settings_t* self,int selection_only);
    public var set_selection_only: CFunc<(self: CPointer<_cef_print_settings_t>, selection_only: Int32) -> Unit> = CFunc<(CPointer<_cef_print_settings_t>,
            Int32) -> Unit>(CPointer<Int8>())
    ///
    /// Returns true (1) if only the selection will be printed.
    /// int(CEF_CALLBACK* is_selection_only)(struct _cef_print_settings_t* self);
    public var is_selection_only: CFunc<(self: CPointer<_cef_print_settings_t>) -> Int32> = CFunc<(CPointer<_cef_print_settings_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Set whether pages will be collated.
    /// void(CEF_CALLBACK* set_collate)(struct _cef_print_settings_t* self, int collate);
    public var set_collate: CFunc<(self: CPointer<_cef_print_settings_t>, collate: Int32) -> Unit> = CFunc<(CPointer<_cef_print_settings_t>,
            Int32) -> Unit>(CPointer<Int8>())
    ///
    /// Returns true (1) if pages will be collated.
    /// int(CEF_CALLBACK* will_collate)(struct _cef_print_settings_t* self);
    public var will_collate: CFunc<(self: CPointer<_cef_print_settings_t>) -> Int32> = CFunc<(CPointer<_cef_print_settings_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Set the color model.
    /// void(CEF_CALLBACK* set_color_model)(struct _cef_print_settings_t* self, cef_color_model_t model);
    public var set_color_model: CFunc<(self: CPointer<_cef_print_settings_t>, model: cef_color_model_t) -> Unit> = CFunc<(self: CPointer<_cef_print_settings_t>,
            model: cef_color_model_t) -> Unit>(CPointer<Int8>())
    ///
    /// Get the color model.
    /// cef_color_model_t(CEF_CALLBACK* get_color_model)(struct _cef_print_settings_t* self);
    public var get_color_model: CFunc<(self: CPointer<_cef_print_settings_t>) -> cef_color_model_t> = CFunc<(CPointer<_cef_print_settings_t>) -> cef_color_model_t>(
        CPointer<Int8>())
    ///
    /// Set the number of copies.
    /// void(CEF_CALLBACK* set_copies)(struct _cef_print_settings_t* self, int copies);
    public var set_copies: CFunc<(self: CPointer<_cef_print_settings_t>, copies: Int32) -> Unit> = CFunc<(self: CPointer<_cef_print_settings_t>,
            copies: Int32) -> Unit>(CPointer<Int8>())
    ///
    /// Get the number of copies.
    /// int(CEF_CALLBACK* get_copies)(struct _cef_print_settings_t* self);
    public var get_copies: CFunc<(self: CPointer<_cef_print_settings_t>) -> Int32> = CFunc<(CPointer<_cef_print_settings_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Set the duplex mode.
    /// void(CEF_CALLBACK* set_duplex_mode)(struct _cef_print_settings_t* self,  cef_duplex_mode_t mode);
    public var set_duplex_mode: CFunc<(self: CPointer<_cef_print_settings_t>, mode: cef_duplex_mode_t) -> Unit> = CFunc<(self: CPointer<_cef_print_settings_t>,
            mode: cef_duplex_mode_t) -> Unit>(CPointer<Int8>())
    ///
    /// Get the duplex mode.
    /// cef_duplex_mode_t(CEF_CALLBACK* get_duplex_mode)(struct _cef_print_settings_t* self);
    public var get_duplex_mode: CFunc<(self: CPointer<_cef_print_settings_t>) -> cef_duplex_mode_t> = CFunc<(CPointer<_cef_print_settings_t>) -> cef_duplex_mode_t>(
        CPointer<Int8>())
}

public type cef_print_settings_t = _cef_print_settings_t
