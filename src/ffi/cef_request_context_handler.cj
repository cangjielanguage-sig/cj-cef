package cef.ffi

///
/// Implement this structure to provide handler implementations. The handler
/// instance will not be released until all objects related to the context have
/// been destroyed.
@C
public struct _cef_request_context_handler_t {
    ///
    /// Base structure.
    ///  cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Called on the browser process UI thread immediately after the request
    /// context has been initialized.
    ///
    //   void(CEF_CALLBACK* on_request_context_initialized)(
    //       struct _cef_request_context_handler_t* self,
    //       struct _cef_request_context_t* request_context);
    public var on_request_context_initialized: CFunc<(self: CPointer<_cef_request_context_handler_t>, request_context: CPointer<_cef_request_context_t>) -> Unit> = CFunc<(self: CPointer<_cef_request_context_handler_t>,
            request_context: CPointer<_cef_request_context_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Called on the browser process IO thread before a resource request is
    /// initiated. The |browser| and |frame| values represent the source of the
    /// request, and may be NULL for requests originating from service workers or
    /// cef_urlrequest_t. |request| represents the request contents and cannot be
    /// modified in this callback. |is_navigation| will be true (1) if the
    /// resource request is a navigation. |is_download| will be true (1) if the
    /// resource request is a download. |request_initiator| is the origin (scheme
    /// + domain) of the page that initiated the request. Set
    /// |disable_default_handling| to true (1) to disable default handling of the
    /// request, in which case it will need to be handled via
    /// cef_resource_request_handler_t::GetResourceHandler or it will be canceled.
    /// To allow the resource load to proceed with default handling return NULL.
    /// To specify a handler for the resource return a
    /// cef_resource_request_handler_t object. This function will not be called if
    /// the client associated with |browser| returns a non-NULL value from
    /// cef_request_handler_t::GetResourceRequestHandler for the same request
    /// (identified by cef_request_t::GetIdentifier).
    ///
    //   struct _cef_resource_request_handler_t*(
    //       CEF_CALLBACK* get_resource_request_handler)(
    //       struct _cef_request_context_handler_t* self,
    //       struct _cef_browser_t* browser,
    //       struct _cef_frame_t* frame,
    //       struct _cef_request_t* request,
    //       int is_navigation,
    //       int is_download,
    //       const cef_string_t* request_initiator,
    //       int* disable_default_handling);
    public var get_resource_request_handler: CFunc<(self: CPointer<_cef_request_context_handler_t>, browser: CPointer<_cef_browser_t>,
        frame: CPointer<_cef_frame_t>, request: CPointer<_cef_request_t>, is_navigation: Int32, is_download: Int32,
        request_initiator: CPointer<cef_string_t>, disable_default_handling: CPointer<Int32>) -> CPointer<_cef_resource_request_handler_t>> = CFunc<(self: CPointer<_cef_request_context_handler_t>,
            browser: CPointer<_cef_browser_t>, frame: CPointer<_cef_frame_t>, request: CPointer<_cef_request_t>,
            is_navigation: Int32, is_download: Int32, request_initiator: CPointer<cef_string_t>, disable_default_handling: CPointer<Int32>) -> CPointer<_cef_resource_request_handler_t>>(
        CPointer<Int8>())
}

public type cef_request_context_handler_t = _cef_request_context_handler_t
