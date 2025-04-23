package cef.ffi

///
/// Structure representing SSL information.
@C
public struct _cef_sslinfo_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Returns a bitmask containing any and all problems verifying the server
    /// certificate.
    /// cef_cert_status_t(CEF_CALLBACK* get_cert_status)(struct _cef_sslinfo_t* self);
    public var get_cert_status: CFunc<(self: CPointer<_cef_sslinfo_t>) -> cef_cert_status_t> = CFunc<(self: CPointer<_cef_sslinfo_t>) -> cef_cert_status_t>(
        CPointer<Int8>())
    ///
    /// Returns the X.509 certificate.
    /// struct _cef_x509certificate_t*(CEF_CALLBACK* get_x509certificate)(struct _cef_sslinfo_t* self);

    public var get_x509certificate: CFunc<(self: CPointer<_cef_sslinfo_t>) -> CPointer<_cef_x509certificate_t>> = CFunc<(self: CPointer<_cef_sslinfo_t>) -> CPointer<_cef_x509certificate_t>>(
        CPointer<Int8>())
}

public type cef_sslinfo_t = _cef_sslinfo_t

///
/// Returns true (1) if the certificate status represents an error.
///
// CEF_EXPORT int cef_is_cert_status_error(cef_cert_status_t status);
