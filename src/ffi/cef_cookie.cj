package cef.ffi
///
/// Structure used for managing cookies. The functions of this structure may be
/// called on any thread unless otherwise indicated.
@C
public struct _cef_cookie_manager_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Visit all cookies on the UI thread. The returned cookies are ordered by
    /// longest path, then by earliest creation date. Returns false (0) if cookies
    /// cannot be accessed.
    /// int(CEF_CALLBACK* visit_all_cookies)(struct _cef_cookie_manager_t* self,struct _cef_cookie_visitor_t* visitor);
    public var visit_all_cookies: CFunc<(self: CPointer<_cef_cookie_manager_t>, visitor: CPointer<_cef_cookie_visitor_t>) -> Int32> = CFunc<(CPointer<_cef_cookie_manager_t>,
            CPointer<_cef_cookie_visitor_t>) -> Int32>(CPointer<Int8>())
    ///
    /// Visit a subset of cookies on the UI thread. The results are filtered by
    /// the given url scheme, host, domain and path. If |includeHttpOnly| is true
    /// (1) HTTP-only cookies will also be included in the results. The returned
    /// cookies are ordered by longest path, then by earliest creation date.
    /// Returns false (0) if cookies cannot be accessed.
    ///
    // int(CEF_CALLBACK* visit_url_cookies)(struct _cef_cookie_manager_t* self,
    //                                      const cef_string_t* url,
    //                                      int includeHttpOnly,
    //                                      struct _cef_cookie_visitor_t* visitor);
    public var visit_url_cookies: CFunc<(self: CPointer<_cef_cookie_manager_t>, url: CPointer<cef_string_t>,
        includeHttpOnly: Int32, visitor: CPointer<_cef_cookie_visitor_t>) -> Int32> = CFunc<(CPointer<_cef_cookie_manager_t>,
            CPointer<cef_string_t>, Int32, CPointer<_cef_cookie_visitor_t>) -> Int32>(CPointer<Int8>())
    ///
    /// Sets a cookie given a valid URL and explicit user-provided cookie
    /// attributes. This function expects each attribute to be well-formed. It
    /// will check for disallowed characters (e.g. the ';' character is disallowed
    /// within the cookie value attribute) and fail without setting the cookie if
    /// such characters are found. If |callback| is non-NULL it will be executed
    /// asnychronously on the UI thread after the cookie has been set. Returns
    /// false (0) if an invalid URL is specified or if cookies cannot be accessed.
    ///
    // int(CEF_CALLBACK* set_cookie)(struct _cef_cookie_manager_t* self,
    //                               const cef_string_t* url,
    //                               const struct _cef_cookie_t* cookie,
    //                               struct _cef_set_cookie_callback_t* callback);
    public var set_cookie: CFunc<(self: CPointer<_cef_cookie_manager_t>, url: CPointer<cef_string_t>, cookie: CPointer<_cef_cookie_t>,
        callback: CPointer<_cef_set_cookie_callback_t>) -> Int32> = CFunc<(CPointer<_cef_cookie_manager_t>, CPointer<cef_string_t>,
            CPointer<_cef_cookie_t>, CPointer<_cef_set_cookie_callback_t>) -> Int32>(CPointer<Int8>())

    ///
    /// Delete all cookies that match the specified parameters. If both |url| and
    /// |cookie_name| values are specified all host and domain cookies matching
    /// both will be deleted. If only |url| is specified all host cookies (but not
    /// domain cookies) irrespective of path will be deleted. If |url| is NULL all
    /// cookies for all hosts and domains will be deleted. If |callback| is non-
    /// NULL it will be executed asnychronously on the UI thread after the cookies
    /// have been deleted. Returns false (0) if a non-NULL invalid URL is
    /// specified or if cookies cannot be accessed. Cookies can alternately be
    /// deleted using the Visit*Cookies() functions.
    ///
    // int(CEF_CALLBACK* delete_cookies)(
    //     struct _cef_cookie_manager_t* self,
    //     const cef_string_t* url,
    //     const cef_string_t* cookie_name,
    //     struct _cef_delete_cookies_callback_t* callback);
    public var delete_cookies: CFunc<(self: CPointer<_cef_cookie_manager_t>, url: CPointer<cef_string_t>, cookie_name: CPointer<cef_string_t>,
        callback: CPointer<_cef_delete_cookies_callback_t>) -> Int32> = CFunc<(CPointer<_cef_cookie_manager_t>, CPointer<cef_string_t>,
            CPointer<cef_string_t>, CPointer<_cef_delete_cookies_callback_t>) -> Int32>(CPointer<Int8>())

    ///
    /// Flush the backing store (if any) to disk. If |callback| is non-NULL it
    /// will be executed asnychronously on the UI thread after the flush is
    /// complete. Returns false (0) if cookies cannot be accessed.
    ///
    // int(CEF_CALLBACK* flush_store)(struct _cef_cookie_manager_t* self,
    //                                struct _cef_completion_callback_t* callback);
    public var flush_store: CFunc<(self: CPointer<_cef_cookie_manager_t>, callback: CPointer<_cef_completion_callback_t>) -> Int32> = CFunc<(CPointer<_cef_cookie_manager_t>,
            CPointer<_cef_completion_callback_t>) -> Int32>(CPointer<Int8>())
}

public type cef_cookie_manager_t = _cef_cookie_manager_t

///
/// Returns the global cookie manager. By default data will be stored at
/// cef_settings_t.cache_path if specified or in memory otherwise. If |callback|
/// is non-NULL it will be executed asnychronously on the UI thread after the
/// manager's storage has been initialized. Using this function is equivalent to
/// calling cef_request_context_t::cef_request_context_get_global_context()-
/// >GetDefaultCookieManager().
///
// CEF_EXPORT cef_cookie_manager_t* cef_cookie_manager_get_global_manager(
//     struct _cef_completion_callback_t* callback);

///
/// Structure to implement for visiting cookie values. The functions of this
/// structure will always be called on the UI thread.
@C
public struct _cef_cookie_visitor_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Method that will be called once for each cookie. |count| is the 0-based
    /// index for the current cookie. |total| is the total number of cookies. Set
    /// |deleteCookie| to true (1) to delete the cookie currently being visited.
    /// Return false (0) to stop visiting cookies. This function may never be
    /// called if no cookies are found.
    ///
    // int(CEF_CALLBACK* visit)(struct _cef_cookie_visitor_t* self,
    //                          const struct _cef_cookie_t* cookie,
    //                          int count,
    //                          int total,
    //                          int* deleteCookie);
    public var visit: CFunc<(self: CPointer<_cef_cookie_visitor_t>, cookie: CPointer<_cef_cookie_t>, count: Int32,
        total: Int32, deleteCookie: CPointer<Int32>) -> Int32> = CFunc<(CPointer<_cef_cookie_visitor_t>, CPointer<_cef_cookie_t>,
            Int32, Int32, CPointer<Int32>) -> Int32>(CPointer<Int8>())
}

public type cef_cookie_visitor_t = _cef_cookie_visitor_t

///
/// Structure to implement to be notified of asynchronous completion via
/// cef_cookie_manager_t::set_cookie().
@C
public struct _cef_set_cookie_callback_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Method that will be called upon completion. |success| will be true (1) if
    /// the cookie was set successfully.
    /// void(CEF_CALLBACK* on_complete)(struct _cef_set_cookie_callback_t* self, int success);
    public var on_complete: CFunc<(self: CPointer<_cef_set_cookie_callback_t>, success: Int32) -> Unit> = CFunc<(CPointer<_cef_set_cookie_callback_t>,
            Int32) -> Unit>(CPointer<Int8>())
}

public type cef_set_cookie_callback_t = _cef_set_cookie_callback_t

///
/// Structure to implement to be notified of asynchronous completion via
/// cef_cookie_manager_t::delete_cookies().
@C
public struct _cef_delete_cookies_callback_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Method that will be called upon completion. |num_deleted| will be the
    /// number of cookies that were deleted.
    ///void(CEF_CALLBACK* on_complete)(struct _cef_delete_cookies_callback_t* self, int num_deleted);
    public var on_complete: CFunc<(self: CPointer<_cef_delete_cookies_callback_t>, num_deleted: Int32) -> Unit> = CFunc<(CPointer<_cef_delete_cookies_callback_t>,
            Int32) -> Unit>(CPointer<Int8>())
}

public type cef_delete_cookies_callback_t = _cef_delete_cookies_callback_t
