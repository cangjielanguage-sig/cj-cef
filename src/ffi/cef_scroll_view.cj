package cef.ffi

///
/// A ScrollView will show horizontal and/or vertical scrollbars when necessary
/// based on the size of the attached content view. Methods must be called on
/// the browser process UI thread unless otherwise indicated.
@C
public struct _cef_scroll_view_t {
    ///
    /// Base structure.
    /// cef_view_t base;
    public var base: cef_view_t = cef_view_t()
    ///
    /// Set the content View. The content View must have a specified size (e.g.
    /// via cef_view_t::SetBounds or cef_view_delegate_t::GetPreferredSize).
    ///void(CEF_CALLBACK* set_content_view)(struct _cef_scroll_view_t* self, struct _cef_view_t* view);
    public var set_content_view: CFunc<(self: CPointer<_cef_scroll_view_t>, view: CPointer<_cef_view_t>) -> Unit> = CFunc<(CPointer<_cef_scroll_view_t>,
            CPointer<_cef_view_t>) -> Unit>(CPointer<Int8>())

    ///
    /// Returns the content View.
    ///  struct _cef_view_t*(CEF_CALLBACK* get_content_view)(struct _cef_scroll_view_t* self);
    public var get_content_view: CFunc<(self: CPointer<_cef_scroll_view_t>) -> CPointer<_cef_view_t>> = CFunc<(CPointer<_cef_scroll_view_t>) -> CPointer<_cef_view_t>>(
        CPointer<Int8>())
    ///
    /// Returns the visible region of the content View.
    /// cef_rect_t(CEF_CALLBACK* get_visible_content_rect)(struct _cef_scroll_view_t* self);
    public var get_visible_content_rect: CFunc<(self: CPointer<_cef_scroll_view_t>) -> cef_rect_t> = CFunc<(CPointer<_cef_scroll_view_t>) -> cef_rect_t>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if the horizontal scrollbar is currently showing.
    /// int(CEF_CALLBACK* has_horizontal_scrollbar)(struct _cef_scroll_view_t* self);
    public var has_horizontal_scrollbar: CFunc<(self: CPointer<_cef_scroll_view_t>) -> Int32> = CFunc<(self: CPointer<_cef_scroll_view_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns the height of the horizontal scrollbar.
    /// int(CEF_CALLBACK* get_horizontal_scrollbar_height)(struct _cef_scroll_view_t* self);
    public var get_horizontal_scrollbar_height: CFunc<(self: CPointer<_cef_scroll_view_t>) -> Int32> = CFunc<(self: CPointer<_cef_scroll_view_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if the vertical scrollbar is currently showing.
    /// int(CEF_CALLBACK* has_vertical_scrollbar)(struct _cef_scroll_view_t* self);
    public var has_vertical_scrollbar: CFunc<(self: CPointer<_cef_scroll_view_t>) -> Int32> = CFunc<(self: CPointer<_cef_scroll_view_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns the width of the vertical scrollbar.
    /// int(CEF_CALLBACK* get_vertical_scrollbar_width)(struct _cef_scroll_view_t* self);
    public var get_vertical_scrollbar_width: CFunc<(self: CPointer<_cef_scroll_view_t>) -> Int32> = CFunc<(self: CPointer<_cef_scroll_view_t>) -> Int32>(
        CPointer<Int8>())
}

public type cef_scroll_view_t = _cef_scroll_view_t
///
/// Create a new ScrollView.
///
// CEF_EXPORT cef_scroll_view_t* cef_scroll_view_create(
//     struct _cef_view_delegate_t* delegate);
