package cef.ffi

///
/// Generic callback structure used for managing the lifespan of a registration.
@C
public struct _cef_registration_t {
    ///
    /// Base structure.
    //cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
}

public type cef_registration_t = _cef_registration_t
