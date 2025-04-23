package cef.ffi

///
/// Implement this structure to handle view events. All size and position values
/// are in density independent pixels (DIP) unless otherwise indicated. The
/// functions of this structure will be called on the browser process UI thread
/// unless otherwise indicated.
@C
public struct _cef_view_delegate_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Return the preferred size for |view|. The Layout will use this information
    /// to determine the display size.
    ///
    // cef_size_t(CEF_CALLBACK* get_preferred_size)(
    //     struct _cef_view_delegate_t* self,
    //     struct _cef_view_t* view);
    public var get_preferred_size: CFunc<(self: CPointer<_cef_view_delegate_t>, view: CPointer<_cef_view_t>) -> cef_size_t> = CFunc<(CPointer<_cef_view_delegate_t>,
            CPointer<_cef_view_t>) -> cef_size_t>(CPointer<Int8>())
    ///
    /// Return the minimum size for |view|.
    ///
    // cef_size_t(CEF_CALLBACK* get_minimum_size)(struct _cef_view_delegate_t* self,
    //                                            struct _cef_view_t* view);
    public var get_minimum_size: CFunc<(CPointer<_cef_view_delegate_t>, CPointer<_cef_view_t>) -> cef_size_t> = CFunc<(CPointer<_cef_view_delegate_t>,
            CPointer<_cef_view_t>) -> cef_size_t>(CPointer<Int8>())
    ///
    /// Return the maximum size for |view|.
    ///
    // cef_size_t(CEF_CALLBACK* get_maximum_size)(struct _cef_view_delegate_t* self,
    //                                            struct _cef_view_t* view);
    public var get_maximum_size: CFunc<(CPointer<_cef_view_delegate_t>, CPointer<_cef_view_t>) -> cef_size_t> = CFunc<(CPointer<_cef_view_delegate_t>,
            CPointer<_cef_view_t>) -> cef_size_t>(CPointer<Int8>())
    ///
    /// Return the height necessary to display |view| with the provided |width|.
    /// If not specified the result of get_preferred_size().height will be used by
    /// default. Override if |view|'s preferred height depends upon the width (for
    /// example, with Labels).
    ///
    // int(CEF_CALLBACK* get_height_for_width)(struct _cef_view_delegate_t* self,
    //                                         struct _cef_view_t* view,
    //                                         int width);
    public var get_height_for_width: CFunc<(CPointer<_cef_view_delegate_t>, CPointer<_cef_view_t>, Int32) -> Int32> = CFunc<(CPointer<_cef_view_delegate_t>,
            CPointer<_cef_view_t>, Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Called when the parent of |view| has changed. If |view| is being added to
    /// |parent| then |added| will be true (1). If |view| is being removed from
    /// |parent| then |added| will be false (0). If |view| is being reparented the
    /// remove notification will be sent before the add notification. Do not
    /// modify the view hierarchy in this callback.
    ///
    // void(CEF_CALLBACK* on_parent_view_changed)(struct _cef_view_delegate_t* self,
    //                                            struct _cef_view_t* view,
    //                                            int added,
    //                                            struct _cef_view_t* parent);
    public var on_parent_view_changed: CFunc<(CPointer<_cef_view_delegate_t>, CPointer<_cef_view_t>, Int32, CPointer<_cef_view_t>) -> Unit> = CFunc<(CPointer<_cef_view_delegate_t>,
            CPointer<_cef_view_t>, Int32, CPointer<_cef_view_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Called when a child of |view| has changed. If |child| is being added to
    /// |view| then |added| will be true (1). If |child| is being removed from
    /// |view| then |added| will be false (0). If |child| is being reparented the
    /// remove notification will be sent to the old parent before the add
    /// notification is sent to the new parent. Do not modify the view hierarchy
    /// in this callback.
    ///
    // void(CEF_CALLBACK* on_child_view_changed)(struct _cef_view_delegate_t* self,
    //                                           struct _cef_view_t* view,
    //                                           int added,
    //                                           struct _cef_view_t* child);
    public var on_child_view_changed: CFunc<(CPointer<_cef_view_delegate_t>, CPointer<_cef_view_t>, Int32, CPointer<_cef_view_t>) -> Unit> = CFunc<(CPointer<_cef_view_delegate_t>,
            CPointer<_cef_view_t>, Int32, CPointer<_cef_view_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Called when |view| is added or removed from the cef_window_t.
    ///
    // void(CEF_CALLBACK* on_window_changed)(struct _cef_view_delegate_t* self,
    //                                       struct _cef_view_t* view,
    //                                       int added);
    public var on_window_changed: CFunc<(CPointer<_cef_view_delegate_t>, CPointer<_cef_view_t>, Int32) -> Unit> = CFunc<(CPointer<_cef_view_delegate_t>,
            CPointer<_cef_view_t>, Int32) -> Unit>(CPointer<Int8>())
    ///
    /// Called when the layout of |view| has changed.
    ///
    // void(CEF_CALLBACK* on_layout_changed)(struct _cef_view_delegate_t* self,
    //                                       struct _cef_view_t* view,
    //                                       const cef_rect_t* new_bounds);
    public var on_layout_changed: CFunc<(CPointer<_cef_view_delegate_t>, CPointer<_cef_view_t>, CPointer<cef_rect_t>) -> Unit> = CFunc<(CPointer<_cef_view_delegate_t>,
            CPointer<_cef_view_t>, CPointer<cef_rect_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Called when |view| gains focus.
    ///
    // void(CEF_CALLBACK* on_focus)(struct _cef_view_delegate_t* self,
    //                              struct _cef_view_t* view);
    public var on_focus: CFunc<(CPointer<_cef_view_delegate_t>, CPointer<_cef_view_t>) -> Unit> = CFunc<(CPointer<_cef_view_delegate_t>,
            CPointer<_cef_view_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Called when |view| loses focus.
    ///
    // void(CEF_CALLBACK* on_blur)(struct _cef_view_delegate_t* self,
    //                             struct _cef_view_t* view);
    public var on_blur: CFunc<(CPointer<_cef_view_delegate_t>, CPointer<_cef_view_t>) -> Unit> = CFunc<(CPointer<_cef_view_delegate_t>,
            CPointer<_cef_view_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Called when the theme for |view| has changed, after the new theme colors
    /// have already been applied. Views are notified via the component hierarchy
    /// in depth-first reverse order (children before parents).
    ///
    /// This will be called in the following cases:
    ///
    /// 1. When |view|, or a parent of |view|, is added to a Window. 2. When the
    /// native/OS or Chrome theme changes for the Window that contains
    ///    |view|. See CefWindowDelegate::OnThemeColorsChanged documentation.
    /// 3. When the client explicitly calls cef_window_t::ThemeChanged on the
    /// Window
    ///    that contains |view|.
    ///
    /// Optionally use this callback to override the new per-View theme colors by
    /// calling cef_view_t::SetBackgroundColor or the appropriate component-
    /// specific function. See cef_window_t::SetThemeColor documentation for how
    /// to customize additional Window theme colors.
    ///
    // void(CEF_CALLBACK* on_theme_changed)(struct _cef_view_delegate_t* self,
    //                                      struct _cef_view_t* view);
    public var on_theme_changed: CFunc<(CPointer<_cef_view_delegate_t>, CPointer<_cef_view_t>) -> Unit> = CFunc<(CPointer<_cef_view_delegate_t>,
            CPointer<_cef_view_t>) -> Unit>(CPointer<Int8>())
}

public type cef_view_delegate_t = _cef_view_delegate_t
