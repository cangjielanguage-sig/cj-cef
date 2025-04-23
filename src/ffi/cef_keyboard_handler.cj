package cef.ffi

///
/// Implement this structure to handle events related to keyboard input. The
/// functions of this structure will be called on the UI thread.
@C
public struct _cef_keyboard_handler_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Called before a keyboard event is sent to the renderer. |event| contains
    /// information about the keyboard event. |os_event| is the operating system
    /// event message, if any. Return true (1) if the event was handled or false
    /// (0) otherwise. If the event will be handled in on_key_event() as a
    /// keyboard shortcut set |is_keyboard_shortcut| to true (1) and return false
    /// (0).
    ///
    // int(CEF_CALLBACK* on_pre_key_event)(struct _cef_keyboard_handler_t* self,
    //                                     struct _cef_browser_t* browser,
    //                                     const cef_key_event_t* event,
    //                                     cef_event_handle_t os_event,
    //                                     int* is_keyboard_shortcut);
    public var on_pre_key_event: CFunc<(self: CPointer<_cef_keyboard_handler_t>, browser: CPointer<cef_browser_t>, event: CPointer<cef_key_event_t>,
        os_event: cef_event_handle_t, is_keyboard_shortcut: CPointer<Int32>) -> Int32> = CFunc<(CPointer<_cef_keyboard_handler_t>,
            CPointer<cef_browser_t>, CPointer<cef_key_event_t>, cef_event_handle_t, CPointer<Int32>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Called after the renderer and JavaScript in the page has had a chance to
    /// handle the event. |event| contains information about the keyboard event.
    /// |os_event| is the operating system event message, if any. Return true (1)
    /// if the keyboard event was handled or false (0) otherwise.
    ///
    // int(CEF_CALLBACK* on_key_event)(struct _cef_keyboard_handler_t* self,
    //                                 struct _cef_browser_t* browser,
    //                                 const cef_key_event_t* event,
    //                                 cef_event_handle_t os_event);
    public var on_key_event: CFunc<(self: CPointer<_cef_keyboard_handler_t>, browser: CPointer<cef_browser_t>, event: CPointer<cef_key_event_t>,
        os_event: cef_event_handle_t) -> Int32> = CFunc<(CPointer<_cef_keyboard_handler_t>, CPointer<cef_browser_t>,
            CPointer<cef_key_event_t>, cef_event_handle_t) -> Int32>(CPointer<Int8>())
}

public type cef_keyboard_handler_t = _cef_keyboard_handler_t
