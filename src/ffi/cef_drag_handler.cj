package cef.ffi
///
/// Implement this structure to handle events related to dragging. The functions
/// of this structure will be called on the UI thread.
@C
public struct _cef_drag_handler_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Called when an external drag event enters the browser window. |dragData|
    /// contains the drag event data and |mask| represents the type of drag
    /// operation. Return false (0) for default drag handling behavior or true (1)
    /// to cancel the drag event.
    ///
    // int(CEF_CALLBACK* on_drag_enter)(struct _cef_drag_handler_t* self,
    //                                  struct _cef_browser_t* browser,
    //                                  struct _cef_drag_data_t* dragData,
    //                                  cef_drag_operations_mask_t mask);
    public var on_drag_enter: CFunc<(self: CPointer<_cef_drag_handler_t>, browser: CPointer<_cef_browser_t>, dragData: CPointer<_cef_drag_data_t>,
        mask: cef_drag_operations_mask_t) -> Int32> = CFunc<(CPointer<_cef_drag_handler_t>, CPointer<_cef_browser_t>,
            CPointer<_cef_drag_data_t>, cef_drag_operations_mask_t) -> Int32>(CPointer<Int8>())
    ///
    /// Called whenever draggable regions for the browser window change. These can
    /// be specified using the '-webkit-app-region: drag/no-drag' CSS-property. If
    /// draggable regions are never defined in a document this function will also
    /// never be called. If the last draggable region is removed from a document
    /// this function will be called with an NULL vector.
    ///
    // void(CEF_CALLBACK* on_draggable_regions_changed)(
    //     struct _cef_drag_handler_t* self,
    //     struct _cef_browser_t* browser,
    //     struct _cef_frame_t* frame,
    //     size_t regionsCount,
    //     cef_draggable_region_t const* regions);
    public var on_draggable_regions_changed: CFunc<(self: CPointer<_cef_drag_handler_t>, browser: CPointer<_cef_browser_t>,
        frame: CPointer<_cef_frame_t>, regionsCount: UIntNative, regions: CPointer<cef_draggable_region_t>) -> Unit> = CFunc<(CPointer<_cef_drag_handler_t>,
            CPointer<_cef_browser_t>, CPointer<_cef_frame_t>, UIntNative, CPointer<cef_draggable_region_t>) -> Unit>(
        CPointer<Int8>())
}

public type cef_drag_handler_t = _cef_drag_handler_t
