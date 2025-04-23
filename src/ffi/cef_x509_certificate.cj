package cef.ffi

///
/// Structure representing the issuer or subject field of an X.509 certificate.
@C
public struct _cef_x509cert_principal_t {
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Returns a name that can be used to represent the issuer. It tries in this
    /// order: Common Name (CN), Organization Name (O) and Organizational Unit
    /// Name (OU) and returns the first non-NULL one found.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_display_name)(struct _cef_x509cert_principal_t* self);
    public var get_display_name: CFunc<(self: CPointer<_cef_x509cert_principal_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_x509cert_principal_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns the common name.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    //cef_string_userfree_t(CEF_CALLBACK* get_common_name)(struct _cef_x509cert_principal_t* self);
    public var get_common_name: CFunc<(self: CPointer<_cef_x509cert_principal_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_x509cert_principal_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns the locality name.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_locality_name)(struct _cef_x509cert_principal_t* self);
    public var get_locality_name: CFunc<(self: CPointer<_cef_x509cert_principal_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_x509cert_principal_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns the state or province name.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_state_or_province_name)(struct _cef_x509cert_principal_t* self);
    public var get_state_or_province_name: CFunc<(self: CPointer<_cef_x509cert_principal_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_x509cert_principal_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns the country name.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_country_name)(struct _cef_x509cert_principal_t* self);
    public var get_country_name: CFunc<(self: CPointer<_cef_x509cert_principal_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_x509cert_principal_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Retrieve the list of organization names.
    ///
    //void(CEF_CALLBACK* get_organization_names)(struct _cef_x509cert_principal_t* self,cef_string_list_t names);
    public var get_organization_names: CFunc<(self: CPointer<_cef_x509cert_principal_t>, names: cef_string_list_t) -> Unit> = CFunc<(CPointer<_cef_x509cert_principal_t>,
            cef_string_list_t) -> Unit>(CPointer<Int8>())
    ///
    /// Retrieve the list of organization unit names.
    ///
    // void(CEF_CALLBACK* get_organization_unit_names)(struct _cef_x509cert_principal_t* self, cef_string_list_t names);
    public var get_organization_unit_names: CFunc<(self: CPointer<_cef_x509cert_principal_t>, names: cef_string_list_t) -> Unit> = CFunc<(CPointer<_cef_x509cert_principal_t>,
            cef_string_list_t) -> Unit>(CPointer<Int8>())
}

public type cef_x509cert_principal_t = _cef_x509cert_principal_t

///
/// Structure representing a X.509 certificate.
@C
public struct _cef_x509certificate_t {
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Returns the subject of the X.509 certificate. For HTTPS server
    /// certificates this represents the web server.  The common name of the
    /// subject should match the host name of the web server.
    ///
    // struct _cef_x509cert_principal_t*(CEF_CALLBACK* get_subject)(struct _cef_x509certificate_t* self);
    public var get_subject: CFunc<(self: CPointer<_cef_x509certificate_t>) -> CPointer<_cef_x509cert_principal_t>> = CFunc<(CPointer<_cef_x509certificate_t>) -> CPointer<_cef_x509cert_principal_t>>(
        CPointer<Int8>())
    ///
    /// Returns the issuer of the X.509 certificate.
    /// struct _cef_x509cert_principal_t*(CEF_CALLBACK* get_issuer)(struct _cef_x509certificate_t* self);
    public var get_issuer: CFunc<(self: CPointer<_cef_x509certificate_t>) -> CPointer<_cef_x509cert_principal_t>> = CFunc<(CPointer<_cef_x509certificate_t>) -> CPointer<_cef_x509cert_principal_t>>(
        CPointer<Int8>())
    ///
    /// Returns the DER encoded serial number for the X.509 certificate. The value
    /// possibly includes a leading 00 byte.
    /// struct _cef_binary_value_t*(CEF_CALLBACK* get_serial_number)(struct _cef_x509certificate_t* self);
    public var get_serial_number: CFunc<(self: CPointer<_cef_x509certificate_t>) -> CPointer<_cef_binary_value_t>> = CFunc<(CPointer<_cef_x509certificate_t>) -> CPointer<_cef_binary_value_t>>(
        CPointer<Int8>())
    ///
    /// Returns the date before which the X.509 certificate is invalid.
    /// CefBaseTime.GetTimeT() will return 0 if no date was specified.
    ///cef_basetime_t(CEF_CALLBACK* get_valid_start)(struct _cef_x509certificate_t* self);
    public var get_valid_start: CFunc<(self: CPointer<_cef_x509certificate_t>) -> cef_basetime_t> = CFunc<(CPointer<_cef_x509certificate_t>) -> cef_basetime_t>(
        CPointer<Int8>())
    ///
    /// Returns the date after which the X.509 certificate is invalid.
    /// CefBaseTime.GetTimeT() will return 0 if no date was specified.
    /// cef_basetime_t(CEF_CALLBACK* get_valid_expiry)(struct _cef_x509certificate_t* self);
    public var get_valid_expiry: CFunc<(self: CPointer<_cef_x509certificate_t>) -> cef_basetime_t> = CFunc<(CPointer<_cef_x509certificate_t>) -> cef_basetime_t>(
        CPointer<Int8>())
    ///
    /// Returns the DER encoded data for the X.509 certificate.
    /// struct _cef_binary_value_t*(CEF_CALLBACK* get_derencoded)(struct _cef_x509certificate_t* self);
    public var get_derencoded: CFunc<(self: CPointer<_cef_x509certificate_t>) -> CPointer<_cef_binary_value_t>> = CFunc<(CPointer<_cef_x509certificate_t>) -> CPointer<_cef_binary_value_t>>(
        CPointer<Int8>())
    ///
    /// Returns the PEM encoded data for the X.509 certificate.
    ///struct _cef_binary_value_t*(CEF_CALLBACK* get_pemencoded)(struct _cef_x509certificate_t* self);
    public var get_pemencoded: CPointer<CFunc<(CPointer<_cef_x509certificate_t>) -> CPointer<_cef_binary_value_t>>> = CPointer<CFunc<(CPointer<_cef_x509certificate_t>) -> CPointer<_cef_binary_value_t>>>(
    )
    ///
    /// Returns the number of certificates in the issuer chain. If 0, the
    /// certificate is self-signed.
    /// size_t(CEF_CALLBACK* get_issuer_chain_size)(struct _cef_x509certificate_t* self);
    public var get_issuer_chain_size: CFunc<(self: CPointer<_cef_x509certificate_t>) -> UIntNative> = CFunc<(CPointer<_cef_x509certificate_t>) -> UIntNative>(
        CPointer<Int8>())
    ///
    /// Returns the DER encoded data for the certificate issuer chain. If we
    /// failed to encode a certificate in the chain it is still present in the
    /// array but is an NULL string.
    ///
    //   void(CEF_CALLBACK* get_derencoded_issuer_chain)(
    //       struct _cef_x509certificate_t* self,
    //       size_t* chainCount,
    //       struct _cef_binary_value_t** chain);
    public var get_derencoded_issuer_chain: CFunc<(self: CPointer<_cef_x509certificate_t>, chainCount: UIntNative, chain: CPointer<CPointer<_cef_binary_value_t>>) -> Unit> = CFunc<(CPointer<_cef_x509certificate_t>,
            UIntNative, CPointer<CPointer<_cef_binary_value_t>>) -> Unit>(CPointer<Int8>())
    ///
    /// Returns the PEM encoded data for the certificate issuer chain. If we
    /// failed to encode a certificate in the chain it is still present in the
    /// array but is an NULL string.
    ///
    //   void(CEF_CALLBACK* get_pemencoded_issuer_chain)(
    //       struct _cef_x509certificate_t* self,
    //       size_t* chainCount,
    //       struct _cef_binary_value_t** chain);
    public var get_pemencoded_issuer_chain: CFunc<(self: CPointer<_cef_x509certificate_t>, chainCount: UIntNative, chain: CPointer<CPointer<_cef_binary_value_t>>) -> Unit> = CFunc<(CPointer<_cef_x509certificate_t>,
            UIntNative, CPointer<CPointer<_cef_binary_value_t>>) -> Unit>(CPointer<Int8>())
}

public type cef_x509certificate_t = _cef_x509certificate_t
