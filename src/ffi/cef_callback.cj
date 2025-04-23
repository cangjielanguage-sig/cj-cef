package cef.ffi

///
/// Generic callback structure used for asynchronous continuation.
@C
public struct _cef_callback_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Continue processing.
    ///void(CEF_CALLBACK* cont)(struct _cef_callback_t* self);
    public var cont: CFunc<(self: CPointer<_cef_callback_t>) -> Unit> = CFunc<(self: CPointer<_cef_callback_t>) -> Unit>(
        CPointer<Int8>())
    ///
    /// Cancel processing.
    /// void(CEF_CALLBACK* cancel)(struct _cef_callback_t* self);
    public var cancel: CFunc<(self: CPointer<_cef_callback_t>) -> Unit> = CFunc<(self: CPointer<_cef_callback_t>) -> Unit>(
        CPointer<Int8>())
}

public type cef_callback_t = _cef_callback_t

///
/// Generic callback structure used for asynchronous completion.
@C
public struct _cef_completion_callback_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Method that will be called once the task is complete.
    /// void(CEF_CALLBACK* on_complete)(struct _cef_completion_callback_t* self);
    public var on_complete: CFunc<(self: CPointer<_cef_completion_callback_t>) -> Unit> = CFunc<(self: CPointer<_cef_completion_callback_t>) -> Unit>(
        CPointer<Int8>())
}

public type cef_completion_callback_t = _cef_completion_callback_t
