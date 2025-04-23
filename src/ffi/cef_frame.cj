package cef.ffi

/// Structure used to represent a frame in the browser window. When used in the
/// browser process the functions of this structure may be called on any thread
/// unless otherwise indicated in the comments. When used in the render process
/// the functions of this structure may only be called on the main thread.
@C
public struct _cef_frame_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// True if this object is currently attached to a valid frame.
    /// int(CEF_CALLBACK* is_valid)(struct _cef_frame_t* self);
    public var is_valid: CFunc<(self: CPointer<_cef_frame_t>) -> Int32> = CFunc<(CPointer<_cef_frame_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Execute undo in this frame.
    /// void(CEF_CALLBACK* undo)(struct _cef_frame_t* self);
    public var undo: CFunc<(self: CPointer<_cef_frame_t>) -> Unit> = CFunc<(CPointer<_cef_frame_t>) -> Unit>(
        CPointer<Int8>())
    ///
    /// Execute redo in this frame.
    /// void(CEF_CALLBACK* redo)(struct _cef_frame_t* self);
    public var redo: CFunc<(self: CPointer<_cef_frame_t>) -> Unit> = CFunc<(CPointer<_cef_frame_t>) -> Unit>(
        CPointer<Int8>())
    ///
    /// Execute cut in this frame.
    /// void(CEF_CALLBACK* cut)(struct _cef_frame_t* self);
    public var cut: CFunc<(self: CPointer<_cef_frame_t>) -> Unit> = CFunc<(CPointer<_cef_frame_t>) -> Unit>(
        CPointer<Int8>())
    ///
    /// Execute copy in this frame.
    /// void(CEF_CALLBACK* copy)(struct _cef_frame_t* self);
    public var copy: CFunc<(self: CPointer<_cef_frame_t>) -> Unit> = CFunc<(CPointer<_cef_frame_t>) -> Unit>(
        CPointer<Int8>())
    ///
    /// Execute paste in this frame.
    /// void(CEF_CALLBACK* paste)(struct _cef_frame_t* self);
    public var paste: CFunc<(self: CPointer<_cef_frame_t>) -> Unit> = CFunc<(CPointer<_cef_frame_t>) -> Unit>(
        CPointer<Int8>())
    ///
    /// Execute paste and match style in this frame.
    /// void(CEF_CALLBACK* paste_and_match_style)(struct _cef_frame_t* self);
    public var paste_and_match_style: CFunc<(self: CPointer<_cef_frame_t>) -> Unit> = CFunc<(CPointer<_cef_frame_t>) -> Unit>(
        CPointer<Int8>())
    ///
    /// Execute delete in this frame.
    /// void(CEF_CALLBACK* del)(struct _cef_frame_t* self);
    public var del: CFunc<(self: CPointer<_cef_frame_t>) -> Unit> = CFunc<(CPointer<_cef_frame_t>) -> Unit>(
        CPointer<Int8>())
    ///
    /// Execute select all in this frame.
    /// void(CEF_CALLBACK* select_all)(struct _cef_frame_t* self);
    public var select_all: CFunc<(self: CPointer<_cef_frame_t>) -> Unit> = CFunc<(CPointer<_cef_frame_t>) -> Unit>(
        CPointer<Int8>())
    ///
    /// Save this frame's HTML source to a temporary file and open it in the
    /// default text viewing application. This function can only be called from
    /// the browser process.
    /// void(CEF_CALLBACK* view_source)(struct _cef_frame_t* self);
    public var view_source: CFunc<(self: CPointer<_cef_frame_t>) -> Unit> = CFunc<(CPointer<_cef_frame_t>) -> Unit>(
        CPointer<Int8>())
    ///
    /// Retrieve this frame's HTML source as a string sent to the specified
    /// visitor.
    /// void(CEF_CALLBACK* get_source)(struct _cef_frame_t* self, struct _cef_string_visitor_t* visitor);
    public var get_source: CFunc<(self: CPointer<_cef_frame_t>, visitor: CPointer<_cef_string_visitor_t>) -> Unit> = CFunc<(CPointer<_cef_frame_t>,
            CPointer<_cef_string_visitor_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Retrieve this frame's display text as a string sent to the specified
    /// visitor.
    /// void(CEF_CALLBACK* get_text)(struct _cef_frame_t* self, struct _cef_string_visitor_t* visitor);
    public var get_text: CFunc<(self: CPointer<_cef_frame_t>, visitor: CPointer<_cef_string_visitor_t>) -> Unit> = CFunc<(CPointer<_cef_frame_t>,
            CPointer<_cef_string_visitor_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Load the request represented by the |request| object.
    ///
    /// WARNING: This function will fail with "bad IPC message" reason
    /// INVALID_INITIATOR_ORIGIN (213) unless you first navigate to the request
    /// origin using some other mechanism (LoadURL, link click, etc).
    /// void(CEF_CALLBACK* load_request)(struct _cef_frame_t* self, struct _cef_request_t* request);
    public var load_request: CFunc<(self: CPointer<_cef_frame_t>, request: CPointer<_cef_request_t>) -> Unit> = CFunc<(CPointer<_cef_frame_t>,
            CPointer<_cef_request_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Load the specified |url|.
    /// void(CEF_CALLBACK* load_url)(struct _cef_frame_t* self, const cef_string_t* url);
    public var load_url: CFunc<(self: CPointer<_cef_frame_t>, url: CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_frame_t>,
            CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Execute a string of JavaScript code in this frame. The |script_url|
    /// parameter is the URL where the script in question can be found, if any.
    /// The renderer may request this URL to show the developer the source of the
    /// error.  The |start_line| parameter is the base line number to use for
    /// error reporting.
    ///
    // void(CEF_CALLBACK* execute_java_script)(struct _cef_frame_t* self,
    //                                         const cef_string_t* code,
    //                                         const cef_string_t* script_url,
    //                                         int start_line);
    public var execute_java_script: CFunc<(self: CPointer<_cef_frame_t>, code: CPointer<cef_string_t>, script_url: CPointer<cef_string_t>,
        start_line: Int32) -> Unit> = CFunc<(CPointer<_cef_frame_t>, CPointer<cef_string_t>, CPointer<cef_string_t>,
            Int32) -> Unit>(CPointer<Int8>())
    ///
    /// Returns true (1) if this is the main (top-level) frame.
    /// int(CEF_CALLBACK* is_main)(struct _cef_frame_t* self);
    public var is_main: CFunc<(self: CPointer<_cef_frame_t>) -> Int32> = CFunc<(CPointer<_cef_frame_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if this is the focused frame.
    /// int(CEF_CALLBACK* is_focused)(struct _cef_frame_t* self);
    public var is_focused: CFunc<(self: CPointer<_cef_frame_t>) -> Int32> = CFunc<(CPointer<_cef_frame_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns the name for this frame. If the frame has an assigned name (for
    /// example, set via the iframe "name" attribute) then that value will be
    /// returned. Otherwise a unique name will be constructed based on the frame
    /// parent hierarchy. The main (top-level) frame will always have an NULL name
    /// value.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_name)(struct _cef_frame_t* self);
    public var get_name: CFunc<(self: CPointer<_cef_frame_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_frame_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns the globally unique identifier for this frame or NULL if the
    /// underlying frame does not yet exist.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_identifier)(struct _cef_frame_t* self);
    public var get_identifier: CFunc<(self: CPointer<_cef_frame_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_frame_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns the parent of this frame or NULL if this is the main (top-level)
    /// frame.
    /// struct _cef_frame_t*(CEF_CALLBACK* get_parent)(struct _cef_frame_t* self);
    public var get_parent: CFunc<(self: CPointer<_cef_frame_t>) -> CPointer<_cef_frame_t>> = CFunc<(CPointer<_cef_frame_t>) -> CPointer<_cef_frame_t>>(
        CPointer<Int8>())
    ///
    /// Returns the URL currently loaded in this frame.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_url)(struct _cef_frame_t* self);
    public var get_url: CFunc<(self: CPointer<_cef_frame_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_frame_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns the browser that this frame belongs to.
    /// struct _cef_browser_t*(CEF_CALLBACK* get_browser)(struct _cef_frame_t* self);
    public var get_browser: CFunc<(self: CPointer<_cef_frame_t>) -> CPointer<_cef_browser_t>> = CFunc<(CPointer<_cef_frame_t>) -> CPointer<_cef_browser_t>>(
        CPointer<Int8>())
    ///
    /// Get the V8 context associated with the frame. This function can only be
    /// called from the render process.
    /// struct _cef_v8context_t*(CEF_CALLBACK* get_v8context)(struct _cef_frame_t* self);
    public var get_v8context: CFunc<(self: CPointer<_cef_frame_t>) -> CPointer<_cef_v8context_t>> = CFunc<(CPointer<_cef_frame_t>) -> CPointer<_cef_v8context_t>>(
        CPointer<Int8>())
    ///
    /// Visit the DOM document. This function can only be called from the render
    /// process.
    /// void(CEF_CALLBACK* visit_dom)(struct _cef_frame_t* self,  struct _cef_domvisitor_t* visitor);
    public var visit_dom: CFunc<(self: CPointer<_cef_frame_t>, visitor: CPointer<_cef_domvisitor_t>) -> Unit> = CFunc<(CPointer<_cef_frame_t>,
            CPointer<_cef_domvisitor_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Create a new URL request that will be treated as originating from this
    /// frame and the associated browser. Use cef_urlrequest_t::Create instead if
    /// you do not want the request to have this association, in which case it may
    /// be handled differently (see documentation on that function). A request
    /// created with this function may only originate from the browser process,
    /// and will behave as follows:
    ///   - It may be intercepted by the client via CefResourceRequestHandler or
    ///     CefSchemeHandlerFactory.
    ///   - POST data may only contain a single element of type PDE_TYPE_FILE or
    ///     PDE_TYPE_BYTES.
    ///
    /// The |request| object will be marked as read-only after calling this
    /// function.
    ///
    // struct _cef_urlrequest_t*(CEF_CALLBACK* create_urlrequest)(
    //     struct _cef_frame_t* self,
    //     struct _cef_request_t* request,
    //     struct _cef_urlrequest_client_t* client);
    public var create_urlrequest: CFunc<(self: CPointer<_cef_frame_t>, request: CPointer<_cef_request_t>, client: CPointer<_cef_urlrequest_client_t>) -> CPointer<_cef_urlrequest_t>> = CFunc<(CPointer<_cef_frame_t>,
            CPointer<_cef_request_t>, CPointer<_cef_urlrequest_client_t>) -> CPointer<_cef_urlrequest_t>>(
        CPointer<Int8>())
    /// Send a message to the specified |target_process|. Ownership of the message
    /// contents will be transferred and the |message| reference will be
    /// invalidated. Message delivery is not guaranteed in all cases (for example,
    /// if the browser is closing, navigating, or if the target process crashes).
    /// Send an ACK message back from the target process if confirmation is
    /// required.
    ///
    // void(CEF_CALLBACK* send_process_message)(
    //     struct _cef_frame_t* self,
    //     cef_process_id_t target_process,
    //     struct _cef_process_message_t* message);
    public var send_process_message: CFunc<(self: CPointer<_cef_frame_t>, target_process: cef_process_id_t, message: CPointer<_cef_process_message_t>) -> Unit> = CFunc<(CPointer<_cef_frame_t>,
            cef_process_id_t, CPointer<_cef_process_message_t>) -> Unit>(CPointer<Int8>())
}

public type cef_frame_t = _cef_frame_t
