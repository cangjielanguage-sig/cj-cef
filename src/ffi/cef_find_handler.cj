package cef.ffi
///
/// Implement this structure to handle events related to find results. The
/// functions of this structure will be called on the UI thread.
@C
public struct _cef_find_handler_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Called to report find results returned by cef_browser_host_t::find().
    /// |identifer| is a unique incremental identifier for the currently active
    /// search, |count| is the number of matches currently identified,
    /// |selectionRect| is the location of where the match was found (in window
    /// coordinates), |activeMatchOrdinal| is the current position in the search
    /// results, and |finalUpdate| is true (1) if this is the last find
    /// notification.
    ///
    // void(CEF_CALLBACK* on_find_result)(struct _cef_find_handler_t* self,
    //                                    struct _cef_browser_t* browser,
    //                                    int identifier,
    //                                    int count,
    //                                    const cef_rect_t* selectionRect,
    //                                    int activeMatchOrdinal,
    //                                    int finalUpdate);
    public var on_find_result: CFunc<(self: CPointer<_cef_find_handler_t>, browser: CPointer<cef_browser_t>,
        identifier: Int32, count: Int32, selectionRect: CPointer<cef_rect_t>, activeMatchOrdinal: Int32,
        finalUpdate: Int32) -> Unit> = CFunc<(self: CPointer<_cef_find_handler_t>, browser: CPointer<cef_browser_t>,
            identifier: Int32, count: Int32, selectionRect: CPointer<cef_rect_t>, activeMatchOrdinal: Int32,
            finalUpdate: Int32) -> Unit>(CPointer<Int8>())
}

public type cef_find_handler_t = _cef_find_handler_t
