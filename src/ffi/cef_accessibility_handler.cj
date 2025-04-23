package cef.ffi

///
/// Implement this structure to receive accessibility notification when
/// accessibility events have been registered. The functions of this structure
/// will be called on the UI thread.
@C
public struct _cef_accessibility_handler_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Called after renderer process sends accessibility tree changes to the
    /// browser process.
    ///
    //   void(CEF_CALLBACK* on_accessibility_tree_change)(
    //       struct _cef_accessibility_handler_t* self,
    //       struct _cef_value_t* value);
    public var on_accessibility_tree_change: CFunc<(self: CPointer<_cef_accessibility_handler_t>, value: CPointer<_cef_value_t>) -> Unit> = CFunc<(CPointer<_cef_accessibility_handler_t>,
            CPointer<_cef_value_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Called after renderer process sends accessibility location changes to the
    /// browser process.
    ///
    //   void(CEF_CALLBACK* on_accessibility_location_change)(
    //       struct _cef_accessibility_handler_t* self,
    //       struct _cef_value_t* value);
    public var on_accessibility_location_change: CFunc<(self: CPointer<_cef_accessibility_handler_t>, value: CPointer<_cef_value_t>) -> Unit> = CFunc<(CPointer<_cef_accessibility_handler_t>,
            CPointer<_cef_value_t>) -> Unit>(CPointer<Int8>())
}

public type cef_accessibility_handler_t = _cef_accessibility_handler_t
