package cef.ffi

///
/// Supports discovery of and communication with media devices on the local
/// network via the Cast and DIAL protocols. The functions of this structure may
/// be called on any browser process thread unless otherwise indicated.
@C
public struct _cef_media_router_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t();
    ///
    /// Add an observer for MediaRouter events. The observer will remain
    /// registered until the returned Registration object is destroyed.
    ///
    //   struct _cef_registration_t*(CEF_CALLBACK* add_observer)(
    //       struct _cef_media_router_t* self,
    //       struct _cef_media_observer_t* observer);
    public var add_observer: CFunc<(self: CPointer<_cef_media_router_t>, observer: CPointer<_cef_media_observer_t>) -> CPointer<_cef_registration_t>> = CFunc<(CPointer<_cef_media_router_t>,
            CPointer<_cef_media_observer_t>) -> CPointer<_cef_registration_t>>(CPointer<Int8>())
    ///
    /// Returns a MediaSource object for the specified media source URN. Supported
    /// URN schemes include "cast:" and "dial:", and will be already known by the
    /// client application (e.g. "cast:<appId>?clientId=<clientId>").
    ///
    //   struct _cef_media_source_t*(CEF_CALLBACK* get_source)(
    //       struct _cef_media_router_t* self,
    //       const cef_string_t* urn);
    public var get_source: CFunc<(CPointer<_cef_media_router_t>, CPointer<cef_string_t>) -> CPointer<_cef_media_source_t>> = CFunc<(CPointer<_cef_media_router_t>,
            CPointer<cef_string_t>) -> CPointer<_cef_media_source_t>>(CPointer<Int8>())
    ///
    /// Trigger an asynchronous call to cef_media_observer_t::OnSinks on all
    /// registered observers.
    ///  void(CEF_CALLBACK* notify_current_sinks)(struct _cef_media_router_t* self);
    public var notify_current_sinks: CFunc<(CPointer<_cef_media_router_t>) -> Unit> = CFunc<(CPointer<_cef_media_router_t>) -> Unit>(
        CPointer<Int8>())
    ///
    /// Create a new route between |source| and |sink|. Source and sink must be
    /// valid, compatible (as reported by cef_media_sink_t::IsCompatibleWith), and
    /// a route between them must not already exist. |callback| will be executed
    /// on success or failure. If route creation succeeds it will also trigger an
    /// asynchronous call to cef_media_observer_t::OnRoutes on all registered
    /// observers.
    ///
    //   void(CEF_CALLBACK* create_route)(
    //       struct _cef_media_router_t* self,
    //       struct _cef_media_source_t* source,
    //       struct _cef_media_sink_t* sink,
    //       struct _cef_media_route_create_callback_t* callback);
    public var create_route: CFunc<(CPointer<_cef_media_router_t>, CPointer<_cef_media_source_t>, CPointer<_cef_media_sink_t>,
        CPointer<_cef_media_route_create_callback_t>) -> Unit> = CFunc<(CPointer<_cef_media_router_t>, CPointer<_cef_media_source_t>,
            CPointer<_cef_media_sink_t>, CPointer<_cef_media_route_create_callback_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Trigger an asynchronous call to cef_media_observer_t::OnRoutes on all
    /// registered observers.
    /// void(CEF_CALLBACK* notify_current_routes)(struct _cef_media_router_t* self);
    public var notify_current_routes: CFunc<(CPointer<_cef_media_router_t>) -> Unit> = CFunc<(CPointer<_cef_media_router_t>) -> Unit>(
        CPointer<Int8>())
}

public type cef_media_router_t = _cef_media_router_t

///
/// Returns the MediaRouter object associated with the global request context.
/// If |callback| is non-NULL it will be executed asnychronously on the UI
/// thread after the manager's storage has been initialized. Equivalent to
/// calling cef_request_context_t::cef_request_context_get_global_context()-
/// >get_media_router().
///
// CEF_EXPORT cef_media_router_t* cef_media_router_get_global(struct _cef_completion_callback_t* callback);

///
/// Implemented by the client to observe MediaRouter events and registered via
/// cef_media_router_t::AddObserver. The functions of this structure will be
/// called on the browser process UI thread.
@C
public struct _cef_media_observer_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// The list of available media sinks has changed or
    /// cef_media_router_t::NotifyCurrentSinks was called.
    ///
    //   void(CEF_CALLBACK* on_sinks)(struct _cef_media_observer_t* self,
    //                                size_t sinksCount,
    //                                struct _cef_media_sink_t* const* sinks);
    public var on_sinks: CFunc<(CPointer<_cef_media_observer_t>, UIntNative, CPointer<CPointer<_cef_media_sink_t>>) -> Unit> = CFunc<(CPointer<_cef_media_observer_t>,
            UIntNative, CPointer<CPointer<_cef_media_sink_t>>) -> Unit>(CPointer<Int8>())
    ///
    /// The list of available media routes has changed or
    /// cef_media_router_t::NotifyCurrentRoutes was called.
    ///
    //   void(CEF_CALLBACK* on_routes)(struct _cef_media_observer_t* self,
    //                                 size_t routesCount,
    //                                 struct _cef_media_route_t* const* routes);
    public var on_routes: CFunc<(CPointer<_cef_media_observer_t>, UIntNative, CPointer<CPointer<_cef_media_route_t>>) -> Unit> = CFunc<(CPointer<_cef_media_observer_t>,
            UIntNative, CPointer<CPointer<_cef_media_route_t>>) -> Unit>(CPointer<Int8>())
    ///
    /// The connection state of |route| has changed.
    ///
    //   void(CEF_CALLBACK* on_route_state_changed)(
    //       struct _cef_media_observer_t* self,
    //       struct _cef_media_route_t* route,
    //       cef_media_route_connection_state_t state);
    public var on_route_state_changed: CFunc<(CPointer<_cef_media_observer_t>, CPointer<_cef_media_route_t>,
        cef_media_route_connection_state_t) -> Unit> = CFunc<(CPointer<_cef_media_observer_t>, CPointer<_cef_media_route_t>,
            cef_media_route_connection_state_t) -> Unit>(CPointer<Int8>())
    ///
    /// A message was received over |route|. |message| is only valid for the scope
    /// of this callback and should be copied if necessary.
    ///
    //   void(CEF_CALLBACK* on_route_message_received)(
    //       struct _cef_media_observer_t* self,
    //       struct _cef_media_route_t* route,
    //       const void* message,
    //       size_t message_size);
    public var on_route_message_received: CFunc<(CPointer<_cef_media_observer_t>, CPointer<_cef_media_route_t>, CPointer<Unit>,
        UIntNative) -> Unit> = CFunc<(CPointer<_cef_media_observer_t>, CPointer<_cef_media_route_t>, CPointer<Unit>,
            UIntNative) -> Unit>(CPointer<Int8>())
}

public type cef_media_observer_t = _cef_media_observer_t

///
/// Represents the route between a media source and sink. Instances of this
/// object are created via cef_media_router_t::CreateRoute and retrieved via
/// cef_media_observer_t::OnRoutes. Contains the status and metadata of a
/// routing operation. The functions of this structure may be called on any
/// browser process thread unless otherwise indicated.
@C
public struct _cef_media_route_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Returns the ID for this route.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_id)(struct _cef_media_route_t* self);
    public var get_id: CFunc<(CPointer<_cef_media_route_t>) -> CPointer<cef_string_userfree_t>> = CFunc<(CPointer<_cef_media_route_t>) -> CPointer<cef_string_userfree_t>>(
        CPointer<Int8>())
    ///
    /// Returns the source associated with this route.
    /// struct _cef_media_source_t*(CEF_CALLBACK* get_source)(struct _cef_media_route_t* self);
    public var get_source: CFunc<(CPointer<_cef_media_route_t>) -> CPointer<_cef_media_source_t>> = CFunc<(CPointer<_cef_media_route_t>) -> CPointer<_cef_media_source_t>>(
        CPointer<Int8>())
    ///
    /// Returns the sink associated with this route.
    ///  struct _cef_media_sink_t*(CEF_CALLBACK* get_sink)( struct _cef_media_route_t* self);
    public var get_sink: CFunc<(CPointer<_cef_media_route_t>) -> CPointer<_cef_media_sink_t>> = CFunc<(CPointer<_cef_media_route_t>) -> CPointer<_cef_media_sink_t>>(
        CPointer<Int8>())
    ///
    /// Send a message over this route. |message| will be copied if necessary.
    ///
    //   void(CEF_CALLBACK* send_route_message)(struct _cef_media_route_t* self,
    //                                          const void* message,
    //                                          size_t message_size);
    public var send_route_message: CFunc<(CPointer<_cef_media_route_t>, CPointer<Unit>, UIntNative) -> Unit> = CFunc<(CPointer<_cef_media_route_t>,
            CPointer<Unit>, UIntNative) -> Unit>(CPointer<Int8>())
    ///
    /// Terminate this route. Will result in an asynchronous call to
    /// cef_media_observer_t::OnRoutes on all registered observers.
    ///void(CEF_CALLBACK* terminate)(struct _cef_media_route_t* self);
    public var terminate: CFunc<(CPointer<_cef_media_route_t>) -> Unit> = CFunc<(CPointer<_cef_media_route_t>) -> Unit>(
        CPointer<Int8>())
}

public type cef_media_route_t = _cef_media_route_t
///
/// Callback structure for cef_media_router_t::CreateRoute. The functions of
/// this structure will be called on the browser process UI thread.
@C
public struct _cef_media_route_create_callback_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Method that will be executed when the route creation has finished.
    /// |result| will be CEF_MRCR_OK if the route creation succeeded. |error| will
    /// be a description of the error if the route creation failed. |route| is the
    /// resulting route, or NULL if the route creation failed.
    ///
    //   void(CEF_CALLBACK* on_media_route_create_finished)(
    //       struct _cef_media_route_create_callback_t* self,
    //       cef_media_route_create_result_t result,
    //       const cef_string_t* error,
    //       struct _cef_media_route_t* route);
    public var on_media_route_create_finished: CFunc<(CPointer<_cef_media_route_create_callback_t>,
        cef_media_route_create_result_t, CPointer<cef_string_t>, CPointer<_cef_media_route_t>) -> Unit> = CFunc<(CPointer<_cef_media_route_create_callback_t>,
            cef_media_route_create_result_t, CPointer<cef_string_t>, CPointer<_cef_media_route_t>) -> Unit>(
        CPointer<Int8>())
}

public type cef_media_route_create_callback_t = _cef_media_route_create_callback_t

///
/// Represents a sink to which media can be routed. Instances of this object are
/// retrieved via cef_media_observer_t::OnSinks. The functions of this structure
/// may be called on any browser process thread unless otherwise indicated.
@C
public struct _cef_media_sink_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Returns the ID for this sink.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_id)(struct _cef_media_sink_t* self);
    public var get_id: CFunc<(self: CPointer<_cef_media_sink_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_media_sink_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns the name of this sink.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_name)(struct _cef_media_sink_t* self);
    public var get_name: CFunc<(self: CPointer<_cef_media_sink_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_media_sink_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns the icon type for this sink.
    ///cef_media_sink_icon_type_t(CEF_CALLBACK* get_icon_type)(struct _cef_media_sink_t* self);
    public var get_icon_type: CFunc<(self: CPointer<_cef_media_sink_t>) -> cef_media_sink_icon_type_t> = CFunc<(CPointer<_cef_media_sink_t>) -> cef_media_sink_icon_type_t>(
        CPointer<Int8>())
    ///
    /// Asynchronously retrieves device info.
    ///
    //   void(CEF_CALLBACK* get_device_info)(
    //       struct _cef_media_sink_t* self,
    //       struct _cef_media_sink_device_info_callback_t* callback);
    public var get_device_info: CFunc<(self: CPointer<_cef_media_sink_t>, callback: CPointer<_cef_media_sink_device_info_callback_t>) -> Unit> = CFunc<(CPointer<_cef_media_sink_t>,
            CPointer<_cef_media_sink_device_info_callback_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Returns true (1) if this sink accepts content via Cast.
    /// int(CEF_CALLBACK* is_cast_sink)(struct _cef_media_sink_t* self);
    public var is_cast_sink: CFunc<(self: CPointer<_cef_media_sink_t>) -> Int32> = CFunc<(CPointer<_cef_media_sink_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if this sink accepts content via DIAL.
    /// int(CEF_CALLBACK* is_dial_sink)(struct _cef_media_sink_t* self);
    public var is_dial_sink: CFunc<(self: CPointer<_cef_media_sink_t>) -> Int32> = CFunc<(CPointer<_cef_media_sink_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if this sink is compatible with |source|.
    ///
    //   int(CEF_CALLBACK* is_compatible_with)(struct _cef_media_sink_t* self,
    //                                         struct _cef_media_source_t* source);
    public var is_compatible_with: CFunc<(self: CPointer<_cef_media_sink_t>, source: CPointer<_cef_media_source_t>) -> Int32> = CFunc<(CPointer<_cef_media_sink_t>,
            CPointer<_cef_media_source_t>) -> Int32>(CPointer<Int8>())
}

public type cef_media_sink_t = _cef_media_sink_t

///
/// Callback structure for cef_media_sink_t::GetDeviceInfo. The functions of
/// this structure will be called on the browser process UI thread.
@C
public struct _cef_media_sink_device_info_callback_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Method that will be executed asyncronously once device information has
    /// been retrieved.
    ///
    //   void(CEF_CALLBACK* on_media_sink_device_info)(
    //       struct _cef_media_sink_device_info_callback_t* self,
    //       const struct _cef_media_sink_device_info_t* device_info);
    public var on_media_sink_device_info: CFunc<(self: CPointer<_cef_media_sink_device_info_callback_t>, device_info: CPointer<_cef_media_sink_device_info_t>) -> Unit> = CFunc<(CPointer<_cef_media_sink_device_info_callback_t>,
            CPointer<_cef_media_sink_device_info_t>) -> Unit>(CPointer<Int8>())
}

public type cef_media_sink_device_info_callback_t = _cef_media_sink_device_info_callback_t
///
/// Represents a source from which media can be routed. Instances of this object
/// are retrieved via cef_media_router_t::GetSource. The functions of this
/// structure may be called on any browser process thread unless otherwise
/// indicated.
@C
public struct _cef_media_source_t {
    ///
    /// Base structure.
    ///  cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Returns the ID (media source URN or URL) for this source.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_id)(struct _cef_media_source_t* self);
    public var get_id: CFunc<(self: CPointer<_cef_media_source_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_media_source_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if this source outputs its content via Cast.
    /// int(CEF_CALLBACK* is_cast_source)(struct _cef_media_source_t* self);
    public var is_cast_source: CFunc<(self: CPointer<_cef_media_source_t>) -> Int32> = CFunc<(CPointer<_cef_media_source_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if this source outputs its content via DIAL.
    /// int(CEF_CALLBACK* is_dial_source)(struct _cef_media_source_t* self);
    public var is_dial_source: CFunc<(self: CPointer<_cef_media_source_t>) -> Int32> = CFunc<(CPointer<_cef_media_source_t>) -> Int32>(
        CPointer<Int8>())
}

public type cef_media_source_t = _cef_media_source_t
