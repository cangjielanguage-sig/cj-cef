package cef.ffi

// Existing thread IDs.
public type cef_thread_id_t = UInt32
// cef_thread_id_t <<<<<<<<<<<---------------------------------------------------------------------------

// cef_window_handle_t>>>>>>>>>>>>>>-----------------------------------------------------------
// #define cef_window_handle_t HWND
// DECLARE_HANDLE (HWND);
// #define DECLARE_HANDLE(name) struct name##__ { int unused; }; typedef struct name##__ *name
public type cef_window_handle_t = CPointer<Unit>
// cef_window_handle_t<<<<<<<<<<<<<<-----------------------------------------------------------

// HMENU>>>>>>>>>>>>>>>>>>>---------------------------
//DECLARE_HANDLE(HMENU);
// #define DECLARE_HANDLE(name) struct name##__ { int unused; }; typedef struct name##__ *name
public type HMENU = CPointer<Unit>
// HMENU<<<<<<<<<<<<<<<<<<<<---------------------------

// cef_cursor_handle_t>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
// #define cef_cursor_handle_t HCURSOR
// typedef HICON HCURSOR;
// DECLARE_HANDLE(HICON);
// #define DECLARE_HANDLE(name) struct name##__ { int unused; }; typedef struct name##__ *name
public type cef_cursor_handle_t = CPointer<Unit>
// cef_cursor_handle_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

// cef_event_handle_t >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
// #define cef_event_handle_t MSG*
// #if WINAPI_FAMILY_PARTITION (WINAPI_PARTITION_APP)
//   typedef struct tagMSG {
//     HWND hwnd;
//     UINT message;
//     WPARAM wParam;
//     LPARAM lParam;
//     DWORD time;
//     POINT pt;
//   } MSG,*PMSG,*NPMSG,*LPMSG;
// #endif

public type cef_event_handle_t = CPointer<Unit>
// cef_event_handle_t<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<

@C
public struct _cef_main_args_t {
    var instance: CPointer<Unit> = CPointer<Unit>()
}

public type cef_main_args_t = _cef_main_args_t

@C
public struct _cef_window_info_t {
    // Standard parameters required by CreateWindowEx()
    // DWORD ex_style;
    public var ex_style: UInt32 = 0
    // cef_string_t window_name;
    public var window_name: cef_string_t = cef_string_t()
    // DWORD style;
    public var style: UInt32 = 0
    // cef_rect_t bounds;
    public var bounds: cef_rect_t = cef_rect_t()
    // cef_window_handle_t parent_window;
    public var parent_window: cef_window_handle_t = CPointer<Unit>()
    // HMENU menu;
    public var menu: HMENU = CPointer<Unit>()

    /// Set to true (1) to create the browser using windowless (off-screen)
    /// rendering. No window will be created for the browser and all rendering
    /// will occur via the CefRenderHandler interface. The |parent_window| value
    /// will be used to identify monitor info and to act as the parent window for
    /// dialogs, context menus, etc. If |parent_window| is not provided then the
    /// main screen monitor will be used and some functionality that requires a
    /// parent window may not function correctly. In order to create windowless
    /// browsers the CefSettings.windowless_rendering_enabled value must be set to
    /// true. Transparent painting is enabled by default but can be disabled by
    /// setting CefBrowserSettings.background_color to an opaque value.
    // int windowless_rendering_enabled;
    public var windowless_rendering_enabled: Int32 = 0

    /// Set to true (1) to enable shared textures for windowless rendering. Only
    /// valid if windowless_rendering_enabled above is also set to true. Currently
    /// only supported on Windows (D3D11).
    // int shared_texture_enabled;
    public var shared_texture_enabled: Int32 = 0

    /// Set to true (1) to enable the ability to issue BeginFrame requests from
    /// the client application by calling CefBrowserHost::SendExternalBeginFrame.
    /// int external_begin_frame_enabled;
    public var external_begin_frame_enabled: Int32 = 0

    /// Handle for the new browser window. Only used with windowed rendering.
    // cef_window_handle_t window;
    public var window: cef_window_handle_t = CPointer<Unit>()

    /// Optionally change the runtime style. Alloy style will always be used if
    /// |windowless_rendering_enabled| is true. See cef_runtime_style_t
    /// documentation for details.
    // cef_runtime_style_t runtime_style;
    public var runtime_style: cef_runtime_style_t = cef_runtime_style_t_CEF_RUNTIME_STYLE_DEFAULT
}

public type cef_window_info_t = _cef_window_info_t

// #define cef_shared_texture_handle_t HANDLE
//   typedef void *HANDLE;
// #define DECLARE_HANDLE(name) struct name##__ { int unused; }; typedef struct name##__ *name
public type cef_shared_texture_handle_t = CPointer<Unit>

/// Structure containing shared texture information for the OnAcceleratedPaint
/// callback. Resources will be released to the underlying pool for reuse when
/// the callback returns from client code.
@C
public struct _cef_accelerated_paint_info_t {
    ///
    /// Handle for the shared texture. The shared texture is instantiated
    /// without a keyed mutex.
    /// cef_shared_texture_handle_t shared_texture_handle;
    public var shared_texture_handle: cef_shared_texture_handle_t = CPointer<Unit>()
    ///
    /// The pixel format of the texture.
    /// cef_color_type_t format;
    public var format: cef_color_type_t = cef_color_type_t_CEF_COLOR_TYPE_RGBA_8888
}

public type cef_accelerated_paint_info_t = _cef_accelerated_paint_info_t
