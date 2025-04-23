package cef.ffi

///
/// Structure used to represent an entry in navigation history.
@C
public struct _cef_navigation_entry_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Returns true (1) if this object is valid. Do not call any other functions
    /// if this function returns false (0).
    /// int(CEF_CALLBACK* is_valid)(struct _cef_navigation_entry_t* self);
    public var is_valid: CFunc<(self: CPointer<_cef_navigation_entry_t>) -> Int32> = CFunc<(CPointer<_cef_navigation_entry_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns the actual URL of the page. For some pages this may be data: URL
    /// or similar. Use get_display_url() to return a display-friendly version.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    //   cef_string_userfree_t(CEF_CALLBACK* get_url)(struct _cef_navigation_entry_t* self);
    public var get_url: CFunc<(self: CPointer<_cef_navigation_entry_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_navigation_entry_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns a display-friendly version of the URL.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    //   cef_string_userfree_t(CEF_CALLBACK* get_display_url)( struct _cef_navigation_entry_t* self);
    public var get_display_url: CFunc<(self: CPointer<_cef_navigation_entry_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_navigation_entry_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns the original URL that was entered by the user before any
    /// redirects.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    //   cef_string_userfree_t(CEF_CALLBACK* get_original_url)(struct _cef_navigation_entry_t* self);
    public var get_original_url: CFunc<(self: CPointer<_cef_navigation_entry_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_navigation_entry_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns the title set by the page. This value may be NULL.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_title)(struct _cef_navigation_entry_t* self);
    public var get_title: CFunc<(self: CPointer<_cef_navigation_entry_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_navigation_entry_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns the transition type which indicates what the user did to move to
    /// this page from the previous page.
    ///
    //   cef_transition_type_t(CEF_CALLBACK* get_transition_type)( struct _cef_navigation_entry_t* self);
    public var get_transition_type: CFunc<(self: CPointer<_cef_navigation_entry_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_navigation_entry_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if this navigation includes post data.
    ///
    //   int(CEF_CALLBACK* has_post_data)(struct _cef_navigation_entry_t* self);
    public var has_post_data: CFunc<(self: CPointer<_cef_navigation_entry_t>) -> Int32> = CFunc<(CPointer<_cef_navigation_entry_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns the time for the last known successful navigation completion. A
    /// navigation may be completed more than once if the page is reloaded. May be
    /// 0 if the navigation has not yet completed.
    ///cef_basetime_t(CEF_CALLBACK* get_completion_time)(struct _cef_navigation_entry_t* self);
    public var get_completion_time: CFunc<(self: CPointer<_cef_navigation_entry_t>) -> cef_basetime_t> = CFunc<(CPointer<_cef_navigation_entry_t>) -> cef_basetime_t>(
        CPointer<Int8>())
    ///
    /// Returns the HTTP status code for the last known successful navigation
    /// response. May be 0 if the response has not yet been received or if the
    /// navigation has not yet completed.
    ///int(CEF_CALLBACK* get_http_status_code)(struct _cef_navigation_entry_t* self);
    public var get_http_status_code: CFunc<(self: CPointer<_cef_navigation_entry_t>) -> Int32> = CFunc<(CPointer<_cef_navigation_entry_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns the SSL information for this navigation entry.
    //   struct _cef_sslstatus_t*(CEF_CALLBACK* get_sslstatus)(
    //       struct _cef_navigation_entry_t* self);
    public var get_sslstatus: CFunc<(self: CPointer<_cef_navigation_entry_t>) -> CPointer<_cef_sslstatus_t>> = CFunc<(CPointer<_cef_navigation_entry_t>) -> CPointer<_cef_sslstatus_t>>(
        CPointer<Int8>())
}

public type cef_navigation_entry_t = _cef_navigation_entry_t
