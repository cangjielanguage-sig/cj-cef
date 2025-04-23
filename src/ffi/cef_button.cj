package cef.ffi
///
/// A View representing a button. Depending on the specific type, the button
/// could be implemented by a native control or custom rendered. Methods must be
/// called on the browser process UI thread unless otherwise indicated.
@C
public struct _cef_button_t {
    ///
    /// Base structure.
    ///cef_view_t base;
    public var base: cef_view_t = cef_view_t()

    ///
    /// Returns this Button as a LabelButton or NULL if this is not a LabelButton.
    ///
    ///
    /// Returns this Button as a LabelButton or NULL if this is not a LabelButton.
    /// struct _cef_label_button_t*(CEF_CALLBACK* as_label_button)(struct _cef_button_t* self);
    public var as_label_button: CFunc<(self: CPointer<_cef_button_t>) -> CPointer<_cef_label_button_t>> = CFunc<(CPointer<_cef_button_t>) -> CPointer<_cef_label_button_t>>(
        CPointer<Int8>())
    ///
    /// Sets the current display state of the Button.
    /// void(CEF_CALLBACK* set_state)(struct _cef_button_t* self, cef_button_state_t state);
    public var set_state: CFunc<(self: CPointer<_cef_button_t>, state: cef_button_state_t) -> Unit> = CFunc<(CPointer<_cef_button_t>,
            cef_button_state_t) -> Unit>(CPointer<Int8>())
    ///
    /// Returns the current display state of the Button.
    /// cef_button_state_t(CEF_CALLBACK* get_state)(struct _cef_button_t* self);
    public var get_state: CFunc<(self: CPointer<_cef_button_t>) -> cef_button_state_t> = CFunc<(CPointer<_cef_button_t>) -> cef_button_state_t>(
        CPointer<Int8>())
    ///
    /// Sets the Button will use an ink drop effect for displaying state changes.
    /// void(CEF_CALLBACK* set_ink_drop_enabled)(struct _cef_button_t* self,  int enabled);
    public var set_ink_drop_enabled: CFunc<(self: CPointer<_cef_button_t>, enabled: Int) -> Unit> = CFunc<(CPointer<_cef_button_t>,
            Int) -> Unit>(CPointer<Int8>())
    ///
    /// Sets the tooltip text that will be displayed when the user hovers the
    /// mouse cursor over the Button.
    /// void(CEF_CALLBACK* set_tooltip_text)(struct _cef_button_t* self, const cef_string_t* tooltip_text);
    public var set_tooltip_text: CFunc<(self: CPointer<_cef_button_t>, tooltip_text: CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_button_t>,
            CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Sets the accessible name that will be exposed to assistive technology
    /// (AT).
    /// void(CEF_CALLBACK* set_accessible_name)(struct _cef_button_t* self, const cef_string_t* name);
    public var set_accessible_name: CFunc<(self: CPointer<_cef_button_t>, name: CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_button_t>,
            CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
}

public type cef_button_t = _cef_button_t
