package cef.ffi

/// Structure used to implement browser process callbacks. The functions of this
/// structure will be called on the browser process main thread unless otherwise
/// indicated.
@C
public struct _cef_browser_process_handler_t {
    /// Base structure.
    //cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    /// Provides an opportunity to register custom preferences prior to global and
    /// request context initialization.
    ///
    /// If |type| is CEF_PREFERENCES_TYPE_GLOBAL the registered preferences can be
    /// accessed via cef_preference_manager_t::GetGlobalPreferences after
    /// OnContextInitialized is called. Global preferences are registered a single
    /// time at application startup. See related cef_settings_t.cache_path
    /// configuration.
    ///
    /// If |type| is CEF_PREFERENCES_TYPE_REQUEST_CONTEXT the preferences can be
    /// accessed via the cef_request_context_t after
    /// cef_request_context_handler_t::OnRequestContextInitialized is called.
    /// Request context preferences are registered each time a new
    /// cef_request_context_t is created. It is intended but not required that all
    /// request contexts have the same registered preferences. See related
    /// cef_request_context_settings_t.cache_path configuration.
    ///
    /// Do not keep a reference to the |registrar| object. This function is called
    /// on the browser process UI thread.
    /// void(CEF_CALLBACK* on_register_custom_preferences)( struct _cef_browser_process_handler_t* self,  cef_preferences_type_t type,  struct _cef_preference_registrar_t* registrar);
    public var on_register_custom_preferences: CFunc<(self: CPointer<_cef_browser_process_handler_t>, type_t: cef_preferences_type_t,
        registrar: CPointer<_cef_preference_registrar_t>) -> Unit> = CFunc<(CPointer<_cef_browser_process_handler_t>,
            cef_preferences_type_t, CPointer<_cef_preference_registrar_t>) -> Unit>(CPointer<Int8>())

    /// Called on the browser process UI thread immediately after the CEF context
    /// has been initialized.
    /// void(CEF_CALLBACK* on_context_initialized)(struct _cef_browser_process_handler_t* self);
    public var on_context_initialized: CFunc<(self: CPointer<_cef_browser_process_handler_t>) -> Unit> = CFunc<(CPointer<_cef_browser_process_handler_t>) -> Unit>(
        CPointer<Int8>())

    /// Called before a child process is launched. Will be called on the browser
    /// process UI thread when launching a render process and on the browser
    /// process IO thread when launching a GPU process. Provides an opportunity to
    /// modify the child process command line. Do not keep a reference to
    /// |command_line| outside of this function.
    /// void(CEF_CALLBACK* on_before_child_process_launch)(  struct _cef_browser_process_handler_t* self,  struct _cef_command_line_t* command_line);
    public var on_before_child_process_launch: CFunc<(self: CPointer<_cef_browser_process_handler_t>, command_line: CPointer<_cef_command_line_t>) -> Unit> = CFunc<(CPointer<_cef_browser_process_handler_t>,
            CPointer<_cef_command_line_t>) -> Unit>(CPointer<Int8>())

    /// Implement this function to provide app-specific behavior when an already
    /// running app is relaunched with the same CefSettings.root_cache_path value.
    /// For example, activate an existing app window or create a new app window.
    /// |command_line| will be read-only. Do not keep a reference to
    /// |command_line| outside of this function. Return true (1) if the relaunch
    /// is handled or false (0) for default relaunch behavior. Default behavior
    /// will create a new default styled Chrome window.
    ///
    /// To avoid cache corruption only a single app instance is allowed to run for
    /// a given CefSettings.root_cache_path value. On relaunch the app checks a
    /// process singleton lock and then forwards the new launch arguments to the
    /// already running app process before exiting early. Client apps should
    /// therefore check the cef_initialize() return value for early exit before
    /// proceeding.
    ///
    /// This function will be called on the browser process UI thread.
    /// int(CEF_CALLBACK* on_already_running_app_relaunch)( struct _cef_browser_process_handler_t* self,  struct _cef_command_line_t* command_line,  const cef_string_t* current_directory);
    public var on_already_running_app_relaunch: CFunc<(self: CPointer<_cef_browser_process_handler_t>, command_line: CPointer<_cef_command_line_t>,
        current_directory: CPointer<cef_string_t>) -> Int32> = CFunc<(CPointer<_cef_browser_process_handler_t>, CPointer<_cef_command_line_t>,
            CPointer<cef_string_t>) -> Int32>(CPointer<Int8>())
    ///
    /// Called from any thread when work has been scheduled for the browser
    /// process main (UI) thread. This callback is used in combination with
    /// cef_settings_t.external_message_pump and cef_do_message_loop_work() in
    /// cases where the CEF message loop must be integrated into an existing
    /// application message loop (see additional comments and warnings on
    /// CefDoMessageLoopWork). This callback should schedule a
    /// cef_do_message_loop_work() call to happen on the main (UI) thread.
    /// |delay_ms| is the requested delay in milliseconds. If |delay_ms| is <= 0
    /// then the call should happen reasonably soon. If |delay_ms| is > 0 then the
    /// call should be scheduled to happen after the specified delay and any
    /// currently pending scheduled call should be cancelled.
    /// void(CEF_CALLBACK* on_schedule_message_pump_work)(  struct _cef_browser_process_handler_t* self,  int64_t delay_ms);
    public var on_schedule_message_pump_work: CFunc<(self: CPointer<_cef_browser_process_handler_t>, delay_ms: Int64) -> Unit> = CFunc<(CPointer<_cef_browser_process_handler_t>,
            Int64) -> Unit>(CPointer<Int8>())
    ///
    /// Return the default client for use with a newly created browser window
    /// (cef_browser_t object). If null is returned the cef_browser_t will be
    /// unmanaged (no callbacks will be executed for that cef_browser_t) and
    /// application shutdown will be blocked until the browser window is closed
    /// manually. This function is currently only used with Chrome style when
    /// creating new browser windows via Chrome UI.
    /// struct _cef_client_t*(CEF_CALLBACK* get_default_client)(struct _cef_browser_process_handler_t* self);
    public var get_default_client: CFunc<(self: CPointer<_cef_browser_process_handler_t>) -> CPointer<_cef_client_t>> = CFunc<(CPointer<_cef_browser_process_handler_t>) -> CPointer<_cef_client_t>>(
        CPointer<Int8>())
    ///
    /// Return the default handler for use with a new user or incognito profile
    /// (cef_request_context_t object). If null is returned the
    /// cef_request_context_t will be unmanaged (no callbacks will be executed for
    /// that cef_request_context_t). This function is currently only used with
    /// Chrome style when creating new browser windows via Chrome UI.
    /// struct _cef_request_context_handler_t*(CEF_CALLBACK* get_default_request_context_handler)(struct _cef_browser_process_handler_t* self);
    public var get_default_request_context_handler: CFunc<(self: CPointer<_cef_browser_process_handler_t>) -> CPointer<_cef_request_context_handler_t>> = CFunc<(CPointer<_cef_browser_process_handler_t>) -> CPointer<_cef_request_context_handler_t>>(
        CPointer<Int8>())
}

public type cef_browser_process_handler_t = _cef_browser_process_handler_t
