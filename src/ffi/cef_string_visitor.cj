package cef.ffi

///
/// Implement this structure to receive string values asynchronously.
@C
public struct _cef_string_visitor_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Method that will be executed.
    /// void(CEF_CALLBACK* visit)(struct _cef_string_visitor_t* self, const cef_string_t* string);
    public var visit: CFunc<(self: CPointer<_cef_string_visitor_t>, string: CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_string_visitor_t>,
            CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
}

public type cef_string_visitor_t = _cef_string_visitor_t
