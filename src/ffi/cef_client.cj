package cef.ffi

/// Implement this structure to provide handler implementations.
@C
public struct _cef_client_t {
    /// Base structure.
    // cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    /// Return the handler for audio rendering events.
    /// struct _cef_audio_handler_t*(CEF_CALLBACK* get_audio_handler)(struct _cef_client_t* self);
    public var get_audio_handler: CFunc<(self: CPointer<_cef_client_t>) -> CPointer<_cef_audio_handler_t>> = CFunc<(CPointer<_cef_client_t>) -> CPointer<_cef_audio_handler_t>>(
        CPointer<Int8>())
    ///
    /// Return the handler for commands. If no handler is provided the default
    /// implementation will be used.
    ///struct _cef_command_handler_t*(CEF_CALLBACK* get_command_handler)(struct _cef_client_t* self);
    public var get_command_handler: CFunc<(self: CPointer<_cef_client_t>) -> CPointer<_cef_command_handler_t>> = CFunc<(CPointer<_cef_client_t>) -> CPointer<_cef_command_handler_t>>(
        CPointer<Int8>())
    ///
    /// Return the handler for context menus. If no handler is provided the
    /// default implementation will be used.
    /// struct _cef_context_menu_handler_t*(CEF_CALLBACK* get_context_menu_handler)(struct _cef_client_t* self);
    public var get_context_menu_handler: CFunc<(self: CPointer<_cef_client_t>) -> CPointer<_cef_context_menu_handler_t>> = CFunc<(CPointer<_cef_client_t>) -> CPointer<_cef_context_menu_handler_t>>(
        CPointer<Int8>())
    ///
    /// Return the handler for dialogs. If no handler is provided the default
    /// implementation will be used.
    /// struct _cef_dialog_handler_t*(CEF_CALLBACK* get_dialog_handler)(struct _cef_client_t* self);
    public var get_dialog_handler: CFunc<(self: CPointer<_cef_client_t>) -> CPointer<_cef_dialog_handler_t>> = CFunc<(CPointer<_cef_client_t>) -> CPointer<_cef_dialog_handler_t>>(
        CPointer<Int8>())
    ///
    /// Return the handler for browser display state events.
    /// struct _cef_display_handler_t*(CEF_CALLBACK* get_display_handler)(struct _cef_client_t* self);
    public var get_display_handler: CFunc<(self: CPointer<_cef_client_t>) -> CPointer<_cef_display_handler_t>> = CFunc<(CPointer<_cef_client_t>) -> CPointer<_cef_display_handler_t>>(
        CPointer<Int8>())
    ///
    /// Return the handler for download events. If no handler is returned
    /// downloads will not be allowed.
    /// struct _cef_download_handler_t*(CEF_CALLBACK* get_download_handler)(struct _cef_client_t* self);
    public var get_download_handler: CFunc<(self: CPointer<_cef_client_t>) -> CPointer<_cef_download_handler_t>> = CFunc<(CPointer<_cef_client_t>) -> CPointer<_cef_download_handler_t>>(
        CPointer<Int8>())
    ///
    /// Return the handler for drag events.
    /// struct _cef_drag_handler_t*(CEF_CALLBACK* get_drag_handler)(struct _cef_client_t* self);
    public var get_drag_handler: CFunc<(self: CPointer<_cef_client_t>) -> CPointer<_cef_drag_handler_t>> = CFunc<(CPointer<_cef_client_t>) -> CPointer<_cef_drag_handler_t>>(
        CPointer<Int8>())
    ///
    /// Return the handler for find result events.
    /// struct _cef_find_handler_t*(CEF_CALLBACK* get_find_handler)(struct _cef_client_t* self);
    public var get_find_handler: CFunc<(self: CPointer<_cef_client_t>) -> CPointer<_cef_find_handler_t>> = CFunc<(CPointer<_cef_client_t>) -> CPointer<_cef_find_handler_t>>(
        CPointer<Int8>())
    ///
    /// Return the handler for focus events.
    /// struct _cef_focus_handler_t*(CEF_CALLBACK* get_focus_handler)(struct _cef_client_t* self);
    public var get_focus_handler: CFunc<(self: CPointer<_cef_client_t>) -> CPointer<_cef_focus_handler_t>> = CFunc<(CPointer<_cef_client_t>) -> CPointer<_cef_focus_handler_t>>(
        CPointer<Int8>())
    ///
    /// Return the handler for events related to cef_frame_t lifespan. This
    /// function will be called once during cef_browser_t creation and the result
    /// will be cached for performance reasons.
    /// struct _cef_frame_handler_t*(CEF_CALLBACK* get_frame_handler)(struct _cef_client_t* self);
    public var get_frame_handler: CFunc<(self: CPointer<_cef_client_t>) -> CPointer<_cef_frame_handler_t>> = CFunc<(CPointer<_cef_client_t>) -> CPointer<_cef_frame_handler_t>>(
        CPointer<Int8>())
    ///
    /// Return the handler for permission requests.
    ///  struct _cef_permission_handler_t*(CEF_CALLBACK* get_permission_handler)(struct _cef_client_t* self);
    public var get_permission_handler: CFunc<(self: CPointer<_cef_client_t>) -> CPointer<_cef_permission_handler_t>> = CFunc<(CPointer<_cef_client_t>) -> CPointer<_cef_permission_handler_t>>(
        CPointer<Int8>())
    ///
    /// Return the handler for JavaScript dialogs. If no handler is provided the
    /// default implementation will be used.
    ///  struct _cef_jsdialog_handler_t*(CEF_CALLBACK* get_jsdialog_handler)(struct _cef_client_t* self);
    public var get_jsdialog_handler: CFunc<(self: CPointer<_cef_client_t>) -> CPointer<_cef_jsdialog_handler_t>> = CFunc<(CPointer<_cef_client_t>) -> CPointer<_cef_jsdialog_handler_t>>(
        CPointer<Int8>())
    ///
    /// Return the handler for keyboard events.
    ///  struct _cef_keyboard_handler_t*(CEF_CALLBACK* get_keyboard_handler)(struct _cef_client_t* self);
    public var get_keyboard_handler: CFunc<(self: CPointer<_cef_client_t>) -> CPointer<_cef_keyboard_handler_t>> = CFunc<(CPointer<_cef_client_t>) -> CPointer<_cef_keyboard_handler_t>>(
        CPointer<Int8>())
    ///
    /// Return the handler for browser life span events.
    /// struct _cef_life_span_handler_t*(CEF_CALLBACK* get_life_span_handler)(struct _cef_client_t* self);
    public var get_life_span_handler: CFunc<(self: CPointer<_cef_client_t>) -> CPointer<_cef_life_span_handler_t>> = CFunc<(CPointer<_cef_client_t>) -> CPointer<_cef_life_span_handler_t>>(
        CPointer<Int8>())
    ///
    /// Return the handler for browser load status events.
    /// struct _cef_load_handler_t*(CEF_CALLBACK* get_load_handler)(struct _cef_client_t* self);
    public var get_load_handler: CFunc<(self: CPointer<_cef_client_t>) -> CPointer<_cef_load_handler_t>> = CFunc<(CPointer<_cef_client_t>) -> CPointer<_cef_load_handler_t>>(
        CPointer<Int8>())
    ///
    /// Return the handler for printing on Linux. If a print handler is not
    /// provided then printing will not be supported on the Linux platform.
    /// struct _cef_print_handler_t*(CEF_CALLBACK* get_print_handler)(struct _cef_client_t* self);
    public var get_print_handler: CFunc<(self: CPointer<_cef_client_t>) -> CPointer<_cef_print_handler_t>> = CFunc<(CPointer<_cef_client_t>) -> CPointer<_cef_print_handler_t>>(
        CPointer<Int8>())
    ///
    /// Return the handler for off-screen rendering events.
    /// struct _cef_render_handler_t*(CEF_CALLBACK* get_render_handler)(struct _cef_client_t* self);
    public var get_render_handler: CFunc<(self: CPointer<_cef_client_t>) -> CPointer<_cef_render_handler_t>> = CFunc<(CPointer<_cef_client_t>) -> CPointer<_cef_render_handler_t>>(
        CPointer<Int8>())
    ///
    /// Return the handler for browser request events.
    /// struct _cef_request_handler_t*(CEF_CALLBACK* get_request_handler)(struct _cef_client_t* self);
    public var get_request_handler: CFunc<(self: CPointer<_cef_client_t>) -> CPointer<_cef_request_handler_t>> = CFunc<(CPointer<_cef_client_t>) -> CPointer<_cef_request_handler_t>>(
        CPointer<Int8>())
    ///
    /// Called when a new message is received from a different process. Return
    /// true (1) if the message was handled or false (0) otherwise.  It is safe to
    /// keep a reference to |message| outside of this callback.
    ///
    //   int(CEF_CALLBACK* on_process_message_received)(
    //       struct _cef_client_t* self,
    //       struct _cef_browser_t* browser,
    //       struct _cef_frame_t* frame,
    //       cef_process_id_t source_process,
    //       struct _cef_process_message_t* message);
    public var on_process_message_received: CFunc<(self: CPointer<_cef_client_t>, browser: CPointer<_cef_browser_t>,
        frame: CPointer<_cef_frame_t>, source_process: cef_process_id_t, message: CPointer<_cef_process_message_t>) -> Int32> = CFunc<(CPointer<_cef_client_t>,
            CPointer<_cef_browser_t>, CPointer<_cef_frame_t>, cef_process_id_t, CPointer<_cef_process_message_t>) -> Int32>(
        CPointer<Int8>())
}

public type cef_client_t = _cef_client_t
