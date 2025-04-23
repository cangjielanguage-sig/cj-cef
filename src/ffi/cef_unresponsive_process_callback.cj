package cef.ffi

///
/// Callback structure for asynchronous handling of an unresponsive process.
@C
public struct _cef_unresponsive_process_callback_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Reset the timeout for the unresponsive process.
    ///void(CEF_CALLBACK* wait)(struct _cef_unresponsive_process_callback_t* self);
    public var wait: CFunc<(self: CPointer<_cef_unresponsive_process_callback_t>) -> Unit> = CFunc<(CPointer<_cef_unresponsive_process_callback_t>) -> Unit>(
        CPointer<Int8>())
    ///
    ///
    /// Terminate the unresponsive process.
    /// void(CEF_CALLBACK* terminate)(struct _cef_unresponsive_process_callback_t* self);
    public var terminate: CFunc<(self: CPointer<_cef_unresponsive_process_callback_t>) -> Unit> = CFunc<(CPointer<_cef_unresponsive_process_callback_t>) -> Unit>(
        CPointer<Int8>())
}

public type cef_unresponsive_process_callback_t = _cef_unresponsive_process_callback_t
