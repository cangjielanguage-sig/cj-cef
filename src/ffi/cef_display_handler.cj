package cef.ffi

///
/// Implement this structure to handle events related to browser display state.
/// The functions of this structure will be called on the UI thread.
@C
public struct _cef_display_handler_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Called when a frame's address has changed.
    ///
    //   void(CEF_CALLBACK* on_address_change)(struct _cef_display_handler_t* self,
    //                                         struct _cef_browser_t* browser,
    //                                         struct _cef_frame_t* frame,
    //                                         const cef_string_t* url);
    public var on_address_change: CFunc<(self: CPointer<_cef_display_handler_t>, browser: CPointer<cef_browser_t>, frame: CPointer<cef_frame_t>,
        url: CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_display_handler_t>, CPointer<cef_browser_t>,
            CPointer<cef_frame_t>, CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Called when the page title changes.
    ///
    //   void(CEF_CALLBACK* on_title_change)(struct _cef_display_handler_t* self,
    //                                       struct _cef_browser_t* browser,
    //                                       const cef_string_t* title);
    public var on_title_change: CFunc<(CPointer<_cef_display_handler_t>, CPointer<cef_browser_t>, CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_display_handler_t>,
            CPointer<cef_browser_t>, CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Called when the page icon changes.
    ///
    //   void(CEF_CALLBACK* on_favicon_urlchange)(struct _cef_display_handler_t* self,
    //                                            struct _cef_browser_t* browser,
    //                                            cef_string_list_t icon_urls);
    public var on_favicon_urlchange: CFunc<(CPointer<_cef_display_handler_t>, CPointer<cef_browser_t>, CPointer<cef_string_list_t>) -> Unit> = CFunc<(CPointer<_cef_display_handler_t>,
            CPointer<cef_browser_t>, CPointer<cef_string_list_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Called when web content in the page has toggled fullscreen mode. If
    /// |fullscreen| is true (1) the content will automatically be sized to fill
    /// the browser content area. If |fullscreen| is false (0) the content will
    /// automatically return to its original size and position. With Alloy style
    /// the client is responsible for triggering the fullscreen transition (for
    /// example, by calling cef_window_t::SetFullscreen when using Views). With
    /// Chrome style the fullscreen transition will be triggered automatically.
    /// The cef_window_delegate_t::OnWindowFullscreenTransition function will be
    /// called during the fullscreen transition for notification purposes.
    ///
    //   void(CEF_CALLBACK* on_fullscreen_mode_change)(
    //       struct _cef_display_handler_t* self,
    //       struct _cef_browser_t* browser,
    //       int fullscreen);
    public var on_fullscreen_mode_change: CFunc<(CPointer<_cef_display_handler_t>, CPointer<cef_browser_t>, Int32) -> Unit> = CFunc<(CPointer<_cef_display_handler_t>,
            CPointer<cef_browser_t>, Int32) -> Unit>(CPointer<Int8>())
    ///
    /// Called when the browser is about to display a tooltip. |text| contains the
    /// text that will be displayed in the tooltip. To handle the display of the
    /// tooltip yourself return true (1). Otherwise, you can optionally modify
    /// |text| and then return false (0) to allow the browser to display the
    /// tooltip. When window rendering is disabled the application is responsible
    /// for drawing tooltips and the return value is ignored.
    ///
    //   int(CEF_CALLBACK* on_tooltip)(struct _cef_display_handler_t* self,
    //                                 struct _cef_browser_t* browser,
    //                                 cef_string_t* text);
    public var on_tooltip: CFunc<(CPointer<_cef_display_handler_t>, CPointer<cef_browser_t>, CPointer<cef_string_t>) -> Int32> = CFunc<(CPointer<_cef_display_handler_t>,
            CPointer<cef_browser_t>, CPointer<cef_string_t>) -> Int32>(CPointer<Int8>())
    ///
    /// Called when the browser receives a status message. |value| contains the
    /// text that will be displayed in the status message.
    ///
    //   void(CEF_CALLBACK* on_status_message)(struct _cef_display_handler_t* self,
    //                                         struct _cef_browser_t* browser,
    //                                         const cef_string_t* value);
    public var on_status_message: CFunc<(CPointer<_cef_display_handler_t>, CPointer<cef_browser_t>, CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_display_handler_t>,
            CPointer<cef_browser_t>, CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Called to display a console message. Return true (1) to stop the message
    /// from being output to the console.
    ///
    //   int(CEF_CALLBACK* on_console_message)(struct _cef_display_handler_t* self,
    //                                         struct _cef_browser_t* browser,
    //                                         cef_log_severity_t level,
    //                                         const cef_string_t* message,
    //                                         const cef_string_t* source,
    //                                         int line);
    public var on_console_message: CFunc<(CPointer<_cef_display_handler_t>, CPointer<cef_browser_t>, Int32, CPointer<cef_string_t>,
        CPointer<cef_string_t>, Int32) -> Int32> = CFunc<(CPointer<_cef_display_handler_t>, CPointer<cef_browser_t>,
            Int32, CPointer<cef_string_t>, CPointer<cef_string_t>, Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Called when auto-resize is enabled via
    /// cef_browser_host_t::SetAutoResizeEnabled and the contents have auto-
    /// resized. |new_size| will be the desired size in view coordinates. Return
    /// true (1) if the resize was handled or false (0) for default handling.
    ///
    //   int(CEF_CALLBACK* on_auto_resize)(struct _cef_display_handler_t* self,
    //                                     struct _cef_browser_t* browser,
    //                                     const cef_size_t* new_size);
    public var on_auto_resize: CFunc<(CPointer<_cef_display_handler_t>, CPointer<cef_browser_t>, CPointer<cef_size_t>) -> Int32> = CFunc<(CPointer<_cef_display_handler_t>,
            CPointer<cef_browser_t>, CPointer<cef_size_t>) -> Int32>(CPointer<Int8>())
    ///
    /// Called when the overall page loading progress has changed. |progress|
    /// ranges from 0.0 to 1.0.
    ///
    //   void(CEF_CALLBACK* on_loading_progress_change)(
    //       struct _cef_display_handler_t* self,
    //       struct _cef_browser_t* browser,
    //       double progress);
    public var on_loading_progress_change: CFunc<(self: CPointer<_cef_display_handler_t>, browser: CPointer<cef_browser_t>,
        progress: Float64) -> Unit> = CFunc<(CPointer<_cef_display_handler_t>, CPointer<cef_browser_t>, Float64) -> Unit>(
        CPointer<Int8>())
    ///
    /// Called when the browser's cursor has changed. If |type| is CT_CUSTOM then
    /// |custom_cursor_info| will be populated with the custom cursor information.
    /// Return true (1) if the cursor change was handled or false (0) for default
    /// handling.
    ///
    //   int(CEF_CALLBACK* on_cursor_change)(
    //       struct _cef_display_handler_t* self,
    //       struct _cef_browser_t* browser,
    //       cef_cursor_handle_t cursor,
    //       cef_cursor_type_t type,
    //       const cef_cursor_info_t* custom_cursor_info);
    public var on_cursor_change: CFunc<(CPointer<_cef_display_handler_t>, CPointer<cef_browser_t>, CPointer<cef_cursor_handle_t>,
        Int32, CPointer<cef_cursor_info_t>) -> Int32> = CFunc<(CPointer<_cef_display_handler_t>, CPointer<cef_browser_t>,
            CPointer<cef_cursor_handle_t>, Int32, CPointer<cef_cursor_info_t>) -> Int32>(CPointer<Int8>())
    ///
    /// Called when the browser's access to an audio and/or video source has
    /// changed.
    ///
    //   void(CEF_CALLBACK* on_media_access_change)(
    //       struct _cef_display_handler_t* self,
    //       struct _cef_browser_t* browser,
    //       int has_video_access,
    //       int has_audio_access);
    public var on_media_access_change: CFunc<(CPointer<_cef_display_handler_t>, CPointer<cef_browser_t>, Int32, Int32) -> Unit> = CFunc<(CPointer<_cef_display_handler_t>,
            CPointer<cef_browser_t>, Int32, Int32) -> Unit>(CPointer<Int8>())
}

public type cef_display_handler_t = _cef_display_handler_t
