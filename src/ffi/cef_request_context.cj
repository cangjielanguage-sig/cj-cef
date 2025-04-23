package cef.ffi

/// Callback structure for cef_request_context_t::ResolveHost.
@C
public struct _cef_resolve_callback_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Called on the UI thread after the ResolveHost request has completed.
    /// |result| will be the result code. |resolved_ips| will be the list of
    /// resolved IP addresses or NULL if the resolution failed.
    ///
    //   void(CEF_CALLBACK* on_resolve_completed)(struct _cef_resolve_callback_t* self,
    //                                            cef_errorcode_t result,
    //                                            cef_string_list_t resolved_ips);
    public var on_resolve_completed: CFunc<(self: CPointer<_cef_resolve_callback_t>, result: cef_errorcode_t,
        resolved_ips: cef_string_list_t) -> Unit> = CFunc<(CPointer<_cef_resolve_callback_t>, cef_errorcode_t,
            cef_string_list_t) -> Unit>(CPointer<Int8>())
}

public type cef_resolve_callback_t = _cef_resolve_callback_t

/// be hosted in the same render process depending on the process model. Browser
/// objects created indirectly via the JavaScript window.open function or
/// targeted links will share the same render process and the same request
/// context as the source browser. When running in single-process mode there is
/// only a single render process (the main process) and so all browsers created
/// in single-process mode will share the same request context. This will be the
/// first request context passed into a cef_browser_host_t static factory
/// function and all other request context objects will be ignored.
@C
public struct _cef_request_context_t {
    ///
    /// Base structure.
    ///cef_preference_manager_t base;
    public var base: cef_preference_manager_t = cef_preference_manager_t()
    ///
    /// Returns true (1) if this object is pointing to the same context as |that|
    /// object.
    /// int(CEF_CALLBACK* is_same)(struct _cef_request_context_t* self, struct _cef_request_context_t* other);
    public var is_same: CFunc<(self: CPointer<_cef_request_context_t>, other: CPointer<_cef_request_context_t>) -> Unit> = CFunc<(CPointer<_cef_request_context_t>,
            CPointer<_cef_request_context_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Returns true (1) if this object is sharing the same storage as |that|
    /// object.
    ///int(CEF_CALLBACK* is_sharing_with)(struct _cef_request_context_t* self, struct _cef_request_context_t* other);
    public var is_sharing_with: CFunc<(self: CPointer<_cef_request_context_t>, other: CPointer<_cef_request_context_t>) -> Unit> = CFunc<(CPointer<_cef_request_context_t>,
            CPointer<_cef_request_context_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Returns true (1) if this object is the global context. The global context
    /// is used by default when creating a browser or URL request with a NULL
    /// context argument.
    ///int(CEF_CALLBACK* is_global)(struct _cef_request_context_t* self);
    public var is_global: CFunc<(self: CPointer<_cef_request_context_t>) -> Unit> = CFunc<(CPointer<_cef_request_context_t>) -> Unit>(
        CPointer<Int8>())
    ///
    /// Returns the handler for this context if any.
    ///struct _cef_request_context_handler_t*(CEF_CALLBACK* get_handler)(struct _cef_request_context_t* self);
    public var get_handler: CFunc<(self: CPointer<_cef_request_context_t>) -> Unit> = CFunc<(CPointer<_cef_request_context_t>) -> Unit>(
        CPointer<Int8>())
    ///
    /// Returns the cache path for this object. If NULL an "incognito mode" in-
    /// memory cache is being used.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_cache_path)(struct _cef_request_context_t* self);
    public var get_cache_path: CFunc<(self: CPointer<_cef_request_context_t>) -> Unit> = CFunc<(CPointer<_cef_request_context_t>) -> Unit>(
        CPointer<Int8>())
    ///
    /// Returns the cookie manager for this object. If |callback| is non-NULL it
    /// will be executed asnychronously on the UI thread after the manager's
    /// storage has been initialized.
    ///
    //   struct _cef_cookie_manager_t*(CEF_CALLBACK* get_cookie_manager)(
    //       struct _cef_request_context_t* self,
    //       struct _cef_completion_callback_t* callback);
    public var get_cookie_manager: CFunc<(self: CPointer<_cef_request_context_t>, callback: CPointer<_cef_completion_callback_t>) -> CPointer<_cef_cookie_manager_t>> = CFunc<(CPointer<_cef_request_context_t>,
            CPointer<_cef_completion_callback_t>) -> CPointer<_cef_cookie_manager_t>>(CPointer<Int8>())
    ///
    /// Register a scheme handler factory for the specified |scheme_name| and
    /// optional |domain_name|. An NULL |domain_name| value for a standard scheme
    /// will cause the factory to match all domain names. The |domain_name| value
    /// will be ignored for non-standard schemes. If |scheme_name| is a built-in
    /// scheme and no handler is returned by |factory| then the built-in scheme
    /// handler factory will be called. If |scheme_name| is a custom scheme then
    /// you must also implement the cef_app_t::on_register_custom_schemes()
    /// function in all processes. This function may be called multiple times to
    /// change or remove the factory that matches the specified |scheme_name| and
    /// optional |domain_name|. Returns false (0) if an error occurs. This
    /// function may be called on any thread in the browser process.
    ///
    //   int(CEF_CALLBACK* register_scheme_handler_factory)(
    //       struct _cef_request_context_t* self,
    //       const cef_string_t* scheme_name,
    //       const cef_string_t* domain_name,
    //       struct _cef_scheme_handler_factory_t* factory);
    public var register_scheme_handler_factory: CFunc<(self: CPointer<_cef_request_context_t>, scheme_name: CPointer<cef_string_t>,
        domain_name: CPointer<cef_string_t>, factory: CPointer<_cef_scheme_handler_factory_t>) -> Int32> = CFunc<(CPointer<_cef_request_context_t>,
            CPointer<cef_string_t>, CPointer<cef_string_t>, CPointer<_cef_scheme_handler_factory_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Clear all registered scheme handler factories. Returns false (0) on error.
    /// This function may be called on any thread in the browser process.
    ///int(CEF_CALLBACK* clear_scheme_handler_factories)(struct _cef_request_context_t* self);
    public var clear_scheme_handler_factories: CFunc<(self: CPointer<_cef_request_context_t>) -> Int32> = CFunc<(CPointer<_cef_request_context_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Clears all certificate exceptions that were added as part of handling
    /// cef_request_handler_t::on_certificate_error(). If you call this it is
    /// recommended that you also call close_all_connections() or you risk not
    /// being prompted again for server certificates if you reconnect quickly. If
    /// |callback| is non-NULL it will be executed on the UI thread after
    /// completion.
    ///
    //   void(CEF_CALLBACK* clear_certificate_exceptions)(
    //       struct _cef_request_context_t* self,
    //       struct _cef_completion_callback_t* callback);
    public var clear_certificate_exceptions: CFunc<(self: CPointer<_cef_request_context_t>, callback: CPointer<_cef_completion_callback_t>) -> Unit> = CFunc<(CPointer<_cef_request_context_t>,
            CPointer<_cef_completion_callback_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Clears all HTTP authentication credentials that were added as part of
    /// handling GetAuthCredentials. If |callback| is non-NULL it will be executed
    /// on the UI thread after completion.
    ///
    //   void(CEF_CALLBACK* clear_http_auth_credentials)(
    //       struct _cef_request_context_t* self,
    //       struct _cef_completion_callback_t* callback);
    public var clear_http_auth_credentials: CFunc<(self: CPointer<_cef_request_context_t>, callback: CPointer<_cef_completion_callback_t>) -> Unit> = CFunc<(CPointer<_cef_request_context_t>,
            CPointer<_cef_completion_callback_t>) -> Unit>(CPointer<Int8>())

    ///
    /// Clears all active and idle connections that Chromium currently has. This
    /// is only recommended if you have released all other CEF objects but don't
    /// yet want to call cef_shutdown(). If |callback| is non-NULL it will be
    /// executed on the UI thread after completion.
    ///
    //   void(CEF_CALLBACK* close_all_connections)(
    //       struct _cef_request_context_t* self,
    //       struct _cef_completion_callback_t* callback);
    public var close_all_connections: CFunc<(self: CPointer<_cef_request_context_t>, callback: CPointer<_cef_completion_callback_t>) -> Unit> = CFunc<(CPointer<_cef_request_context_t>,
            CPointer<_cef_completion_callback_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Attempts to resolve |origin| to a list of associated IP addresses.
    /// |callback| will be executed on the UI thread after completion.
    ///
    //   void(CEF_CALLBACK* resolve_host)(struct _cef_request_context_t* self,
    //                                    const cef_string_t* origin,
    //                                    struct _cef_resolve_callback_t* callback);
    public var resolve_host: CFunc<(self: CPointer<_cef_request_context_t>, origin: CPointer<cef_string_t>, callback: CPointer<_cef_resolve_callback_t>) -> Unit> = CFunc<(CPointer<_cef_request_context_t>,
            CPointer<cef_string_t>, CPointer<_cef_resolve_callback_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Returns the MediaRouter object associated with this context.  If
    /// |callback| is non-NULL it will be executed asnychronously on the UI thread
    /// after the manager's context has been initialized.
    ///
    //   struct _cef_media_router_t*(CEF_CALLBACK* get_media_router)(
    //       struct _cef_request_context_t* self,
    //       struct _cef_completion_callback_t* callback);
    public var get_media_router: CFunc<(self: CPointer<_cef_request_context_t>, callback: CPointer<_cef_completion_callback_t>) -> CPointer<_cef_media_router_t>> = CFunc<(CPointer<_cef_request_context_t>,
            CPointer<_cef_completion_callback_t>) -> CPointer<_cef_media_router_t>>(CPointer<Int8>())
    ///
    /// Returns the current value for |content_type| that applies for the
    /// specified URLs. If both URLs are NULL the default value will be returned.
    /// Returns nullptr if no value is configured. Must be called on the browser
    /// process UI thread.
    ///
    // struct _cef_value_t*(CEF_CALLBACK* get_website_setting)(
    //     struct _cef_request_context_t* self,
    //     const cef_string_t* requesting_url,
    //     const cef_string_t* top_level_url,
    //     cef_content_setting_types_t content_type);
    public var get_website_setting: CFunc<(self: CPointer<_cef_request_context_t>, requesting_url: CPointer<cef_string_t>,
        top_level_url: CPointer<cef_string_t>, content_type: cef_content_setting_types_t) -> CPointer<_cef_value_t>> = CFunc<(CPointer<_cef_request_context_t>,
            CPointer<cef_string_t>, CPointer<cef_string_t>, cef_content_setting_types_t) -> CPointer<_cef_value_t>>(
        CPointer<Int8>())
    ///
    /// Sets the current value for |content_type| for the specified URLs in the
    /// default scope. If both URLs are NULL, and the context is not incognito,
    /// the default value will be set. Pass nullptr for |value| to remove the
    /// default value for this content type.
    ///
    /// WARNING: Incorrect usage of this function may cause instability or
    /// security issues in Chromium. Make sure that you first understand the
    /// potential impact of any changes to |content_type| by reviewing the related
    /// source code in Chromium. For example, if you plan to modify
    /// CEF_CONTENT_SETTING_TYPE_POPUPS, first review and understand the usage of
    /// ContentSettingsType::POPUPS in Chromium:
    /// https://source.chromium.org/search?q=ContentSettingsType::POPUPS
    ///
    // void(CEF_CALLBACK* set_website_setting)(
    //     struct _cef_request_context_t* self,
    //     const cef_string_t* requesting_url,
    //     const cef_string_t* top_level_url,
    //     cef_content_setting_types_t content_type,
    //     struct _cef_value_t* value);
    public var set_website_setting: CFunc<(self: CPointer<_cef_request_context_t>, requesting_url: CPointer<cef_string_t>,
        top_level_url: CPointer<cef_string_t>, content_type: cef_content_setting_types_t, value: CPointer<_cef_value_t>) -> Unit> = CFunc<(CPointer<_cef_request_context_t>,
            CPointer<cef_string_t>, CPointer<cef_string_t>, cef_content_setting_types_t, CPointer<_cef_value_t>) -> Unit>(
        CPointer<Int8>())
    ///
    /// Returns the current value for |content_type| that applies for the
    /// specified URLs. If both URLs are NULL the default value will be returned.
    /// Returns CEF_CONTENT_SETTING_VALUE_DEFAULT if no value is configured. Must
    /// be called on the browser process UI thread.
    ///
    // cef_content_setting_values_t(CEF_CALLBACK* get_content_setting)(
    //     struct _cef_request_context_t* self,
    //     const cef_string_t* requesting_url,
    //     const cef_string_t* top_level_url,
    //     cef_content_setting_types_t content_type);
    public var get_content_setting: CFunc<(self: CPointer<_cef_request_context_t>, requesting_url: CPointer<cef_string_t>,
        top_level_url: CPointer<cef_string_t>, content_type: cef_content_setting_types_t) -> cef_content_setting_values_t> = CFunc<(CPointer<_cef_request_context_t>,
            CPointer<cef_string_t>, CPointer<cef_string_t>, cef_content_setting_types_t) -> cef_content_setting_values_t>(
        CPointer<Int8>())
    ///
    /// Sets the current value for |content_type| for the specified URLs in the
    /// default scope. If both URLs are NULL, and the context is not incognito,
    /// the default value will be set. Pass CEF_CONTENT_SETTING_VALUE_DEFAULT for
    /// |value| to use the default value for this content type.
    ///
    /// WARNING: Incorrect usage of this function may cause instability or
    /// security issues in Chromium. Make sure that you first understand the
    /// potential impact of any changes to |content_type| by reviewing the related
    /// source code in Chromium. For example, if you plan to modify
    /// CEF_CONTENT_SETTING_TYPE_POPUPS, first review and understand the usage of
    /// ContentSettingsType::POPUPS in Chromium:
    /// https://source.chromium.org/search?q=ContentSettingsType::POPUPS
    ///
    // void(CEF_CALLBACK* set_content_setting)(
    //     struct _cef_request_context_t* self,
    //     const cef_string_t* requesting_url,
    //     const cef_string_t* top_level_url,
    //     cef_content_setting_types_t content_type,
    //     cef_content_setting_values_t value);
    public var set_content_setting: CFunc<(self: CPointer<_cef_request_context_t>, requesting_url: CPointer<cef_string_t>,
        top_level_url: CPointer<cef_string_t>, content_type: cef_content_setting_types_t, value: cef_content_setting_values_t) -> Unit> = CFunc<(CPointer<_cef_request_context_t>,
            CPointer<cef_string_t>, CPointer<cef_string_t>, cef_content_setting_types_t, cef_content_setting_values_t) -> Unit>(
        CPointer<Int8>())
    ///
    /// Sets the Chrome color scheme for all browsers that share this request
    /// context. |variant| values of SYSTEM, LIGHT and DARK change the underlying
    /// color mode (e.g. light vs dark). Other |variant| values determine how
    /// |user_color| will be applied in the current color mode. If |user_color| is
    /// transparent (0) the default color will be used.
    ///
    // void(CEF_CALLBACK* set_chrome_color_scheme)(
    //     struct _cef_request_context_t* self,
    //     cef_color_variant_t variant,
    //     cef_color_t user_color);
    public var set_chrome_color_scheme: CFunc<(self: CPointer<_cef_request_context_t>, variant: cef_color_variant_t,
        user_color: cef_color_t) -> Unit> = CFunc<(CPointer<_cef_request_context_t>, cef_color_variant_t, cef_color_t) -> Unit>(
        CPointer<Int8>())
    ///
    /// Returns the current Chrome color scheme mode (SYSTEM, LIGHT or DARK). Must
    /// be called on the browser process UI thread.
    ///cef_color_variant_t(CEF_CALLBACK* get_chrome_color_scheme_mode)(struct _cef_request_context_t* self);
    public var get_chrome_color_scheme_mode: CFunc<(self: CPointer<_cef_request_context_t>) -> cef_color_variant_t> = CFunc<(CPointer<_cef_request_context_t>) -> cef_color_variant_t>(
        CPointer<Int8>())
    ///
    /// Returns the current Chrome color scheme color, or transparent (0) for the
    /// default color. Must be called on the browser process UI thread.
    /// cef_color_t(CEF_CALLBACK* get_chrome_color_scheme_color)(struct _cef_request_context_t* self);
    public var get_chrome_color_scheme_color: CFunc<(self: CPointer<_cef_request_context_t>) -> cef_color_t> = CFunc<(CPointer<_cef_request_context_t>) -> cef_color_t>(
        CPointer<Int8>())
    ///
    /// Returns the current Chrome color scheme variant. Must be called on the
    /// browser process UI thread.
    /// cef_color_variant_t(CEF_CALLBACK* get_chrome_color_scheme_variant)(struct _cef_request_context_t* self);
    public var get_chrome_color_scheme_variant: CFunc<(self: CPointer<_cef_request_context_t>) -> cef_color_variant_t> = CFunc<(CPointer<_cef_request_context_t>) -> cef_color_variant_t>(
        CPointer<Int8>())
}

public type cef_request_context_t = _cef_request_context_t
