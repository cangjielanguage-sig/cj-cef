package cef.ffi
///
/// A Textfield supports editing of text. This control is custom rendered with
/// no platform-specific code. Methods must be called on the browser process UI
/// thread unless otherwise indicated.
@C
public struct _cef_textfield_t {
    ///
    /// Base structure.
    ///  cef_view_t base;
    public var base: cef_view_t = cef_view_t()
    ///
    /// Sets whether the text will be displayed as asterisks.
    /// void(CEF_CALLBACK* set_password_input)(struct _cef_textfield_t* self, int password_input);
    public var set_password_input: CFunc<(self: CPointer<_cef_textfield_t>, password_input: Int32) -> Unit> = CFunc<(self: CPointer<_cef_textfield_t>,
            password_input: Int32) -> Unit>(CPointer<Int8>())
    ///
    /// Returns true (1) if the text will be displayed as asterisks.
    /// int(CEF_CALLBACK* is_password_input)(struct _cef_textfield_t* self);
    public var is_password_input: CFunc<(self: CPointer<_cef_textfield_t>) -> Int32> = CFunc<(self: CPointer<_cef_textfield_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Sets whether the text will read-only.
    /// void(CEF_CALLBACK* set_read_only)(struct _cef_textfield_t* self, int read_only);
    public var set_read_only: CFunc<(self: CPointer<_cef_textfield_t>, read_only: Int32) -> Unit> = CFunc<(self: CPointer<_cef_textfield_t>,
            read_only: Int32) -> Unit>(CPointer<Int8>())
    ///
    /// Returns true (1) if the text is read-only.
    /// int(CEF_CALLBACK* is_read_only)(struct _cef_textfield_t* self);
    public var is_read_only: CFunc<(self: CPointer<_cef_textfield_t>) -> Int32> = CFunc<(self: CPointer<_cef_textfield_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns the currently displayed text.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_text)(struct _cef_textfield_t* self);
    public var get_text: CFunc<(self: CPointer<_cef_textfield_t>) -> cef_string_userfree_t> = CFunc<(self: CPointer<_cef_textfield_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Sets the contents to |text|. The cursor will be moved to end of the text
    /// if the current position is outside of the text range.
    /// void(CEF_CALLBACK* set_text)(struct _cef_textfield_t* self, const cef_string_t* text);
    public var set_text: CFunc<(self: CPointer<_cef_textfield_t>, text: CPointer<cef_string_t>) -> Unit> = CFunc<(self: CPointer<_cef_textfield_t>,
            text: CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Appends |text| to the previously-existing text.
    /// void(CEF_CALLBACK* append_text)(struct _cef_textfield_t* self, const cef_string_t* text);
    public var append_text: CFunc<(self: CPointer<_cef_textfield_t>, text: CPointer<cef_string_t>) -> Unit> = CFunc<(self: CPointer<_cef_textfield_t>,
            text: CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Inserts |text| at the current cursor position replacing any selected text.
    /// void(CEF_CALLBACK* insert_or_replace_text)(struct _cef_textfield_t* self, const cef_string_t* text);
    public var insert_or_replace_text: CFunc<(self: CPointer<_cef_textfield_t>, text: CPointer<cef_string_t>) -> Unit> = CFunc<(self: CPointer<_cef_textfield_t>,
            text: CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Returns true (1) if there is any selected text.
    /// int(CEF_CALLBACK* has_selection)(struct _cef_textfield_t* self);
    public var has_selection: CFunc<(self: CPointer<_cef_textfield_t>) -> Int32> = CFunc<(self: CPointer<_cef_textfield_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns the currently selected text.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_selected_text)(struct _cef_textfield_t* self);
    public var get_selected_text: CFunc<(self: CPointer<_cef_textfield_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_textfield_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Selects all text. If |reversed| is true (1) the range will end at the
    /// logical beginning of the text; this generally shows the leading portion of
    /// text that overflows its display area.
    /// void(CEF_CALLBACK* select_all)(struct _cef_textfield_t* self, int reversed);
    public var select_all: CFunc<(self: CPointer<_cef_textfield_t>, reversed: Int32) -> Unit> = CFunc<(CPointer<_cef_textfield_t>,
            Int32) -> Unit>(CPointer<Int8>())
    ///
    /// Clears the text selection and sets the caret to the end.
    /// void(CEF_CALLBACK* clear_selection)(struct _cef_textfield_t* self);
    public var clear_selection: CFunc<(self: CPointer<_cef_textfield_t>) -> Unit> = CFunc<(CPointer<_cef_textfield_t>) -> Unit>(
        CPointer<Int8>())
    ///
    /// Returns the selected logical text range.
    /// cef_range_t(CEF_CALLBACK* get_selected_range)(struct _cef_textfield_t* self);
    public var get_selected_range: CFunc<(self: CPointer<_cef_textfield_t>) -> cef_range_t> = CFunc<(CPointer<_cef_textfield_t>) -> cef_range_t>(
        CPointer<Int8>())
    ///
    /// Selects the specified logical text range.
    /// void(CEF_CALLBACK* select_range)(struct _cef_textfield_t* self, const cef_range_t* range);
    public var select_range: CFunc<(self: CPointer<_cef_textfield_t>, range: CPointer<cef_range_t>) -> Unit> = CFunc<(CPointer<_cef_textfield_t>,
            CPointer<cef_range_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Returns the current cursor position.
    /// size_t(CEF_CALLBACK* get_cursor_position)(struct _cef_textfield_t* self);
    public var get_cursor_position: CFunc<(self: CPointer<_cef_textfield_t>) -> UIntNative> = CFunc<(CPointer<_cef_textfield_t>) -> UIntNative>(
        CPointer<Int8>())
    ///
    /// Sets the text color.
    ///  void(CEF_CALLBACK* set_text_color)(struct _cef_textfield_t* self, cef_color_t color);
    public var set_text_color: CFunc<(self: CPointer<_cef_textfield_t>, color: UIntNative) -> Unit> = CFunc<(CPointer<_cef_textfield_t>,
            UIntNative) -> Unit>(CPointer<Int8>())
    ///
    /// Returns the text color.
    /// cef_color_t(CEF_CALLBACK* get_text_color)(struct _cef_textfield_t* self);
    public var get_text_color: CFunc<(self: CPointer<_cef_textfield_t>) -> cef_color_t> = CFunc<(CPointer<_cef_textfield_t>) -> cef_color_t>(
        CPointer<Int8>())
    ///
    /// Sets the selection text color.
    /// void(CEF_CALLBACK* set_selection_text_color)(struct _cef_textfield_t* self, cef_color_t color);
    public var set_selection_text_color: CFunc<(self: CPointer<_cef_textfield_t>, color: cef_color_t) -> Unit> = CFunc<(CPointer<_cef_textfield_t>,
            cef_color_t) -> Unit>(CPointer<Int8>())
    ///
    /// Returns the selection text color.
    /// cef_color_t(CEF_CALLBACK* get_selection_text_color)(struct _cef_textfield_t* self);
    public var get_selection_text_color: CFunc<(self: CPointer<_cef_textfield_t>) -> cef_color_t> = CFunc<(CPointer<_cef_textfield_t>) -> cef_color_t>(
        CPointer<Int8>())
    ///
    /// Sets the selection background color.
    ///
    //   void(CEF_CALLBACK* set_selection_background_color)(
    //       struct _cef_textfield_t* self,
    //       cef_color_t color);
    public var set_selection_background_color: CFunc<(self: CPointer<_cef_textfield_t>, color: cef_color_t) -> Unit> = CFunc<(CPointer<_cef_textfield_t>,
            cef_color_t) -> Unit>(CPointer<Int8>())
    ///
    /// Returns the selection background color.
    ///  cef_color_t(CEF_CALLBACK* get_selection_background_color)(struct _cef_textfield_t* self);
    public var get_selection_background_color: CFunc<(self: CPointer<_cef_textfield_t>) -> cef_color_t> = CFunc<(CPointer<_cef_textfield_t>) -> cef_color_t>(
        CPointer<Int8>())
    ///
    /// Sets the font list. The format is "<FONT_FAMILY_LIST>,[STYLES] <SIZE>",
    /// where:
    /// - FONT_FAMILY_LIST is a comma-separated list of font family names,
    /// - STYLES is an optional space-separated list of style names (case-
    ///   sensitive "Bold" and "Italic" are supported), and
    /// - SIZE is an integer font size in pixels with the suffix "px".
    ///
    /// Here are examples of valid font description strings:
    /// - "Arial, Helvetica, Bold Italic 14px"
    /// - "Arial, 14px"
    /// void(CEF_CALLBACK* set_font_list)(struct _cef_textfield_t* self, const cef_string_t* font_list);
    public var set_font_list: CFunc<(self: CPointer<_cef_textfield_t>, font_list: CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_textfield_t>,
            CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Applies |color| to the specified |range| without changing the default
    /// color. If |range| is NULL the color will be set on the complete text
    /// contents.
    ///
    //   void(CEF_CALLBACK* apply_text_color)(struct _cef_textfield_t* self,
    //                                        cef_color_t color,
    //                                        const cef_range_t* range);
    public var apply_text_color: CFunc<(self: CPointer<_cef_textfield_t>, color: cef_color_t, range: CPointer<cef_range_t>) -> Unit> = CFunc<(CPointer<_cef_textfield_t>,
            cef_color_t, CPointer<cef_range_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Applies |style| to the specified |range| without changing the default
    /// style. If |add| is true (1) the style will be added, otherwise the style
    /// will be removed. If |range| is NULL the style will be set on the complete
    /// text contents.
    ///
    //   void(CEF_CALLBACK* apply_text_style)(struct _cef_textfield_t* self,
    //                                        cef_text_style_t style,
    //                                        int add,
    //                                        const cef_range_t* range);
    public var apply_text_style: CFunc<(self: CPointer<_cef_textfield_t>, style: cef_text_style_t, add: IntNative, range: CPointer<cef_range_t>) -> Unit> = CFunc<(CPointer<_cef_textfield_t>,
            cef_text_style_t, IntNative, CPointer<cef_range_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Returns true (1) if the action associated with the specified command id is
    /// enabled. See additional comments on execute_command().
    ///
    //   int(CEF_CALLBACK* is_command_enabled)(struct _cef_textfield_t* self,
    //                                         cef_text_field_commands_t command_id);
    public var is_command_enabled: CFunc<(self: CPointer<_cef_textfield_t>, command_id: cef_text_field_commands_t) -> Int32> = CFunc<(CPointer<_cef_textfield_t>,
            cef_text_field_commands_t) -> Int32>(CPointer<Int8>())
    ///
    /// Performs the action associated with the specified command id.
    ///
    //   void(CEF_CALLBACK* execute_command)(struct _cef_textfield_t* self,
    //                                       cef_text_field_commands_t command_id);
    public var execute_command: CFunc<(self: CPointer<_cef_textfield_t>, command_id: cef_text_field_commands_t) -> Unit> = CFunc<(CPointer<_cef_textfield_t>,
            cef_text_field_commands_t) -> Unit>(CPointer<Int8>())
    ///
    /// Clears Edit history.
    /// void(CEF_CALLBACK* clear_edit_history)(struct _cef_textfield_t* self);
    public var clear_edit_history: CFunc<(self: CPointer<_cef_textfield_t>) -> Unit> = CFunc<(CPointer<_cef_textfield_t>) -> Unit>(
        CPointer<Int8>())
    ///
    /// Sets the placeholder text that will be displayed when the Textfield is
    /// NULL.
    /// void(CEF_CALLBACK* set_placeholder_text)(struct _cef_textfield_t* self, const cef_string_t* text);
    public var set_placeholder_text: CFunc<(self: CPointer<_cef_textfield_t>, text: CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_textfield_t>,
            CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Returns the placeholder text that will be displayed when the Textfield is
    /// NULL.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_placeholder_text)(struct _cef_textfield_t* self);
    public var get_placeholder_text: CFunc<(self: CPointer<_cef_textfield_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_textfield_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Sets the placeholder text color.
    /// void(CEF_CALLBACK* set_placeholder_text_color)(struct _cef_textfield_t* self, cef_color_t color);
    public var set_placeholder_text_color: CFunc<(self: CPointer<_cef_textfield_t>, color: cef_color_t) -> Unit> = CFunc<(CPointer<_cef_textfield_t>,
            cef_color_t) -> Unit>(CPointer<Int8>())
    ///
    /// Set the accessible name that will be exposed to assistive technology (AT).
    ///
    //   void(CEF_CALLBACK* set_accessible_name)(struct _cef_textfield_t* self,
    //                                           const cef_string_t* name);
    public var set_accessible_name: CFunc<(self: CPointer<_cef_textfield_t>, name: CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_textfield_t>,
            CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
}

public type cef_textfield_t = _cef_textfield_t
/// Create a new Textfield.
///
// CEF_EXPORT cef_textfield_t* cef_textfield_create(
//     struct _cef_textfield_delegate_t* delegate);
