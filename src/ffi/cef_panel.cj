package cef.ffi

///
/// A Panel is a container in the views hierarchy that can contain other Views
/// as children. Methods must be called on the browser process UI thread unless
/// otherwise indicated.
@C
public struct _cef_panel_t {
    ///
    /// Base structure.
    /// cef_view_t base;
    public var base: cef_view_t = cef_view_t()
    ///
    /// Returns this Panel as a Window or NULL if this is not a Window.
    /// struct _cef_window_t*(CEF_CALLBACK* as_window)(struct _cef_panel_t* self);
    public var as_window: CFunc<(self: CPointer<_cef_panel_t>) -> CPointer<_cef_window_t>> = CFunc<(CPointer<_cef_panel_t>) -> CPointer<_cef_window_t>>(
        CPointer<Int8>())
    ///
    /// Set this Panel's Layout to FillLayout and return the FillLayout object.
    /// struct _cef_fill_layout_t*(CEF_CALLBACK* set_to_fill_layout)(struct _cef_panel_t* self);
    public var set_to_fill_layout: CFunc<(self: CPointer<_cef_panel_t>) -> CPointer<_cef_fill_layout_t>> = CFunc<(CPointer<_cef_panel_t>) -> CPointer<_cef_fill_layout_t>>(
        CPointer<Int8>())
    ///
    /// Set this Panel's Layout to BoxLayout and return the BoxLayout object.
    ///
    //   struct _cef_box_layout_t*(CEF_CALLBACK* set_to_box_layout)(
    //       struct _cef_panel_t* self,
    //       const cef_box_layout_settings_t* settings);
    public var set_to_box_layout: CFunc<(self: CPointer<_cef_panel_t>, settings: CPointer<cef_box_layout_settings_t>) -> CPointer<_cef_box_layout_t>> = CFunc<(CPointer<_cef_panel_t>,
            CPointer<cef_box_layout_settings_t>) -> CPointer<_cef_box_layout_t>>(CPointer<Int8>())
    ///
    /// Get the Layout.
    /// struct _cef_layout_t*(CEF_CALLBACK* get_layout)(struct _cef_panel_t* self);
    public var get_layout: CFunc<(self: CPointer<_cef_panel_t>) -> CPointer<_cef_layout_t>> = CFunc<(CPointer<_cef_panel_t>) -> CPointer<_cef_layout_t>>(
        CPointer<Int8>())
    ///
    /// Lay out the child Views (set their bounds based on sizing heuristics
    /// specific to the current Layout).
    /// void(CEF_CALLBACK* layout)(struct _cef_panel_t* self);
    public var layout: CFunc<(self: CPointer<_cef_panel_t>) -> Unit> = CFunc<(CPointer<_cef_panel_t>) -> Unit>(
        CPointer<Int8>())
    ///
    /// Add a child View.
    /// void(CEF_CALLBACK* add_child_view)(struct _cef_panel_t* self, struct _cef_view_t* view);
    public var add_child_view: CFunc<(self: CPointer<_cef_panel_t>, view: CPointer<_cef_view_t>) -> Unit> = CFunc<(CPointer<_cef_panel_t>,
            CPointer<_cef_view_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Add a child View at the specified |index|. If |index| matches the result
    /// of GetChildCount() then the View will be added at the end.
    ///
    //   void(CEF_CALLBACK* add_child_view_at)(struct _cef_panel_t* self,
    //                                         struct _cef_view_t* view,
    //                                         int index);
    public var add_child_view_at: CFunc<(self: CPointer<_cef_panel_t>, view: CPointer<_cef_view_t>, index: Int32) -> Unit> = CFunc<(CPointer<_cef_panel_t>,
            CPointer<_cef_view_t>, Int32) -> Unit>(CPointer<Int8>())
    ///
    /// Move the child View to the specified |index|. A negative value for |index|
    /// will move the View to the end.
    ///
    //   void(CEF_CALLBACK* reorder_child_view)(struct _cef_panel_t* self,
    //                                          struct _cef_view_t* view,
    //                                          int index);
    public var reorder_child_view: CFunc<(self: CPointer<_cef_panel_t>, view: CPointer<_cef_view_t>, index: Int32) -> Unit> = CFunc<(CPointer<_cef_panel_t>,
            CPointer<_cef_view_t>, Int32) -> Unit>(CPointer<Int8>())
    ///
    /// Remove a child View. The View can then be added to another Panel.
    /// void(CEF_CALLBACK* remove_child_view)(struct _cef_panel_t* self, struct _cef_view_t* view);
    public var remove_child_view: CFunc<(self: CPointer<_cef_panel_t>, view: CPointer<_cef_view_t>) -> Unit> = CFunc<(CPointer<_cef_panel_t>,
            CPointer<_cef_view_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Remove all child Views. The removed Views will be deleted if the client
    /// holds no references to them.
    /// void(CEF_CALLBACK* remove_all_child_views)(struct _cef_panel_t* self);
    public var remove_all_child_views: CFunc<(self: CPointer<_cef_panel_t>) -> Unit> = CFunc<(CPointer<_cef_panel_t>) -> Unit>(
        CPointer<Int8>())
    ///
    /// Returns the number of child Views.
    /// size_t(CEF_CALLBACK* get_child_view_count)(struct _cef_panel_t* self);
    public var get_child_view_count: CFunc<(self: CPointer<_cef_panel_t>) -> UIntNative> = CFunc<(CPointer<_cef_panel_t>) -> UIntNative>(
        CPointer<Int8>())
    ///
    /// Returns the child View at the specified |index|.
    /// struct _cef_view_t*(CEF_CALLBACK* get_child_view_at)(struct _cef_panel_t* self, int index);
    public var get_child_view_at: CFunc<(self: CPointer<_cef_panel_t>, index: Int32) -> CPointer<_cef_view_t>> = CFunc<(CPointer<_cef_panel_t>,
            Int32) -> CPointer<_cef_view_t>>(CPointer<Int8>())
}

public type cef_panel_t = _cef_panel_t
///
/// Create a new Panel.
///
// CEF_EXPORT cef_panel_t* cef_panel_create(
//     struct _cef_panel_delegate_t* delegate);
