package cef.ffi

///
/// Callback structure used for asynchronous continuation of media access
/// permission requests.
@C
public struct _cef_media_access_callback_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Call to allow or deny media access. If this callback was initiated in
    /// response to a getUserMedia (indicated by
    /// CEF_MEDIA_PERMISSION_DEVICE_AUDIO_CAPTURE and/or
    /// CEF_MEDIA_PERMISSION_DEVICE_VIDEO_CAPTURE being set) then
    /// |allowed_permissions| must match |required_permissions| passed to
    /// OnRequestMediaAccessPermission.
    ///void(CEF_CALLBACK* cont)(struct _cef_media_access_callback_t* self, uint32_t allowed_permissions);
    public var cont: CFunc<(self: CPointer<_cef_media_access_callback_t>, allowed_permissions: UInt32) -> Unit> = CFunc<(CPointer<_cef_media_access_callback_t>,
            UInt32) -> Unit>(CPointer<Int8>())
    ///
    /// Cancel the media access request.
    ///void(CEF_CALLBACK* cancel)(struct _cef_media_access_callback_t* self);
    public var cancel: CFunc<(CPointer<_cef_media_access_callback_t>) -> Unit> = CFunc<(CPointer<_cef_media_access_callback_t>) -> Unit>(
        CPointer<Int8>())
}

public type cef_media_access_callback_t = _cef_media_access_callback_t
///
/// Callback structure used for asynchronous continuation of permission prompts.
@C
public struct _cef_permission_prompt_callback_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Complete the permissions request with the specified |result|.
    ///
    // void(CEF_CALLBACK* cont)(struct _cef_permission_prompt_callback_t* self,
    //                          cef_permission_request_result_t result);
    public var cont: CFunc<(CPointer<_cef_permission_prompt_callback_t>, cef_permission_request_result_t) -> Unit> = CFunc<(CPointer<_cef_permission_prompt_callback_t>,
            cef_permission_request_result_t) -> Unit>(CPointer<Int8>())
}

public type cef_permission_prompt_callback_t = _cef_permission_prompt_callback_t

///
/// Implement this structure to handle events related to permission requests.
/// The functions of this structure will be called on the browser process UI
/// thread.
@C
public struct _cef_permission_handler_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Called when a page requests permission to access media.
    /// |requesting_origin| is the URL origin requesting permission.
    /// |requested_permissions| is a combination of values from
    /// cef_media_access_permission_types_t that represent the requested
    /// permissions. Return true (1) and call cef_media_access_callback_t
    /// functions either in this function or at a later time to continue or cancel
    /// the request. Return false (0) to proceed with default handling. With
    /// Chrome style, default handling will display the permission request UI.
    /// With Alloy style, default handling will deny the request. This function
    /// will not be called if the "--enable-media-stream" command-line switch is
    /// used to grant all permissions.
    ///
    // int(CEF_CALLBACK* on_request_media_access_permission)(
    //     struct _cef_permission_handler_t* self,
    //     struct _cef_browser_t* browser,
    //     struct _cef_frame_t* frame,
    //     const cef_string_t* requesting_origin,
    //     uint32_t requested_permissions,
    //     struct _cef_media_access_callback_t* callback);
    public var on_request_media_access_permission: CFunc<(CPointer<_cef_permission_handler_t>, CPointer<_cef_browser_t>,
        CPointer<_cef_frame_t>, CPointer<cef_string_t>, UInt32, CPointer<_cef_media_access_callback_t>) -> Int32> = CFunc<(CPointer<_cef_permission_handler_t>,
            CPointer<_cef_browser_t>, CPointer<_cef_frame_t>, CPointer<cef_string_t>, UInt32, CPointer<_cef_media_access_callback_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Called when a page should show a permission prompt. |prompt_id| uniquely
    /// identifies the prompt. |requesting_origin| is the URL origin requesting
    /// permission. |requested_permissions| is a combination of values from
    /// cef_permission_request_types_t that represent the requested permissions.
    /// Return true (1) and call cef_permission_prompt_callback_t::Continue either
    /// in this function or at a later time to continue or cancel the request.
    /// Return false (0) to proceed with default handling. With Chrome style,
    /// default handling will display the permission prompt UI. With Alloy style,
    /// default handling is CEF_PERMISSION_RESULT_IGNORE.
    ///
    // int(CEF_CALLBACK* on_show_permission_prompt)(
    //     struct _cef_permission_handler_t* self,
    //     struct _cef_browser_t* browser,
    //     uint64_t prompt_id,
    //     const cef_string_t* requesting_origin,
    //     uint32_t requested_permissions,
    //     struct _cef_permission_prompt_callback_t* callback);
    public var on_show_permission_prompt: CFunc<(CPointer<_cef_permission_handler_t>, CPointer<_cef_browser_t>, UInt64,
        CPointer<cef_string_t>, UInt32, CPointer<_cef_permission_prompt_callback_t>) -> Int32> = CFunc<(CPointer<_cef_permission_handler_t>,
            CPointer<_cef_browser_t>, UInt64, CPointer<cef_string_t>, UInt32, CPointer<_cef_permission_prompt_callback_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Called when a permission prompt handled via OnShowPermissionPrompt is
    /// dismissed. |prompt_id| will match the value that was passed to
    /// OnShowPermissionPrompt. |result| will be the value passed to
    /// cef_permission_prompt_callback_t::Continue or CEF_PERMISSION_RESULT_IGNORE
    /// if the dialog was dismissed for other reasons such as navigation, browser
    /// closure, etc. This function will not be called if OnShowPermissionPrompt
    /// returned false (0) for |prompt_id|.
    ///
    // void(CEF_CALLBACK* on_dismiss_permission_prompt)(
    //     struct _cef_permission_handler_t* self,
    //     struct _cef_browser_t* browser,
    //     uint64_t prompt_id,
    //     cef_permission_request_result_t result);
    public var on_dismiss_permission_prompt: CFunc<(CPointer<_cef_permission_handler_t>, CPointer<_cef_browser_t>,
        UInt64, cef_permission_request_result_t) -> Unit> = CFunc<(CPointer<_cef_permission_handler_t>, CPointer<_cef_browser_t>,
            UInt64, cef_permission_request_result_t) -> Unit>(CPointer<Int8>())
}

public type cef_permission_handler_t = _cef_permission_handler_t
