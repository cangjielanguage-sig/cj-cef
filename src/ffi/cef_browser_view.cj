package cef.ffi

///
/// A View hosting a cef_browser_t instance. Methods must be called on the
/// browser process UI thread unless otherwise indicated.
@C
public struct _cef_browser_view_t {
    ///
    /// Base structure.
    /// cef_view_t base;
    public var base: cef_view_t = cef_view_t()
    ///
    /// Returns the cef_browser_t hosted by this BrowserView. Will return NULL if
    /// the browser has not yet been created or has already been destroyed.
    ///
    //   struct _cef_browser_t*(CEF_CALLBACK* get_browser)(
    //       struct _cef_browser_view_t* self);
    public var get_browser: CFunc<(self: CPointer<_cef_browser_view_t>) -> CPointer<_cef_browser_t>> = CFunc<(CPointer<_cef_browser_view_t>) -> CPointer<_cef_browser_t>>(
        CPointer<Int8>())
    ///
    /// Returns the Chrome toolbar associated with this BrowserView. Only
    /// supported when using Chrome style. The cef_browser_view_delegate_t::
    /// get_chrome_toolbar_type() function must return a value other than
    /// CEF_CTT_NONE and the toolbar will not be available until after this
    /// BrowserView is added to a cef_window_t and
    /// cef_view_delegate_t::on_window_changed() has been called.
    /// struct _cef_view_t*(CEF_CALLBACK* get_chrome_toolbar)(struct _cef_browser_view_t* self);
    public var get_chrome_toolbar: CFunc<(self: CPointer<_cef_browser_view_t>) -> CPointer<_cef_view_t>> = CFunc<(CPointer<_cef_browser_view_t>) -> CPointer<_cef_view_t>>(
        CPointer<Int8>())
    ///
    /// Sets whether normal priority accelerators are first forwarded to the web
    /// content (`keydown` event handler) or cef_keyboard_handler_t. Normal
    /// priority accelerators can be registered via cef_window_t::SetAccelerator
    /// (with |high_priority|=false (0)) or internally for standard accelerators
    /// supported by Chrome style. If |prefer_accelerators| is true (1) then the
    /// matching accelerator will be triggered immediately (calling
    /// cef_window_delegate_t::OnAccelerator or
    /// cef_command_handler_t::OnChromeCommand respectively) and the event will
    /// not be forwarded to the web content or cef_keyboard_handler_t first. If
    /// |prefer_accelerators| is false (0) then the matching accelerator will only
    /// be triggered if the event is not handled by web content (`keydown` event
    /// handler that calls `event.preventDefault()`) or by cef_keyboard_handler_t.
    /// The default value is false (0).
    /// void(CEF_CALLBACK* set_prefer_accelerators)(struct _cef_browser_view_t* self, int prefer_accelerators);
    public var set_prefer_accelerators: CFunc<(self: CPointer<_cef_browser_view_t>, prefer_accelerators: Int32) -> Unit> = CFunc<(CPointer<_cef_browser_view_t>,
            Int32) -> Unit>(CPointer<Int8>())
    ///
    /// Returns the runtime style for this BrowserView (ALLOY or CHROME). See
    /// cef_runtime_style_t documentation for details.
    /// cef_runtime_style_t(CEF_CALLBACK* get_runtime_style)(struct _cef_browser_view_t* self);
    public var get_runtime_style: CFunc<(self: CPointer<_cef_browser_view_t>) -> cef_runtime_style_t> = CFunc<(CPointer<_cef_browser_view_t>) -> cef_runtime_style_t>(
        CPointer<Int8>())
}

public type cef_browser_view_t = _cef_browser_view_t
///
/// Create a new BrowserView. The underlying cef_browser_t will not be created
/// until this view is added to the views hierarchy. The optional |extra_info|
/// parameter provides an opportunity to specify extra information specific to
/// the created browser that will be passed to
/// cef_render_process_handler_t::on_browser_created() in the render process.
///
// CEF_EXPORT cef_browser_view_t* cef_browser_view_create(
//     struct _cef_client_t* client,
//     const cef_string_t* url,
//     const struct _cef_browser_settings_t* settings,
//     struct _cef_dictionary_value_t* extra_info,
//     struct _cef_request_context_t* request_context,
//     struct _cef_browser_view_delegate_t* delegate);

///
/// Returns the BrowserView associated with |browser|.
///
// CEF_EXPORT cef_browser_view_t* cef_browser_view_get_for_browser(
//     struct _cef_browser_t* browser);
