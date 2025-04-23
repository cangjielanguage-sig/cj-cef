package cef.ffi
///
/// Implement this structure to handle events related to browser requests. The
/// functions of this structure will be called on the IO thread unless otherwise
/// indicated.
@C
public struct _cef_resource_request_handler_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Called on the IO thread before a resource request is loaded. The |browser|
    /// and |frame| values represent the source of the request, and may be NULL
    /// for requests originating from service workers or cef_urlrequest_t. To
    /// optionally filter cookies for the request return a
    /// cef_cookie_access_filter_t object. The |request| object cannot not be
    /// modified in this callback.
    ///
    //   struct _cef_cookie_access_filter_t*(CEF_CALLBACK* get_cookie_access_filter)(
    //       struct _cef_resource_request_handler_t* self,
    //       struct _cef_browser_t* browser,
    //       struct _cef_frame_t* frame,
    //       struct _cef_request_t* request);
    public var get_cookie_access_filter: CFunc<(self: CPointer<_cef_resource_request_handler_t>, browser: CPointer<cef_browser_t>,
        frame: CPointer<cef_frame_t>, request: CPointer<_cef_request_t>) -> CPointer<_cef_cookie_access_filter_t>> = CFunc<(CPointer<_cef_resource_request_handler_t>,
            CPointer<cef_browser_t>, CPointer<cef_frame_t>, CPointer<_cef_request_t>) -> CPointer<_cef_cookie_access_filter_t>>(
        CPointer<Int8>())
    ///
    /// Called on the IO thread before a resource request is loaded. The |browser|
    /// and |frame| values represent the source of the request, and may be NULL
    /// for requests originating from service workers or cef_urlrequest_t. To
    /// redirect or change the resource load optionally modify |request|.
    /// Modification of the request URL will be treated as a redirect. Return
    /// RV_CONTINUE to continue the request immediately. Return RV_CONTINUE_ASYNC
    /// and call cef_callback_t functions at a later time to continue or cancel
    /// the request asynchronously. Return RV_CANCEL to cancel the request
    /// immediately.
    ///
    //   cef_return_value_t(CEF_CALLBACK* on_before_resource_load)(
    //       struct _cef_resource_request_handler_t* self,
    //       struct _cef_browser_t* browser,
    //       struct _cef_frame_t* frame,
    //       struct _cef_request_t* request,
    //       struct _cef_callback_t* callback);
    public var on_before_resource_load: CFunc<(self: CPointer<_cef_resource_request_handler_t>, browser: CPointer<cef_browser_t>,
        frame: CPointer<cef_frame_t>, request: CPointer<_cef_request_t>, callback: CPointer<_cef_callback_t>) -> cef_return_value_t> = CFunc<(CPointer<_cef_resource_request_handler_t>,
            CPointer<cef_browser_t>, CPointer<cef_frame_t>, CPointer<_cef_request_t>, CPointer<_cef_callback_t>) -> cef_return_value_t>(
        CPointer<Int8>())
    ///
    /// Called on the IO thread before a resource is loaded. The |browser| and
    /// |frame| values represent the source of the request, and may be NULL for
    /// requests originating from service workers or cef_urlrequest_t. To allow
    /// the resource to load using the default network loader return NULL. To
    /// specify a handler for the resource return a cef_resource_handler_t object.
    /// The |request| object cannot not be modified in this callback.
    ///
    //   struct _cef_resource_handler_t*(CEF_CALLBACK* get_resource_handler)(
    //       struct _cef_resource_request_handler_t* self,
    //       struct _cef_browser_t* browser,
    //       struct _cef_frame_t* frame,
    //       struct _cef_request_t* request);
    public var get_resource_handler: CFunc<(self: CPointer<_cef_resource_request_handler_t>, browser: CPointer<cef_browser_t>,
        frame: CPointer<cef_frame_t>, request: CPointer<_cef_request_t>) -> CPointer<_cef_resource_handler_t>> = CFunc<(CPointer<_cef_resource_request_handler_t>,
            CPointer<cef_browser_t>, CPointer<cef_frame_t>, CPointer<_cef_request_t>) -> CPointer<_cef_resource_handler_t>>(
        CPointer<Int8>())
    ///
    /// Called on the IO thread when a resource load is redirected. The |browser|
    /// and |frame| values represent the source of the request, and may be NULL
    /// for requests originating from service workers or cef_urlrequest_t. The
    /// |request| parameter will contain the old URL and other request-related
    /// information. The |response| parameter will contain the response that
    /// resulted in the redirect. The |new_url| parameter will contain the new URL
    /// and can be changed if desired. The |request| and |response| objects cannot
    /// be modified in this callback.
    ///
    //   void(CEF_CALLBACK* on_resource_redirect)(
    //       struct _cef_resource_request_handler_t* self,
    //       struct _cef_browser_t* browser,
    //       struct _cef_frame_t* frame,
    //       struct _cef_request_t* request,
    //       struct _cef_response_t* response,
    //       cef_string_t* new_url);
    public var on_resource_redirect: CFunc<(self: CPointer<_cef_resource_request_handler_t>, browser: CPointer<cef_browser_t>,
        frame: CPointer<cef_frame_t>, request: CPointer<_cef_request_t>, response: CPointer<_cef_response_t>, new_url: CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_resource_request_handler_t>,
            CPointer<cef_browser_t>, CPointer<cef_frame_t>, CPointer<_cef_request_t>, CPointer<_cef_response_t>, CPointer<cef_string_t>) -> Unit>(
        CPointer<Int8>())

    ///
    /// Called on the IO thread when a resource response is received. The
    /// |browser| and |frame| values represent the source of the request, and may
    /// be NULL for requests originating from service workers or cef_urlrequest_t.
    /// To allow the resource load to proceed without modification return false
    /// (0). To redirect or retry the resource load optionally modify |request|
    /// and return true (1). Modification of the request URL will be treated as a
    /// redirect. Requests handled using the default network loader cannot be
    /// redirected in this callback. The |response| object cannot be modified in
    /// this callback.
    ///
    /// WARNING: Redirecting using this function is deprecated. Use
    /// OnBeforeResourceLoad or GetResourceHandler to perform redirects.
    ///
    //   int(CEF_CALLBACK* on_resource_response)(
    //       struct _cef_resource_request_handler_t* self,
    //       struct _cef_browser_t* browser,
    //       struct _cef_frame_t* frame,
    //       struct _cef_request_t* request,
    //       struct _cef_response_t* response);
    public var on_resource_response: CFunc<(self: CPointer<_cef_resource_request_handler_t>, browser: CPointer<cef_browser_t>,
        frame: CPointer<cef_frame_t>, request: CPointer<_cef_request_t>, response: CPointer<_cef_response_t>) -> Int32> = CFunc<(CPointer<_cef_resource_request_handler_t>,
            CPointer<cef_browser_t>, CPointer<cef_frame_t>, CPointer<_cef_request_t>, CPointer<_cef_response_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Called on the IO thread to optionally filter resource response content.
    /// The |browser| and |frame| values represent the source of the request, and
    /// may be NULL for requests originating from service workers or
    /// cef_urlrequest_t. |request| and |response| represent the request and
    /// response respectively and cannot be modified in this callback.
    ///
    //   struct _cef_response_filter_t*(CEF_CALLBACK* get_resource_response_filter)(
    //       struct _cef_resource_request_handler_t* self,
    //       struct _cef_browser_t* browser,
    //       struct _cef_frame_t* frame,
    //       struct _cef_request_t* request,
    //       struct _cef_response_t* response);
    public var get_resource_response_filter: CFunc<(self: CPointer<_cef_resource_request_handler_t>, browser: CPointer<cef_browser_t>,
        frame: CPointer<cef_frame_t>, request: CPointer<_cef_request_t>, response: CPointer<_cef_response_t>) -> CPointer<_cef_response_filter_t>> = CFunc<(CPointer<_cef_resource_request_handler_t>,
            CPointer<cef_browser_t>, CPointer<cef_frame_t>, CPointer<_cef_request_t>, CPointer<_cef_response_t>) -> CPointer<_cef_response_filter_t>>(
        CPointer<Int8>())
    ///
    /// Called on the IO thread when a resource load has completed. The |browser|
    /// and |frame| values represent the source of the request, and may be NULL
    /// for requests originating from service workers or cef_urlrequest_t.
    /// |request| and |response| represent the request and response respectively
    /// and cannot be modified in this callback. |status| indicates the load
    /// completion status. |received_content_length| is the number of response
    /// bytes actually read. This function will be called for all requests,
    /// including requests that are aborted due to CEF shutdown or destruction of
    /// the associated browser. In cases where the associated browser is destroyed
    /// this callback may arrive after the cef_life_span_handler_t::OnBeforeClose
    /// callback for that browser. The cef_frame_t::IsValid function can be used
    /// to test for this situation, and care should be taken not to call |browser|
    /// or |frame| functions that modify state (like LoadURL, SendProcessMessage,
    /// etc.) if the frame is invalid.
    ///
    //   void(CEF_CALLBACK* on_resource_load_complete)(
    //       struct _cef_resource_request_handler_t* self,
    //       struct _cef_browser_t* browser,
    //       struct _cef_frame_t* frame,
    //       struct _cef_request_t* request,
    //       struct _cef_response_t* response,
    //       cef_urlrequest_status_t status,
    //       int64_t received_content_length);
    public var on_resource_load_complete: CFunc<(self: CPointer<_cef_resource_request_handler_t>, browser: CPointer<cef_browser_t>,
        frame: CPointer<cef_frame_t>, request: CPointer<_cef_request_t>, response: CPointer<_cef_response_t>, status: cef_urlrequest_status_t,
        received_content_length: Int64) -> Unit> = CFunc<(CPointer<_cef_resource_request_handler_t>, CPointer<cef_browser_t>,
            CPointer<cef_frame_t>, CPointer<_cef_request_t>, CPointer<_cef_response_t>, cef_urlrequest_status_t, Int64) -> Unit>(
        CPointer<Int8>())
    ///
    /// Called on the IO thread to handle requests for URLs with an unknown
    /// protocol component. The |browser| and |frame| values represent the source
    /// of the request, and may be NULL for requests originating from service
    /// workers or cef_urlrequest_t. |request| cannot be modified in this
    /// callback. Set |allow_os_execution| to true (1) to attempt execution via
    /// the registered OS protocol handler, if any. SECURITY WARNING: YOU SHOULD
    /// USE THIS METHOD TO ENFORCE RESTRICTIONS BASED ON SCHEME, HOST OR OTHER URL
    /// ANALYSIS BEFORE ALLOWING OS EXECUTION.
    ///
    //   void(CEF_CALLBACK* on_protocol_execution)(
    //       struct _cef_resource_request_handler_t* self,
    //       struct _cef_browser_t* browser,
    //       struct _cef_frame_t* frame,
    //       struct _cef_request_t* request,
    //       int* allow_os_execution);
    public var on_protocol_execution: CFunc<(self: CPointer<_cef_resource_request_handler_t>, browser: CPointer<cef_browser_t>,
        frame: CPointer<cef_frame_t>, request: CPointer<_cef_request_t>, allow_os_execution: CPointer<Int32>) -> Unit> = CFunc<(CPointer<_cef_resource_request_handler_t>,
            CPointer<cef_browser_t>, CPointer<cef_frame_t>, CPointer<_cef_request_t>, CPointer<Int32>) -> Unit>(
        CPointer<Int8>())
}

public type cef_resource_request_handler_t = _cef_resource_request_handler_t

///
/// Implement this structure to filter cookies that may be sent or received from
/// resource requests. The functions of this structure will be called on the IO
/// thread unless otherwise indicated.
@C
public struct _cef_cookie_access_filter_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Called on the IO thread before a resource request is sent. The |browser|
    /// and |frame| values represent the source of the request, and may be NULL
    /// for requests originating from service workers or cef_urlrequest_t.
    /// |request| cannot be modified in this callback. Return true (1) if the
    /// specified cookie can be sent with the request or false (0) otherwise.
    ///
    //   int(CEF_CALLBACK* can_send_cookie)(struct _cef_cookie_access_filter_t* self,
    //                                      struct _cef_browser_t* browser,
    //                                      struct _cef_frame_t* frame,
    //                                      struct _cef_request_t* request,
    //                                      const struct _cef_cookie_t* cookie);
    public var can_send_cookie: CFunc<(self: CPointer<_cef_cookie_access_filter_t>, browser: CPointer<cef_browser_t>,
        frame: CPointer<cef_frame_t>, request: CPointer<_cef_request_t>, cookie: CPointer<_cef_cookie_t>) -> Int32> = CFunc<(CPointer<_cef_cookie_access_filter_t>,
            CPointer<cef_browser_t>, CPointer<cef_frame_t>, CPointer<_cef_request_t>, CPointer<_cef_cookie_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Called on the IO thread after a resource response is received. The
    /// |browser| and |frame| values represent the source of the request, and may
    /// be NULL for requests originating from service workers or cef_urlrequest_t.
    /// |request| cannot be modified in this callback. Return true (1) if the
    /// specified cookie returned with the response can be saved or false (0)
    /// otherwise.
    ///
    //   int(CEF_CALLBACK* can_save_cookie)(struct _cef_cookie_access_filter_t* self,
    //                                      struct _cef_browser_t* browser,
    //                                      struct _cef_frame_t* frame,
    //                                      struct _cef_request_t* request,
    //                                      struct _cef_response_t* response,
    //                                      const struct _cef_cookie_t* cookie);
    public var can_save_cookie: CFunc<(self: CPointer<_cef_cookie_access_filter_t>, browser: CPointer<cef_browser_t>,
        frame: CPointer<cef_frame_t>, request: CPointer<_cef_request_t>, response: CPointer<_cef_response_t>, cookie: CPointer<_cef_cookie_t>) -> Int32> = CFunc<(CPointer<_cef_cookie_access_filter_t>,
            CPointer<cef_browser_t>, CPointer<cef_frame_t>, CPointer<_cef_request_t>, CPointer<_cef_response_t>, CPointer<_cef_cookie_t>) -> Int32>(
        CPointer<Int8>())
}

public type cef_cookie_access_filter_t = _cef_cookie_access_filter_t
