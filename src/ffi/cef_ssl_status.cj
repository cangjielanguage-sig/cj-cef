package cef.ffi
///
/// Structure representing the SSL information for a navigation entry.
@C
public struct _cef_sslstatus_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Returns true (1) if the status is related to a secure SSL/TLS connection.
    /// int(CEF_CALLBACK* is_secure_connection)(struct _cef_sslstatus_t* self);
    public var is_secure_connection: CFunc<(self: CPointer<_cef_sslstatus_t>) -> Int32> = CFunc<(CPointer<_cef_sslstatus_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns a bitmask containing any and all problems verifying the server
    /// certificate.
    /// cef_cert_status_t(CEF_CALLBACK* get_cert_status)(struct _cef_sslstatus_t* self);
    public var get_cert_status: CFunc<(self: CPointer<_cef_sslstatus_t>) -> cef_cert_status_t> = CFunc<(CPointer<_cef_sslstatus_t>) -> cef_cert_status_t>(
        CPointer<Int8>())
    ///
    /// Returns the SSL version used for the SSL connection.
    /// cef_ssl_version_t(CEF_CALLBACK* get_sslversion)(struct _cef_sslstatus_t* self);
    public var get_sslversion: CFunc<(self: CPointer<_cef_sslstatus_t>) -> cef_ssl_version_t> = CFunc<(CPointer<_cef_sslstatus_t>) -> cef_ssl_version_t>(
        CPointer<Int8>())
    ///
    /// Returns a bitmask containing the page security content status.
    /// cef_ssl_content_status_t(CEF_CALLBACK* get_content_status)(struct _cef_sslstatus_t* self);
    public var get_content_status: CFunc<(self: CPointer<_cef_sslstatus_t>) -> cef_ssl_content_status_t> = CFunc<(CPointer<_cef_sslstatus_t>) -> cef_ssl_content_status_t>(
        CPointer<Int8>())
    ///
    /// Returns the X.509 certificate.
    /// struct _cef_x509certificate_t*(CEF_CALLBACK* get_x509certificate)(struct _cef_sslstatus_t* self);
    public var get_x509certificate: CFunc<(self: CPointer<_cef_sslstatus_t>) -> CPointer<_cef_x509certificate_t>> = CFunc<(CPointer<_cef_sslstatus_t>) -> CPointer<_cef_x509certificate_t>>(
        CPointer<Int8>())
}

public type cef_sslstatus_t = _cef_sslstatus_t
