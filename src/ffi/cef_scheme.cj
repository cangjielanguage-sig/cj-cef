package cef.ffi

///
/// Structure that manages custom scheme registrations.
@C
public struct _cef_scheme_registrar_t {
    /// Base structure.
    // cef_base_scoped_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    /// Register a custom scheme. This function should not be called for the
    /// built-in HTTP, HTTPS, FILE, FTP, ABOUT and DATA schemes.
    ///
    /// See cef_scheme_options_t for possible values for |options|.
    ///
    /// This function may be called on any thread. It should only be called once
    /// per unique |scheme_name| value. If |scheme_name| is already registered or
    /// if an error occurs this function will return false (0).
    ///int(CEF_CALLBACK* add_custom_scheme)(struct _cef_scheme_registrar_t* self,const cef_string_t* scheme_name,int options);
    public var add_custom_scheme: CFunc<(self: CPointer<_cef_scheme_registrar_t>, scheme_name: CPointer<cef_string_t>,
        options: Int32) -> Unit> = CFunc<(CPointer<_cef_scheme_registrar_t>, CPointer<cef_string_t>, Int32) -> Unit>(
        CPointer<Int8>())
}

public type cef_scheme_registrar_t = _cef_scheme_registrar_t

/// Structure that creates cef_resource_handler_t instances for handling scheme
/// requests. The functions of this structure will always be called on the IO
/// thread.
@C
public struct _cef_scheme_handler_factory_t {
    ///
    /// Base structure.
    ///cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Return a new resource handler instance to handle the request or an NULL
    /// reference to allow default handling of the request. |browser| and |frame|
    /// will be the browser window and frame respectively that originated the
    /// request or NULL if the request did not originate from a browser window
    /// (for example, if the request came from cef_urlrequest_t). The |request|
    /// object passed to this function cannot be modified.
    ///
    //   struct _cef_resource_handler_t*(CEF_CALLBACK* create)(
    //       struct _cef_scheme_handler_factory_t* self,
    //       struct _cef_browser_t* browser,
    //       struct _cef_frame_t* frame,
    //       const cef_string_t* scheme_name,
    //       struct _cef_request_t* request);
    public var create: CFunc<(self: CPointer<_cef_scheme_handler_factory_t>, browser: CPointer<cef_browser_t>, frame: CPointer<cef_frame_t>,
        scheme_name: CPointer<cef_string_t>, request: CPointer<cef_request_t>) -> CPointer<cef_resource_handler_t>> = CFunc<(CPointer<_cef_scheme_handler_factory_t>,
            CPointer<cef_browser_t>, CPointer<cef_frame_t>, CPointer<cef_string_t>, CPointer<cef_request_t>) -> CPointer<cef_resource_handler_t>>(
        CPointer<Int8>())
}

public type cef_scheme_handler_factory_t = _cef_scheme_handler_factory_t

///
/// Register a scheme handler factory with the global request context. An NULL
/// |domain_name| value for a standard scheme will cause the factory to match
/// all domain names. The |domain_name| value will be ignored for non-standard
/// schemes. If |scheme_name| is a built-in scheme and no handler is returned by
/// |factory| then the built-in scheme handler factory will be called. If
/// |scheme_name| is a custom scheme then you must also implement the
/// cef_app_t::on_register_custom_schemes() function in all processes. This
/// function may be called multiple times to change or remove the factory that
/// matches the specified |scheme_name| and optional |domain_name|. Returns
/// false (0) if an error occurs. This function may be called on any thread in
/// the browser process. Using this function is equivalent to calling cef_reques
/// t_context_t::cef_request_context_get_global_context()-
/// >register_scheme_handler_factory().
///
// CEF_EXPORT int cef_register_scheme_handler_factory(
//     const cef_string_t* scheme_name,
//     const cef_string_t* domain_name,
//     cef_scheme_handler_factory_t* factory);

///
/// Clear all scheme handler factories registered with the global request
/// context. Returns false (0) on error. This function may be called on any
/// thread in the browser process. Using this function is equivalent to calling
/// cef_request_context_t::cef_request_context_get_global_context()-
/// >clear_scheme_handler_factories().
///
// CEF_EXPORT int cef_clear_scheme_handler_factories(void);
