package cef.ffi

@C
public struct _cef_render_process_handler_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Called after WebKit has been initialized.
    /// void(CEF_CALLBACK* on_web_kit_initialized)(struct _cef_render_process_handler_t* self);
    public var on_web_kit_initialized: CFunc<(self: CPointer<_cef_render_process_handler_t>) -> Unit> = CFunc<(CPointer<_cef_render_process_handler_t>) -> Unit>(
        CPointer<Int8>())
    ///
    /// Called after a browser has been created. When browsing cross-origin a new
    /// browser will be created before the old browser with the same identifier is
    /// destroyed. |extra_info| is an optional read-only value originating from
    /// cef_browser_host_t::cef_browser_host_create_browser(),
    /// cef_browser_host_t::cef_browser_host_create_browser_sync(),
    /// cef_life_span_handler_t::on_before_popup() or
    /// cef_browser_view_t::cef_browser_view_create().
    ///
    //   void(CEF_CALLBACK* on_browser_created)(
    //       struct _cef_render_process_handler_t* self,
    //       struct _cef_browser_t* browser,
    //       struct _cef_dictionary_value_t* extra_info);
    public var on_browser_created: CFunc<(self: CPointer<_cef_render_process_handler_t>, browser: CPointer<_cef_browser_t>,
        extra_info: CPointer<_cef_dictionary_value_t>) -> Unit> = CFunc<(CPointer<_cef_render_process_handler_t>,
            CPointer<_cef_browser_t>, CPointer<_cef_dictionary_value_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Called before a browser is destroyed.
    ///
    //   void(CEF_CALLBACK* on_browser_destroyed)(
    //       struct _cef_render_process_handler_t* self,
    //       struct _cef_browser_t* browser);
    public var on_browser_destroyed: CFunc<(self: CPointer<_cef_render_process_handler_t>, browser: CPointer<_cef_browser_t>) -> Unit> = CFunc<(CPointer<_cef_render_process_handler_t>,
            CPointer<_cef_browser_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Return the handler for browser load status events.
    ///
    //   struct _cef_load_handler_t*(CEF_CALLBACK* get_load_handler)(
    //       struct _cef_render_process_handler_t* self);
    public var get_load_handler: CFunc<(self: CPointer<_cef_render_process_handler_t>) -> CPointer<_cef_load_handler_t>> = CFunc<(CPointer<_cef_render_process_handler_t>) -> CPointer<_cef_load_handler_t>>(
        CPointer<Int8>())
    ///
    /// Called immediately after the V8 context for a frame has been created. To
    /// retrieve the JavaScript 'window' object use the
    /// cef_v8context_t::get_global() function. V8 handles can only be accessed
    /// from the thread on which they are created. A task runner for posting tasks
    /// on the associated thread can be retrieved via the
    /// cef_v8context_t::get_task_runner() function.
    ///
    //   void(CEF_CALLBACK* on_context_created)(
    //       struct _cef_render_process_handler_t* self,
    //       struct _cef_browser_t* browser,
    //       struct _cef_frame_t* frame,
    //       struct _cef_v8context_t* context);
    public var on_context_created: CFunc<(self: CPointer<_cef_render_process_handler_t>, browser: CPointer<_cef_browser_t>,
        frame: CPointer<_cef_frame_t>, context: CPointer<_cef_v8context_t>) -> Unit> = CFunc<(CPointer<_cef_render_process_handler_t>,
            CPointer<_cef_browser_t>, CPointer<_cef_frame_t>, CPointer<_cef_v8context_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Called immediately before the V8 context for a frame is released. No
    /// references to the context should be kept after this function is called.
    ///
    //   void(CEF_CALLBACK* on_context_released)(
    //       struct _cef_render_process_handler_t* self,
    //       struct _cef_browser_t* browser,
    //       struct _cef_frame_t* frame,
    //       struct _cef_v8context_t* context);
    public var on_context_released: CFunc<(self: CPointer<_cef_render_process_handler_t>, browser: CPointer<_cef_browser_t>,
        frame: CPointer<_cef_frame_t>, context: CPointer<_cef_v8context_t>) -> Unit> = CFunc<(CPointer<_cef_render_process_handler_t>,
            CPointer<_cef_browser_t>, CPointer<_cef_frame_t>, CPointer<_cef_v8context_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Called for global uncaught exceptions in a frame. Execution of this
    /// callback is disabled by default. To enable set
    /// cef_settings_t.uncaught_exception_stack_size > 0.
    ///
    //   void(CEF_CALLBACK* on_uncaught_exception)(
    //       struct _cef_render_process_handler_t* self,
    //       struct _cef_browser_t* browser,
    //       struct _cef_frame_t* frame,
    //       struct _cef_v8context_t* context,
    //       struct _cef_v8exception_t* exception,
    //       struct _cef_v8stack_trace_t* stackTrace);
    public var on_uncaught_exception: CFunc<(self: CPointer<_cef_render_process_handler_t>, browser: CPointer<_cef_browser_t>,
        frame: CPointer<_cef_frame_t>, context: CPointer<_cef_v8context_t>, exception: CPointer<_cef_v8exception_t>,
        stackTrace: CPointer<_cef_v8stack_trace_t>) -> Unit> = CFunc<(CPointer<_cef_render_process_handler_t>, CPointer<_cef_browser_t>,
            CPointer<_cef_frame_t>, CPointer<_cef_v8context_t>, CPointer<_cef_v8exception_t>, CPointer<_cef_v8stack_trace_t>) -> Unit>(
        CPointer<Int8>())
    ///
    /// Called when a new node in the the browser gets focus. The |node| value may
    /// be NULL if no specific node has gained focus. The node object passed to
    /// this function represents a snapshot of the DOM at the time this function
    /// is executed. DOM objects are only valid for the scope of this function. Do
    /// not keep references to or attempt to access any DOM objects outside the
    /// scope of this function.
    ///
    //   void(CEF_CALLBACK* on_focused_node_changed)(
    //       struct _cef_render_process_handler_t* self,
    //       struct _cef_browser_t* browser,
    //       struct _cef_frame_t* frame,
    //       struct _cef_domnode_t* node);
    public var on_focused_node_changed: CFunc<(self: CPointer<_cef_render_process_handler_t>, browser: CPointer<_cef_browser_t>,
        frame: CPointer<_cef_frame_t>, node: CPointer<_cef_domnode_t>) -> Unit> = CFunc<(CPointer<_cef_render_process_handler_t>,
            CPointer<_cef_browser_t>, CPointer<_cef_frame_t>, CPointer<_cef_domnode_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Called when a new message is received from a different process. Return
    /// true (1) if the message was handled or false (0) otherwise. It is safe to
    /// keep a reference to |message| outside of this callback.
    ///
    //   int(CEF_CALLBACK* on_process_message_received)(
    //       struct _cef_render_process_handler_t* self,
    //       struct _cef_browser_t* browser,
    //       struct _cef_frame_t* frame,
    //       cef_process_id_t source_process,
    //       struct _cef_process_message_t* message);
    public var on_process_message_received: CFunc<(self: CPointer<_cef_render_process_handler_t>, browser: CPointer<_cef_browser_t>,
        frame: CPointer<_cef_frame_t>, source_process: cef_process_id_t, message: CPointer<_cef_process_message_t>) -> Int> = CFunc<(CPointer<_cef_render_process_handler_t>,
            CPointer<_cef_browser_t>, CPointer<_cef_frame_t>, cef_process_id_t, CPointer<_cef_process_message_t>) -> Int>(
        CPointer<Int8>())
}

public type cef_render_process_handler_t = _cef_render_process_handler_t
