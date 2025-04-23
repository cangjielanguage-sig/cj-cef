package cef.ffi

///
/// Implement this structure to handle Panel events. The functions of this
/// structure will be called on the browser process UI thread unless otherwise
/// indicated.
@C
public struct _cef_panel_delegate_t {
    ///
    /// Base structure.
    /// cef_view_delegate_t base;
    public var base: cef_view_delegate_t = cef_view_delegate_t()
}

public type cef_panel_delegate_t = _cef_panel_delegate_t
