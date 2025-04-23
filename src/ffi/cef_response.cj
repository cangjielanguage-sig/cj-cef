package cef.ffi

///
/// Structure used to represent a web response. The functions of this structure
/// may be called on any thread.
@C
public struct _cef_response_t {
    ///
    /// Base structure.
    ///cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Returns true (1) if this object is read-only.
    /// int(CEF_CALLBACK* is_read_only)(struct _cef_response_t* self);
    public var is_read_only: CFunc<(self: CPointer<_cef_response_t>) -> Int32> = CFunc<(CPointer<_cef_response_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Get the response error code. Returns ERR_NONE if there was no error.
    /// cef_errorcode_t(CEF_CALLBACK* get_error)(struct _cef_response_t* self);
    public var get_error: CFunc<(self: CPointer<_cef_response_t>) -> cef_errorcode_t> = CFunc<(CPointer<_cef_response_t>) -> cef_errorcode_t>(
        CPointer<Int8>())
    ///
    /// Set the response error code. This can be used by custom scheme handlers to
    /// return errors during initial request processing.
    /// void(CEF_CALLBACK* set_error)(struct _cef_response_t* self, cef_errorcode_t error);
    public var set_error: CFunc<(self: CPointer<_cef_response_t>, error: cef_errorcode_t) -> Unit> = CFunc<(CPointer<_cef_response_t>,
            cef_errorcode_t) -> Unit>(CPointer<Int8>())
    ///
    /// Get the response status code.
    /// int(CEF_CALLBACK* get_status)(struct _cef_response_t* self);
    public var get_status: CFunc<(self: CPointer<_cef_response_t>) -> Int32> = CFunc<(CPointer<_cef_response_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Set the response status code.
    /// void(CEF_CALLBACK* set_status)(struct _cef_response_t* self, int status);
    public var set_status: CFunc<(self: CPointer<_cef_response_t>, status: Int32) -> Unit> = CFunc<(CPointer<_cef_response_t>,
            Int32) -> Unit>(CPointer<Int8>())
    ///
    /// Get the response status text.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    //cef_string_userfree_t(CEF_CALLBACK* get_status_text)( struct _cef_response_t* self);
    public var get_status_text: CFunc<(self: CPointer<_cef_response_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_response_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Set the response status text.
    ///void(CEF_CALLBACK* set_status_text)(struct _cef_response_t* self, const cef_string_t* statusText);
    public var set_status_text: CFunc<(self: CPointer<_cef_response_t>, statusText: CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_response_t>,
            CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Get the response mime type.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_mime_type)(struct _cef_response_t* self);
    public var get_mime_type: CFunc<(CPointer<_cef_response_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_response_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Set the response mime type.
    /// void(CEF_CALLBACK* set_mime_type)(struct _cef_response_t* self, const cef_string_t* mimeType);
    public var set_mime_type: CFunc<(self: CPointer<_cef_response_t>, mimeType: CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_response_t>,
            CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Get the response charset.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_charset)( struct _cef_response_t* self);
    public var get_charset: CFunc<(CPointer<_cef_response_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_response_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Set the response charset.
    /// void(CEF_CALLBACK* set_charset)(struct _cef_response_t* self, const cef_string_t* charset);
    public var set_charset: CFunc<(self: CPointer<_cef_response_t>, charset: CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_response_t>,
            CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
    /// Get the value for the specified response header field.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    //cef_string_userfree_t(CEF_CALLBACK* get_header_by_name)(struct _cef_response_t* self,const cef_string_t* name);
    public var get_header_by_name: CFunc<(self: CPointer<_cef_response_t>, name: CPointer<cef_string_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_response_t>,
            CPointer<cef_string_t>) -> cef_string_userfree_t>(CPointer<Int8>())
    ///
    /// Set the header |name| to |value|. If |overwrite| is true (1) any existing
    /// values will be replaced with the new value. If |overwrite| is false (0)
    /// any existing values will not be overwritten.
    ///
    //   void(CEF_CALLBACK* set_header_by_name)(struct _cef_response_t* self,
    //                                          const cef_string_t* name,
    //                                          const cef_string_t* value,
    //                                          int overwrite);
    public var set_header_by_name: CFunc<(self: CPointer<_cef_response_t>, name: CPointer<cef_string_t>, value: CPointer<cef_string_t>,
        overwrite: Int32) -> Unit> = CFunc<(CPointer<_cef_response_t>, CPointer<cef_string_t>, CPointer<cef_string_t>,
            Int32) -> Unit>(CPointer<Int8>())
    ///
    /// Get all response header fields.
    /// void(CEF_CALLBACK* get_header_map)(struct _cef_response_t* self, cef_string_multimap_t headerMap);
    public var get_header_map: CFunc<(self: CPointer<_cef_response_t>, headerMap: cef_string_multimap_t) -> Unit> = CFunc<(CPointer<_cef_response_t>,
            cef_string_multimap_t) -> Unit>(CPointer<Int8>())
    ///
    /// Set all response header fields.
    ///void(CEF_CALLBACK* set_header_map)(struct _cef_response_t* self, cef_string_multimap_t headerMap);
    public var set_header_map: CFunc<(self: CPointer<_cef_response_t>, headerMap: cef_string_multimap_t) -> Unit> = CFunc<(CPointer<_cef_response_t>,
            cef_string_multimap_t) -> Unit>(CPointer<Int8>())
    ///
    /// Get the resolved URL after redirects or changed as a result of HSTS.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_url)(struct _cef_response_t* self);
    public var get_url: CFunc<(CPointer<_cef_response_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_response_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Set the resolved URL after redirects or changed as a result of HSTS.
    /// void(CEF_CALLBACK* set_url)(struct _cef_response_t* self,  const cef_string_t* url);
    public var set_url: CFunc<(self: CPointer<_cef_response_t>, url: CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_response_t>,
            CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
}

public type cef_response_t = _cef_response_t

///
/// Create a new cef_response_t object.
///
// CEF_EXPORT cef_response_t* cef_response_create(void);
