package cef.ffi

///
/// Implement this structure to handle events related to browser load status.
/// The functions of this structure will be called on the browser process UI
/// thread or render process main thread (TID_RENDERER).
@C
public struct _cef_load_handler_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Called when the loading state has changed. This callback will be executed
    /// twice -- once when loading is initiated either programmatically or by user
    /// action, and once when loading is terminated due to completion,
    /// cancellation of failure. It will be called before any calls to OnLoadStart
    /// and after all calls to OnLoadError and/or OnLoadEnd.
    ///
    // void(CEF_CALLBACK* on_loading_state_change)(struct _cef_load_handler_t* self,
    //                                             struct _cef_browser_t* browser,
    //                                             int isLoading,
    //                                             int canGoBack,
    //                                             int canGoForward);
    public var on_loading_state_change: CFunc<(self: CPointer<_cef_load_handler_t>, browser: CPointer<cef_browser_t>,
        isLoading: Int32, canGoBack: Int32, canGoForward: Int32) -> Unit> = CFunc<(CPointer<_cef_load_handler_t>,
            CPointer<cef_browser_t>, Int32, Int32, Int32) -> Unit>(CPointer<Int8>())
    ///
    /// Called after a navigation has been committed and before the browser begins
    /// loading contents in the frame. The |frame| value will never be NULL --
    /// call the is_main() function to check if this frame is the main frame.
    /// |transition_type| provides information about the source of the navigation
    /// and an accurate value is only available in the browser process. Multiple
    /// frames may be loading at the same time. Sub-frames may start or continue
    /// loading after the main frame load has ended. This function will not be
    /// called for same page navigations (fragments, history state, etc.) or for
    /// navigations that fail or are canceled before commit. For notification of
    /// overall browser load status use OnLoadingStateChange instead.
    ///
    // void(CEF_CALLBACK* on_load_start)(struct _cef_load_handler_t* self,
    //                                   struct _cef_browser_t* browser,
    //                                   struct _cef_frame_t* frame,
    //                                   cef_transition_type_t transition_type);
    public var on_load_start: CFunc<(self: CPointer<_cef_load_handler_t>, browser: CPointer<cef_browser_t>, frame: CPointer<cef_frame_t>,
        transition_type: cef_transition_type_t) -> Unit> = CFunc<(CPointer<_cef_load_handler_t>, CPointer<cef_browser_t>,
            CPointer<cef_frame_t>, cef_transition_type_t) -> Unit>(CPointer<Int8>())
    ///
    /// Called when the browser is done loading a frame. The |frame| value will
    /// never be NULL -- call the is_main() function to check if this frame is the
    /// main frame. Multiple frames may be loading at the same time. Sub-frames
    /// may start or continue loading after the main frame load has ended. This
    /// function will not be called for same page navigations (fragments, history
    /// state, etc.) or for navigations that fail or are canceled before commit.
    /// For notification of overall browser load status use OnLoadingStateChange
    /// instead.
    ///
    // void(CEF_CALLBACK* on_load_end)(struct _cef_load_handler_t* self,
    //                                 struct _cef_browser_t* browser,
    //                                 struct _cef_frame_t* frame,
    //                                 int httpStatusCode);
    public var on_load_end: CFunc<(self: CPointer<_cef_load_handler_t>, browser: CPointer<cef_browser_t>, frame: CPointer<cef_frame_t>,
        httpStatusCode: Int32) -> Unit> = CFunc<(CPointer<_cef_load_handler_t>, CPointer<cef_browser_t>, CPointer<cef_frame_t>,
            Int32) -> Unit>(CPointer<Int8>())
    ///
    /// Called when a navigation fails or is canceled. This function may be called
    /// by itself if before commit or in combination with OnLoadStart/OnLoadEnd if
    /// after commit. |errorCode| is the error code number, |errorText| is the
    /// error text and |failedUrl| is the URL that failed to load. See
    /// net\base\net_error_list.h for complete descriptions of the error codes.
    ///
    // void(CEF_CALLBACK* on_load_error)(struct _cef_load_handler_t* self,
    //                                   struct _cef_browser_t* browser,
    //                                   struct _cef_frame_t* frame,
    //                                   cef_errorcode_t errorCode,
    //                                   const cef_string_t* errorText,
    //                                   const cef_string_t* failedUrl);
    public var on_load_error: CFunc<(self: CPointer<_cef_load_handler_t>, browser: CPointer<cef_browser_t>, frame: CPointer<cef_frame_t>,
        errorCode: cef_errorcode_t, errorText: CPointer<cef_string_t>, failedUrl: CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_load_handler_t>,
            CPointer<cef_browser_t>, CPointer<cef_frame_t>, cef_errorcode_t, CPointer<cef_string_t>, CPointer<cef_string_t>) -> Unit>(
        CPointer<Int8>())
}

public type cef_load_handler_t = _cef_load_handler_t
