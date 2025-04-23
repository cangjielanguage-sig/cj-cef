package cef.ffi
///
/// Callback structure used for asynchronous continuation of authentication
/// requests.
@C
public struct _cef_auth_callback_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Continue the authentication request.
    ///
    // void(CEF_CALLBACK* cont)(struct _cef_auth_callback_t* self,
    //                          const cef_string_t* username,
    //                          const cef_string_t* password);
    public var cont: CFunc<(self: CPointer<_cef_auth_callback_t>, username: CPointer<cef_string_t>, password: CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_auth_callback_t>,
            CPointer<cef_string_t>, CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Cancel the authentication request.
    /// void(CEF_CALLBACK* cancel)(struct _cef_auth_callback_t* self);
    public var cancel: CFunc<(self: CPointer<_cef_auth_callback_t>) -> Unit> = CFunc<(CPointer<_cef_auth_callback_t>) -> Unit>(
        CPointer<Int8>())
}

public type cef_auth_callback_t = _cef_auth_callback_t
