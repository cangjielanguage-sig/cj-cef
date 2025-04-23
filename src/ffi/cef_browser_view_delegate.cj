package cef.ffi

///
/// Implement this structure to handle BrowserView events. The functions of this
/// structure will be called on the browser process UI thread unless otherwise
/// indicated.
@C
public struct _cef_browser_view_delegate_t {
    ///
    /// Base structure.
    /// cef_view_delegate_t base;
    public var base: cef_view_delegate_t = _cef_view_delegate_t()
    ///
    /// Called when |browser| associated with |browser_view| is created. This
    /// function will be called after cef_life_span_handler_t::on_after_created()
    /// is called for |browser| and before on_popup_browser_view_created() is
    /// called for |browser|'s parent delegate if |browser| is a popup.
    ///
    //   void(CEF_CALLBACK* on_browser_created)(
    //       struct _cef_browser_view_delegate_t* self,
    //       struct _cef_browser_view_t* browser_view,
    //       struct _cef_browser_t* browser);
    public var on_browser_created: CFunc<(self: CPointer<_cef_browser_view_delegate_t>, browser_view: CPointer<cef_browser_view_t>,
        browser: CPointer<cef_browser_t>) -> Unit> = CFunc<(CPointer<_cef_browser_view_delegate_t>, CPointer<cef_browser_view_t>,
            CPointer<cef_browser_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Called when |browser| associated with |browser_view| is destroyed. Release
    /// all references to |browser| and do not attempt to execute any functions on
    /// |browser| after this callback returns. This function will be called before
    /// cef_life_span_handler_t::on_before_close() is called for |browser|.
    ///
    //   void(CEF_CALLBACK* on_browser_destroyed)(
    //       struct _cef_browser_view_delegate_t* self,
    //       struct _cef_browser_view_t* browser_view,
    //       struct _cef_browser_t* browser);
    public var on_browser_destroyed: CFunc<(self: CPointer<_cef_browser_view_delegate_t>, browser_view: CPointer<cef_browser_view_t>,
        browser: CPointer<cef_browser_t>) -> Unit> = CFunc<(CPointer<_cef_browser_view_delegate_t>, CPointer<cef_browser_view_t>,
            CPointer<cef_browser_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Called before a new popup BrowserView is created. The popup originated
    /// from |browser_view|. |settings| and |client| are the values returned from
    /// cef_life_span_handler_t::on_before_popup(). |is_devtools| will be true (1)
    /// if the popup will be a DevTools browser. Return the delegate that will be
    /// used for the new popup BrowserView.
    ///
    //   struct _cef_browser_view_delegate_t*(
    //       CEF_CALLBACK* get_delegate_for_popup_browser_view)(
    //       struct _cef_browser_view_delegate_t* self,
    //       struct _cef_browser_view_t* browser_view,
    //       const struct _cef_browser_settings_t* settings,
    //       struct _cef_client_t* client,
    //       int is_devtools);
    public var get_delegate_for_popup_browser_view: CFunc<(self: CPointer<_cef_browser_view_delegate_t>, browser_view: CPointer<cef_browser_view_t>,
        settings: CPointer<cef_browser_settings_t>, client: CPointer<cef_client_t>, is_devtools: Int32) -> CPointer<_cef_browser_view_delegate_t>> = CFunc<(CPointer<_cef_browser_view_delegate_t>,
            CPointer<cef_browser_view_t>, CPointer<cef_browser_settings_t>, CPointer<cef_client_t>, Int32) -> CPointer<_cef_browser_view_delegate_t>>(
        CPointer<Int8>())
    ///
    /// Called after |popup_browser_view| is created. This function will be called
    /// after cef_life_span_handler_t::on_after_created() and on_browser_created()
    /// are called for the new popup browser. The popup originated from
    /// |browser_view|. |is_devtools| will be true (1) if the popup is a DevTools
    /// browser. Optionally add |popup_browser_view| to the views hierarchy
    /// yourself and return true (1). Otherwise return false (0) and a default
    /// cef_window_t will be created for the popup.
    ///
    //   int(CEF_CALLBACK* on_popup_browser_view_created)(
    //       struct _cef_browser_view_delegate_t* self,
    //       struct _cef_browser_view_t* browser_view,
    //       struct _cef_browser_view_t* popup_browser_view,
    //       int is_devtools);
    public var on_popup_browser_view_created: CFunc<(self: CPointer<_cef_browser_view_delegate_t>, browser_view: CPointer<cef_browser_view_t>,
        popup_browser_view: CPointer<cef_browser_view_t>, is_devtools: Int32) -> Int32> = CFunc<(CPointer<_cef_browser_view_delegate_t>,
            CPointer<cef_browser_view_t>, CPointer<cef_browser_view_t>, Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Returns the Chrome toolbar type that will be available via
    /// cef_browser_view_t::get_chrome_toolbar(). See that function for related
    /// documentation.
    ///
    //   cef_chrome_toolbar_type_t(CEF_CALLBACK* get_chrome_toolbar_type)(
    //       struct _cef_browser_view_delegate_t* self,
    //       struct _cef_browser_view_t* browser_view);
    public var get_chrome_toolbar_type: CFunc<(self: CPointer<_cef_browser_view_delegate_t>, browser_view: CPointer<cef_browser_view_t>) -> cef_chrome_toolbar_type_t> = CFunc<(CPointer<_cef_browser_view_delegate_t>,
            CPointer<cef_browser_view_t>) -> cef_chrome_toolbar_type_t>(CPointer<Int8>())
    ///
    /// Return true (1) to create frameless windows for Document picture-in-
    /// picture popups. Content in frameless windows should specify draggable
    /// regions using "-webkit-app-region: drag" CSS.
    ///
    //   int(CEF_CALLBACK* use_frameless_window_for_picture_in_picture)(
    //       struct _cef_browser_view_delegate_t* self,
    //       struct _cef_browser_view_t* browser_view);
    public var use_frameless_window_for_picture_in_picture: CFunc<(self: CPointer<_cef_browser_view_delegate_t>,
        browser_view: CPointer<cef_browser_view_t>) -> Int32> = CFunc<(CPointer<_cef_browser_view_delegate_t>, CPointer<cef_browser_view_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Called when |browser_view| receives a gesture command. Return true (1) to
    /// handle (or disable) a |gesture_command| or false (0) to propagate the
    /// gesture to the browser for default handling. With Chrome style these
    /// commands can also be handled via cef_command_handler_t::OnChromeCommand.
    ///
    //   int(CEF_CALLBACK* on_gesture_command)(
    //       struct _cef_browser_view_delegate_t* self,
    //       struct _cef_browser_view_t* browser_view,
    //       cef_gesture_command_t gesture_command);
    public var on_gesture_command: CFunc<(self: CPointer<_cef_browser_view_delegate_t>, browser_view: CPointer<cef_browser_view_t>,
        gesture_command: cef_gesture_command_t) -> Int32> = CFunc<(CPointer<_cef_browser_view_delegate_t>, CPointer<cef_browser_view_t>,
            cef_gesture_command_t) -> Int32>(CPointer<Int8>())
    ///
    /// Optionally change the runtime style for this BrowserView. See
    /// cef_runtime_style_t documentation for details.
    ///
    //   cef_runtime_style_t(CEF_CALLBACK* get_browser_runtime_style)(
    //       struct _cef_browser_view_delegate_t* self);
    public var get_browser_runtime_style: CFunc<(self: CPointer<_cef_browser_view_delegate_t>) -> cef_runtime_style_t> = CFunc<(CPointer<_cef_browser_view_delegate_t>) -> cef_runtime_style_t>(
        CPointer<Int8>())
}

public type cef_browser_view_delegate_t = _cef_browser_view_delegate_t
