package cef.ffi

///
/// A Layout handles the sizing of the children of a Panel according to
/// implementation-specific heuristics. Methods must be called on the browser
/// process UI thread unless otherwise indicated.
@C
public struct _cef_layout_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Returns this Layout as a BoxLayout or NULL if this is not a BoxLayout.
    /// struct _cef_box_layout_t*(CEF_CALLBACK* as_box_layout)(struct _cef_layout_t* self);
    public var as_box_layout: CFunc<(self: CPointer<_cef_layout_t>) -> CPointer<_cef_box_layout_t>> = CFunc<(CPointer<_cef_layout_t>) -> CPointer<_cef_box_layout_t>>(
        CPointer<Int8>())
    ///
    /// Returns this Layout as a FillLayout or NULL if this is not a FillLayout.
    /// struct _cef_fill_layout_t*(CEF_CALLBACK* as_fill_layout)(struct _cef_layout_t* self);
    public var as_fill_layout: CFunc<(self: CPointer<_cef_layout_t>) -> CPointer<_cef_fill_layout_t>> = CFunc<(CPointer<_cef_layout_t>) -> CPointer<_cef_fill_layout_t>>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if this Layout is valid.
    /// int(CEF_CALLBACK* is_valid)(struct _cef_layout_t* self);
    public var is_valid: CFunc<(self: CPointer<_cef_layout_t>) -> Int32> = CFunc<(CPointer<_cef_layout_t>) -> Int32>(
        CPointer<Int8>())
}

public type cef_layout_t = _cef_layout_t
