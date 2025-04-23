package cef.ffi

///
/// Implement this structure to handle events related to focus. The functions of
/// this structure will be called on the UI thread.
@C
public struct _cef_focus_handler_t {
    ///
    /// Base structure.
    ///  cef_base_ref_counted_t base;
    public var cef_base_ref_counted_t = _cef_base_ref_counted_t()
    ///
    /// Called when the browser component is about to loose focus. For instance,
    /// if focus was on the last HTML element and the user pressed the TAB key.
    /// |next| will be true (1) if the browser is giving focus to the next
    /// component and false (0) if the browser is giving focus to the previous
    /// component.
    ///
    // void(CEF_CALLBACK* on_take_focus)(struct _cef_focus_handler_t* self,
    //                                   struct _cef_browser_t* browser,
    //                                   int next);
    public var on_take_focus: CFunc<(self: CPointer<_cef_focus_handler_t>, browser: CPointer<cef_browser_t>, next: Int32) -> Unit> = CFunc<(self: CPointer<_cef_focus_handler_t>,
            browser: CPointer<cef_browser_t>, next: Int32) -> Unit>(CPointer<Int32>())
    ///
    /// Called when the browser component is requesting focus. |source| indicates
    /// where the focus request is originating from. Return false (0) to allow the
    /// focus to be set or true (1) to cancel setting the focus.
    ///
    // int(CEF_CALLBACK* on_set_focus)(struct _cef_focus_handler_t* self,
    //                                 struct _cef_browser_t* browser,
    //                                 cef_focus_source_t source);
    public var on_set_focus: CFunc<(self: CPointer<_cef_focus_handler_t>, browser: CPointer<cef_browser_t>, source: cef_focus_source_t) -> Int32> = CFunc<(self: CPointer<_cef_focus_handler_t>,
            browser: CPointer<cef_browser_t>, source: cef_focus_source_t) -> Int32>(CPointer<Int32>())
    ///
    /// Called when the browser component has received focus.
    ///
    // void(CEF_CALLBACK* on_got_focus)(struct _cef_focus_handler_t* self,
    //                                  struct _cef_browser_t* browser);
    public var on_got_focus: CFunc<(self: CPointer<_cef_focus_handler_t>, browser: CPointer<cef_browser_t>) -> Unit> = CFunc<(self: CPointer<_cef_focus_handler_t>,
            browser: CPointer<cef_browser_t>) -> Unit>(CPointer<Int32>())
}

public type cef_focus_handler_t = _cef_focus_handler_t
