package cef.ffi

///
/// MenuButton is a button with optional text, icon and/or menu marker that
/// shows a menu when clicked with the left mouse button. All size and position
/// values are in density independent pixels (DIP) unless otherwise indicated.
/// Methods must be called on the browser process UI thread unless otherwise
/// indicated.
@C
public struct _cef_menu_button_t {
    ///
    /// Base structure.
    /// cef_label_button_t base;
    public var base: cef_label_button_t = _cef_label_button_t()
    ///
    /// Show a menu with contents |menu_model|. |screen_point| specifies the menu
    /// position in screen coordinates. |anchor_position| specifies how the menu
    /// will be anchored relative to |screen_point|. This function should be
    /// called from cef_menu_button_delegate_t::on_menu_button_pressed().
    ///
    // void(CEF_CALLBACK* show_menu)(struct _cef_menu_button_t* self,
    //                               struct _cef_menu_model_t* menu_model,
    //                               const cef_point_t* screen_point,
    //                               cef_menu_anchor_position_t anchor_position);
    public var show_menu: CFunc<(self: CPointer<_cef_menu_button_t>, menu_model: _cef_menu_model_t, screen_point: cef_point_t,
        anchor_position: cef_menu_anchor_position_t) -> Unit> = CFunc<(CPointer<_cef_menu_button_t>, _cef_menu_model_t,
            cef_point_t, cef_menu_anchor_position_t) -> Unit>(CPointer<Int8>())
    ///
    /// Show the menu for this button. Results in a call to
    /// cef_menu_button_delegate_t::on_menu_button_pressed().
    /// void(CEF_CALLBACK* trigger_menu)(struct _cef_menu_button_t* self);
    public var trigger_menu: CFunc<(CPointer<_cef_menu_button_t>) -> Unit> = CFunc<(CPointer<_cef_menu_button_t>) -> Unit>(
        CPointer<Int8>())
}

public type cef_menu_button_t = _cef_menu_button_t

///
/// Create a new MenuButton. A |delegate| must be provided to call show_menu()
/// when the button is clicked. |text| will be shown on the MenuButton and used
/// as the default accessible name. If |with_frame| is true (1) the button will
/// have a visible frame at all times, center alignment, additional padding and
/// a default minimum size of 70x33 DIP. If |with_frame| is false (0) the button
/// will only have a visible frame on hover/press, left alignment, less padding
/// and no default minimum size.
///
// CEF_EXPORT cef_menu_button_t* cef_menu_button_create(
//     struct _cef_menu_button_delegate_t* delegate,
//     const cef_string_t* text);
