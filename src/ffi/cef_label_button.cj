package cef.ffi

///
/// LabelButton is a button with optional text and/or icon. Methods must be
/// called on the browser process UI thread unless otherwise indicated.
@C
public struct _cef_label_button_t {
    ///
    /// Base structure.
    /// cef_button_t base;
    public var base: cef_button_t = cef_button_t()
    ///
    /// Returns this LabelButton as a MenuButton or NULL if this is not a
    /// MenuButton.
    /// struct _cef_menu_button_t*(CEF_CALLBACK* as_menu_button)(struct _cef_label_button_t* self);
    public var as_menu_button: CFunc<(self: CPointer<_cef_label_button_t>) -> CPointer<_cef_menu_button_t>> = CFunc<(CPointer<_cef_label_button_t>) -> CPointer<_cef_menu_button_t>>(
        CPointer<Int8>())
    ///
    /// Sets the text shown on the LabelButton. By default |text| will also be
    /// used as the accessible name.
    ///  void(CEF_CALLBACK* set_text)(struct _cef_label_button_t* self, const cef_string_t* text);
    public var set_text: CFunc<(self: CPointer<_cef_label_button_t>, text: CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_label_button_t>,
            CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Returns the text shown on the LabelButton.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    //  cef_string_userfree_t(CEF_CALLBACK* get_text)(struct _cef_label_button_t* self);
    public var get_text: CFunc<(CPointer<_cef_label_button_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_label_button_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Sets the image shown for |button_state|. When this Button is drawn if no
    /// image exists for the current state then the image for
    /// CEF_BUTTON_STATE_NORMAL, if any, will be shown.
    ///
    //   void(CEF_CALLBACK* set_image)(struct _cef_label_button_t* self,
    //                                 cef_button_state_t button_state,
    //                                 struct _cef_image_t* image);
    public var set_image: CFunc<(self: CPointer<_cef_label_button_t>, button_state: cef_button_state_t, image: CPointer<_cef_image_t>) -> Unit> = CFunc<(CPointer<_cef_label_button_t>,
            cef_button_state_t, CPointer<_cef_image_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Returns the image shown for |button_state|. If no image exists for that
    /// state then the image for CEF_BUTTON_STATE_NORMAL will be returned.
    ///
    //   struct _cef_image_t*(CEF_CALLBACK* get_image)(
    //       struct _cef_label_button_t* self,
    //       cef_button_state_t button_state);
    public var get_image: CFunc<(self: CPointer<_cef_label_button_t>, button_state: cef_button_state_t) -> CPointer<_cef_image_t>> = CFunc<(CPointer<_cef_label_button_t>,
            cef_button_state_t) -> CPointer<_cef_image_t>>(CPointer<Int8>())
    ///
    /// Sets the text color shown for the specified button |for_state| to |color|.
    ///
    //   void(CEF_CALLBACK* set_text_color)(struct _cef_label_button_t* self,
    //                                      cef_button_state_t for_state,
    //                                      cef_color_t color);
    public var set_text_color: CFunc<(self: CPointer<_cef_label_button_t>, for_state: cef_button_state_t, color: cef_color_t) -> Unit> = CFunc<(CPointer<_cef_label_button_t>,
            cef_button_state_t, cef_color_t) -> Unit>(CPointer<Int8>())
    ///
    /// Sets the text colors shown for the non-disabled states to |color|.
    ///
    //   void(CEF_CALLBACK* set_enabled_text_colors)(struct _cef_label_button_t* self,
    //                                               cef_color_t color);
    public var set_enabled_text_colors: CFunc<(self: CPointer<_cef_label_button_t>, color: cef_color_t) -> Unit> = CFunc<(CPointer<_cef_label_button_t>,
            cef_color_t) -> Unit>(CPointer<Int8>())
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
    ///
    //   void(CEF_CALLBACK* set_font_list)(struct _cef_label_button_t* self,
    //                                     const cef_string_t* font_list);
    public var set_font_list: CFunc<(self: CPointer<_cef_label_button_t>, font_list: CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_label_button_t>,
            CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Sets the horizontal alignment; reversed in RTL. Default is
    /// CEF_HORIZONTAL_ALIGNMENT_CENTER.
    ///
    //   void(CEF_CALLBACK* set_horizontal_alignment)(
    //       struct _cef_label_button_t* self,
    //       cef_horizontal_alignment_t alignment);
    public var set_horizontal_alignment: CFunc<(self: CPointer<_cef_label_button_t>, alignment: cef_horizontal_alignment_t) -> Unit> = CFunc<(CPointer<_cef_label_button_t>,
            cef_horizontal_alignment_t) -> Unit>(CPointer<Int8>())
    ///
    /// Reset the minimum size of this LabelButton to |size|.
    ///
    //   void(CEF_CALLBACK* set_minimum_size)(struct _cef_label_button_t* self,
    //                                        const cef_size_t* size);
    public var set_minimum_size: CFunc<(self: CPointer<_cef_label_button_t>, size: CPointer<cef_size_t>) -> Unit> = CFunc<(CPointer<_cef_label_button_t>,
            CPointer<cef_size_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Reset the maximum size of this LabelButton to |size|.
    ///
    //   void(CEF_CALLBACK* set_maximum_size)(struct _cef_label_button_t* self,
    //                                        const cef_size_t* size);
    public var set_maximum_size: CFunc<(self: CPointer<_cef_label_button_t>, size: CPointer<cef_size_t>) -> Unit> = CFunc<(CPointer<_cef_label_button_t>,
            CPointer<cef_size_t>) -> Unit>(CPointer<Int8>())
}

public type cef_label_button_t = _cef_label_button_t

///
/// Create a new LabelButton. A |delegate| must be provided to handle the button
/// click. |text| will be shown on the LabelButton and used as the default
/// accessible name.
///
// CEF_EXPORT cef_label_button_t* cef_label_button_create(
//     struct _cef_button_delegate_t* delegate,
//     const cef_string_t* text);
