package cef.ffi

///
/// A Layout manager that arranges child views vertically or horizontally in a
/// side-by-side fashion with spacing around and between the child views. The
/// child views are always sized according to their preferred size. If the
/// host's bounds provide insufficient space, child views will be clamped.
/// Excess space will not be distributed. Methods must be called on the browser
/// process UI thread unless otherwise indicated.
@C
public struct _cef_box_layout_t {
    ///
    /// Base structure.
    ///  cef_layout_t base;
    public var base: cef_layout_t = _cef_layout_t()
    ///
    /// Set the flex weight for the given |view|. Using the preferred size as the
    /// basis, free space along the main axis is distributed to views in the ratio
    /// of their flex weights. Similarly, if the views will overflow the parent,
    /// space is subtracted in these ratios. A flex of 0 means this view is not
    /// resized. Flex values must not be negative.
    ///
    // void(CEF_CALLBACK* set_flex_for_view)(struct _cef_box_layout_t* self,
    //                                       struct _cef_view_t* view,
    //                                       int flex);
    public var set_flex_for_view: CFunc<(self: CPointer<_cef_box_layout_t>, view: CPointer<_cef_view_t>, flex: Int32) -> Unit> = CFunc<(self: CPointer<_cef_box_layout_t>,
            view: CPointer<_cef_view_t>, flex: Int32) -> Unit>(CPointer<Int8>())
    ///
    /// Clears the flex for the given |view|, causing it to use the default flex
    /// specified via cef_box_layout_tSettings.default_flex.
    /// void(CEF_CALLBACK* clear_flex_for_view)(struct _cef_box_layout_t* self, struct _cef_view_t* view);
    public var clear_flex_for_view: CFunc<(self: CPointer<_cef_box_layout_t>, view: CPointer<_cef_view_t>) -> Unit> = CFunc<(self: CPointer<_cef_box_layout_t>,
            view: CPointer<_cef_view_t>) -> Unit>(CPointer<Int8>())
}

public type cef_box_layout_t = _cef_box_layout_t
