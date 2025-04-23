package cef.ffi
///
/// A simple Layout that causes the associated Panel's one child to be sized to
/// match the bounds of its parent. Methods must be called on the browser
/// process UI thread unless otherwise indicated.
@C
public struct _cef_fill_layout_t {
    ///
    /// Base structure.
    /// cef_layout_t base;
    public var base: cef_layout_t = cef_layout_t()
}

public type cef_fill_layout_t = _cef_fill_layout_t
