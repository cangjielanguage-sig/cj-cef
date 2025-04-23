package cef.ffi

///
/// A View is a rectangle within the views View hierarchy. It is the base
/// structure for all Views. All size and position values are in density
/// independent pixels (DIP) unless otherwise indicated. Methods must be called
/// on the browser process UI thread unless otherwise indicated.
@C
public struct _cef_view_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Returns this View as a BrowserView or NULL if this is not a BrowserView.
    /// struct _cef_browser_view_t*(CEF_CALLBACK* as_browser_view)(struct _cef_view_t* self);
    public var as_browser_view: CFunc<(self: CPointer<_cef_view_t>) -> CPointer<_cef_browser_view_t>> = CFunc<(self: CPointer<_cef_view_t>) -> CPointer<_cef_browser_view_t>>(
        CPointer<Int8>())
    ///
    /// Returns this View as a Button or NULL if this is not a Button.
    /// struct _cef_button_t*(CEF_CALLBACK* as_button)(struct _cef_view_t* self);
    public var as_button: CFunc<(self: CPointer<_cef_view_t>) -> CPointer<_cef_button_t>> = CFunc<(self: CPointer<_cef_view_t>) -> CPointer<_cef_button_t>>(
        CPointer<Int8>())
    ///
    /// Returns this View as a Panel or NULL if this is not a Panel.
    /// struct _cef_panel_t*(CEF_CALLBACK* as_panel)(struct _cef_view_t* self);
    public var as_panel: CFunc<(self: CPointer<_cef_view_t>) -> CPointer<_cef_panel_t>> = CFunc<(self: CPointer<_cef_view_t>) -> CPointer<_cef_panel_t>>(
        CPointer<Int8>())
    ///
    /// Returns this View as a ScrollView or NULL if this is not a ScrollView.
    /// struct _cef_scroll_view_t*(CEF_CALLBACK* as_scroll_view)(struct _cef_view_t* self);
    public var as_scroll_view: CFunc<(self: CPointer<_cef_view_t>) -> CPointer<_cef_scroll_view_t>> = CFunc<(self: CPointer<_cef_view_t>) -> CPointer<_cef_scroll_view_t>>(
        CPointer<Int8>())
    ///
    /// Returns this View as a Textfield or NULL if this is not a Textfield.
    /// struct _cef_textfield_t*(CEF_CALLBACK* as_textfield)(struct _cef_view_t* self);
    public var as_textfield: CFunc<(self: CPointer<_cef_view_t>) -> CPointer<_cef_textfield_t>> = CFunc<(self: CPointer<_cef_view_t>) -> CPointer<_cef_textfield_t>>(
        CPointer<Int8>())
    ///
    /// Returns the type of this View as a string. Used primarily for testing
    /// purposes.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_type_string)(struct _cef_view_t* self);
    public var get_type_string: CFunc<(self: CPointer<_cef_view_t>) -> cef_string_userfree_t> = CFunc<(self: CPointer<_cef_view_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns a string representation of this View which includes the type and
    /// various type-specific identifying attributes. If |include_children| is
    /// true (1) any child Views will also be included. Used primarily for testing
    /// purposes.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* to_string)(struct _cef_view_t* self, int include_children);
    public var to_string: CFunc<(self: CPointer<_cef_view_t>, include_children: Int32) -> cef_string_userfree_t> = CFunc<(self: CPointer<_cef_view_t>,
            include_children: Int32) -> cef_string_userfree_t>(CPointer<Int8>())
    ///
    /// Returns true (1) if this View is valid.
    /// int(CEF_CALLBACK* is_valid)(struct _cef_view_t* self);
    public var is_valid: CFunc<(self: CPointer<_cef_view_t>) -> Int32> = CFunc<(self: CPointer<_cef_view_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if this View is currently attached to another View. A
    /// View can only be attached to one View at a time.
    /// int(CEF_CALLBACK* is_attached)(struct _cef_view_t* self);
    public var is_attached: CFunc<(self: CPointer<_cef_view_t>) -> Int32> = CFunc<(self: CPointer<_cef_view_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if this View is the same as |that| View.
    /// int(CEF_CALLBACK* is_same)(struct _cef_view_t* self, struct _cef_view_t* that);
    public var is_same: CFunc<(self: CPointer<_cef_view_t>, that: CPointer<_cef_view_t>) -> Int32> = CFunc<(self: CPointer<_cef_view_t>,
            that: CPointer<_cef_view_t>) -> Int32>(CPointer<Int8>())
    ///
    /// Returns the delegate associated with this View, if any.
    /// struct _cef_view_delegate_t*(CEF_CALLBACK* get_delegate)(struct _cef_view_t* self);
    public var get_delegate: CFunc<(self: CPointer<_cef_view_t>) -> CPointer<_cef_view_delegate_t>> = CFunc<(self: CPointer<_cef_view_t>) -> CPointer<_cef_view_delegate_t>>(
        CPointer<Int8>())
    ///
    /// Returns the top-level Window hosting this View, if any.
    /// struct _cef_window_t*(CEF_CALLBACK* get_window)(struct _cef_view_t* self);
    public var get_window: CFunc<(self: CPointer<_cef_view_t>) -> CPointer<_cef_window_t>> = CFunc<(self: CPointer<_cef_view_t>) -> CPointer<_cef_window_t>>(
        CPointer<Int8>())
    ///
    /// Returns the ID for this View.
    /// int(CEF_CALLBACK* get_id)(struct _cef_view_t* self);
    public var get_id: CFunc<(self: CPointer<_cef_view_t>) -> Int32> = CFunc<(self: CPointer<_cef_view_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Sets the ID for this View. ID should be unique within the subtree that you
    /// intend to search for it. 0 is the default ID for views.
    ///  void(CEF_CALLBACK* set_id)(struct _cef_view_t* self, int id);
    public var set_id: CFunc<(self: CPointer<_cef_view_t>, id: Int32) -> Unit> = CFunc<(self: CPointer<_cef_view_t>,
            id: Int32) -> Unit>(CPointer<Int8>())
    ///
    /// Returns the group id of this View, or -1 if not set.
    /// int(CEF_CALLBACK* get_group_id)(struct _cef_view_t* self);
    public var get_group_id: CFunc<(self: CPointer<_cef_view_t>) -> Int32> = CFunc<(self: CPointer<_cef_view_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// A group id is used to tag Views which are part of the same logical group.
    /// Focus can be moved between views with the same group using the arrow keys.
    /// The group id is immutable once it's set.
    /// void(CEF_CALLBACK* set_group_id)(struct _cef_view_t* self, int group_id);
    public var set_group_id: CFunc<(self: CPointer<_cef_view_t>, group_id: Int32) -> Unit> = CFunc<(self: CPointer<_cef_view_t>,
            group_id: Int32) -> Unit>(CPointer<Int8>())
    ///
    /// Returns the View that contains this View, if any.
    /// struct _cef_view_t*(CEF_CALLBACK* get_parent_view)(struct _cef_view_t* self);
    public var get_parent_view: CFunc<(self: CPointer<_cef_view_t>) -> CPointer<_cef_view_t>> = CFunc<(self: CPointer<_cef_view_t>) -> CPointer<_cef_view_t>>(
        CPointer<Int8>())
    ///
    /// Recursively descends the view tree starting at this View, and returns the
    /// first child that it encounters with the given ID. Returns NULL if no
    /// matching child view is found.
    /// struct _cef_view_t*(CEF_CALLBACK* get_view_for_id)(struct _cef_view_t* self, int id);
    public var get_view_for_id: CFunc<(self: CPointer<_cef_view_t>, id: Int32) -> CPointer<_cef_view_t>> = CFunc<(self: CPointer<_cef_view_t>,
            id: Int32) -> CPointer<_cef_view_t>>(CPointer<Int8>())
    ///
    /// Sets the bounds (size and position) of this View. |bounds| is in parent
    /// coordinates, or DIP screen coordinates if there is no parent.
    ///  void(CEF_CALLBACK* set_bounds)(struct _cef_view_t* self, const cef_rect_t* bounds);
    public var set_bounds: CFunc<(self: CPointer<_cef_view_t>, bounds: CPointer<cef_rect_t>) -> Unit> = CFunc<(self: CPointer<_cef_view_t>,
            bounds: CPointer<cef_rect_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Returns the bounds (size and position) of this View in parent coordinates,
    /// or DIP screen coordinates if there is no parent.
    /// cef_rect_t(CEF_CALLBACK* get_bounds)(struct _cef_view_t* self);
    public var get_bounds: CFunc<(self: CPointer<_cef_view_t>) -> cef_rect_t> = CFunc<(self: CPointer<_cef_view_t>) -> cef_rect_t>(
        CPointer<Int8>())
    ///
    /// Returns the bounds (size and position) of this View in DIP screen
    /// coordinates.
    /// cef_rect_t(CEF_CALLBACK* get_bounds_in_screen)(struct _cef_view_t* self);
    public var get_bounds_in_screen: CFunc<(self: CPointer<_cef_view_t>) -> cef_rect_t> = CFunc<(self: CPointer<_cef_view_t>) -> cef_rect_t>(
        CPointer<Int8>())
    ///
    /// Sets the size of this View without changing the position. |size| in parent
    /// coordinates, or DIP screen coordinates if there is no parent.
    /// void(CEF_CALLBACK* set_size)(struct _cef_view_t* self, const cef_size_t* size);
    public var set_size: CFunc<(self: CPointer<_cef_view_t>, size: CPointer<cef_size_t>) -> Unit> = CFunc<(CPointer<_cef_view_t>,
            CPointer<cef_size_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Returns the size of this View in parent coordinates, or DIP screen
    /// coordinates if there is no parent.
    /// cef_size_t(CEF_CALLBACK* get_size)(struct _cef_view_t* self);
    public var get_size: CFunc<(self: CPointer<_cef_view_t>) -> cef_size_t> = CFunc<(CPointer<_cef_view_t>) -> cef_size_t>(
        CPointer<Int8>())
    ///
    /// Sets the position of this View without changing the size. |position| is in
    /// parent coordinates, or DIP screen coordinates if there is no parent.
    /// void(CEF_CALLBACK* set_position)(struct _cef_view_t* self,  const cef_point_t* position);
    public var set_position: CFunc<(self: CPointer<_cef_view_t>, position: CPointer<cef_point_t>) -> Unit> = CFunc<(CPointer<_cef_view_t>,
            CPointer<cef_point_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Returns the position of this View. Position is in parent coordinates, or
    /// DIP screen coordinates if there is no parent.
    /// cef_point_t(CEF_CALLBACK* get_position)(struct _cef_view_t* self);
    public var get_position: CFunc<(self: CPointer<_cef_view_t>) -> cef_point_t> = CFunc<(CPointer<_cef_view_t>) -> cef_point_t>(
        CPointer<Int8>())
    ///
    /// Sets the insets for this View. |insets| is in parent coordinates, or DIP
    /// screen coordinates if there is no parent.
    /// void(CEF_CALLBACK* set_insets)(struct _cef_view_t* self, const cef_insets_t* insets);
    public var set_insets: CFunc<(self: CPointer<_cef_view_t>, insets: CPointer<cef_insets_t>) -> Unit> = CFunc<(CPointer<_cef_view_t>,
            CPointer<cef_insets_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Returns the insets for this View in parent coordinates, or DIP screen
    /// coordinates if there is no parent.
    /// cef_insets_t(CEF_CALLBACK* get_insets)(struct _cef_view_t* self);
    public var get_insets: CFunc<(self: CPointer<_cef_view_t>) -> cef_insets_t> = CFunc<(CPointer<_cef_view_t>) -> cef_insets_t>(
        CPointer<Int8>())
    ///
    /// Returns the size this View would like to be if enough space is available.
    /// Size is in parent coordinates, or DIP screen coordinates if there is no
    /// parent.
    /// cef_size_t(CEF_CALLBACK* get_preferred_size)(struct _cef_view_t* self);
    public var get_preferred_size: CFunc<(self: CPointer<_cef_view_t>) -> cef_size_t> = CFunc<(CPointer<_cef_view_t>) -> cef_size_t>(
        CPointer<Int8>())
    ///
    /// Size this View to its preferred size. Size is in parent coordinates, or
    /// DIP screen coordinates if there is no parent.
    ///  void(CEF_CALLBACK* size_to_preferred_size)(struct _cef_view_t* self);
    public var size_to_preferred_size: CFunc<(self: CPointer<_cef_view_t>) -> Unit> = CFunc<(CPointer<_cef_view_t>) -> Unit>(
        CPointer<Int8>())
    ///
    /// Returns the minimum size for this View. Size is in parent coordinates, or
    /// DIP screen coordinates if there is no parent.
    /// cef_size_t(CEF_CALLBACK* get_minimum_size)(struct _cef_view_t* self);
    public var get_minimum_size: CFunc<(self: CPointer<_cef_view_t>) -> cef_size_t> = CFunc<(CPointer<_cef_view_t>) -> cef_size_t>(
        CPointer<Int8>())
    ///
    /// Returns the maximum size for this View. Size is in parent coordinates, or
    /// DIP screen coordinates if there is no parent.
    ///  cef_size_t(CEF_CALLBACK* get_maximum_size)(struct _cef_view_t* self);
    public var get_maximum_size: CFunc<(self: CPointer<_cef_view_t>) -> cef_size_t> = CFunc<(CPointer<_cef_view_t>) -> cef_size_t>(
        CPointer<Int8>())
    ///
    /// Returns the height necessary to display this View with the provided width.
    /// int(CEF_CALLBACK* get_height_for_width)(struct _cef_view_t* self, int width);
    public var get_height_for_width: CFunc<(self: CPointer<_cef_view_t>, width: Int32) -> Int32> = CFunc<(CPointer<_cef_view_t>,
            Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Indicate that this View and all parent Views require a re-layout. This
    /// ensures the next call to layout() will propagate to this View even if the
    /// bounds of parent Views do not change.
    /// void(CEF_CALLBACK* invalidate_layout)(struct _cef_view_t* self);
    public var invalidate_layout: CFunc<(self: CPointer<_cef_view_t>) -> Unit> = CFunc<(CPointer<_cef_view_t>) -> Unit>(
        CPointer<Int8>())
    ///
    /// Sets whether this View is visible. Windows are hidden by default and other
    /// views are visible by default. This View and any parent views must be set
    /// as visible for this View to be drawn in a Window. If this View is set as
    /// hidden then it and any child views will not be drawn and, if any of those
    /// views currently have focus, then focus will also be cleared. Painting is
    /// scheduled as needed. If this View is a Window then calling this function
    /// is equivalent to calling the Window show() and hide() functions.
    ///  void(CEF_CALLBACK* set_visible)(struct _cef_view_t* self, int visible);
    public var set_visible: CFunc<(self: CPointer<_cef_view_t>, visible: Int32) -> Unit> = CFunc<(CPointer<_cef_view_t>,
            Int32) -> Unit>(CPointer<Int8>())
    ///
    /// Returns whether this View is visible. A view may be visible but still not
    /// drawn in a Window if any parent views are hidden. If this View is a Window
    /// then a return value of true (1) indicates that this Window is currently
    /// visible to the user on-screen. If this View is not a Window then call
    /// is_drawn() to determine whether this View and all parent views are visible
    /// and will be drawn.
    /// int(CEF_CALLBACK* is_visible)(struct _cef_view_t* self);
    public var is_visible: CFunc<(self: CPointer<_cef_view_t>) -> Int32> = CFunc<(CPointer<_cef_view_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns whether this View is visible and drawn in a Window. A view is
    /// drawn if it and all parent views are visible. If this View is a Window
    /// then calling this function is equivalent to calling is_visible().
    /// Otherwise, to determine if the containing Window is visible to the user
    /// on-screen call is_visible() on the Window.
    /// int(CEF_CALLBACK* is_drawn)(struct _cef_view_t* self);
    public var is_drawn: CFunc<(self: CPointer<_cef_view_t>) -> Int32> = CFunc<(CPointer<_cef_view_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Set whether this View is enabled. A disabled View does not receive
    /// keyboard or mouse inputs. If |enabled| differs from the current value the
    /// View will be repainted. Also, clears focus if the focused View is
    /// disabled.
    /// void(CEF_CALLBACK* set_enabled)(struct _cef_view_t* self, int enabled);
    public var set_enabled: CFunc<(self: CPointer<_cef_view_t>, enabled: Int32) -> Unit> = CFunc<(CPointer<_cef_view_t>,
            Int32) -> Unit>(CPointer<Int8>())
    ///
    /// Returns whether this View is enabled.
    /// int(CEF_CALLBACK* is_enabled)(struct _cef_view_t* self);
    public var is_enabled: CFunc<(self: CPointer<_cef_view_t>) -> Int32> = CFunc<(CPointer<_cef_view_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Sets whether this View is capable of taking focus. It will clear focus if
    /// the focused View is set to be non-focusable. This is false (0) by default
    /// so that a View used as a container does not get the focus.
    /// void(CEF_CALLBACK* set_focusable)(struct _cef_view_t* self, int focusable);
    public var set_focusable: CFunc<(self: CPointer<_cef_view_t>, focusable: Int32) -> Unit> = CFunc<(CPointer<_cef_view_t>,
            Int32) -> Unit>(CPointer<Int8>())
    ///
    /// Returns true (1) if this View is focusable, enabled and drawn.
    /// int(CEF_CALLBACK* is_focusable)(struct _cef_view_t* self);
    public var is_focusable: CFunc<(self: CPointer<_cef_view_t>) -> Int32> = CFunc<(CPointer<_cef_view_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Return whether this View is focusable when the user requires full keyboard
    /// access, even though it may not be normally focusable.
    /// int(CEF_CALLBACK* is_accessibility_focusable)(struct _cef_view_t* self);
    public var is_accessibility_focusable: CFunc<(self: CPointer<_cef_view_t>) -> Int32> = CFunc<(CPointer<_cef_view_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if this View has focus in the context of the containing
    /// Window. Check both this function and cef_window_t::IsActive to determine
    /// global keyboard focus.
    /// int(CEF_CALLBACK* has_focus)(struct _cef_view_t* self);
    public var has_focus: CFunc<(self: CPointer<_cef_view_t>) -> Int32> = CFunc<(CPointer<_cef_view_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Request focus for this View in the context of the containing Window. If
    /// this View is focusable it will become the focused View. Any focus changes
    /// while a Window is not active may be applied after that Window next becomes
    /// active.
    /// void(CEF_CALLBACK* request_focus)(struct _cef_view_t* self);
    public var request_focus: CFunc<(self: CPointer<_cef_view_t>) -> Unit> = CFunc<(CPointer<_cef_view_t>) -> Unit>(
        CPointer<Int8>())
    ///
    /// Sets the background color for this View. The background color will be
    /// automatically reset when cef_view_delegate_t::OnThemeChanged is called.
    /// void(CEF_CALLBACK* set_background_color)(struct _cef_view_t* self, cef_color_t color);
    public var set_background_color: CFunc<(self: CPointer<_cef_view_t>, color: Int32) -> Unit> = CFunc<(CPointer<_cef_view_t>,
            Int32) -> Unit>(CPointer<Int8>())
    ///
    /// Returns the background color for this View. If the background color is
    /// unset then the current `GetThemeColor(CEF_ColorPrimaryBackground)` value
    /// will be returned. If this View belongs to an overlay (created with
    /// cef_window_t::AddOverlayView), and the background color is unset, then a
    /// value of transparent (0) will be returned.
    /// cef_color_t(CEF_CALLBACK* get_background_color)(struct _cef_view_t* self);
    public var get_background_color: CFunc<(self: CPointer<_cef_view_t>) -> cef_color_t> = CFunc<(CPointer<_cef_view_t>) -> cef_color_t>(
        CPointer<Int8>())
    ///
    /// Returns the current theme color associated with |color_id|, or the
    /// placeholder color (red) if unset. See cef_color_ids.h for standard ID
    /// values. Standard colors can be overridden and custom colors can be added
    /// using cef_window_t::SetThemeColor.
    /// cef_color_t(CEF_CALLBACK* get_theme_color)(struct _cef_view_t* self, int color_id);
    public var get_theme_color: CFunc<(self: CPointer<_cef_view_t>, color_id: Int32) -> cef_color_t> = CFunc<(CPointer<_cef_view_t>,
            cef_color_t) -> Int32>(CPointer<Int8>())
    ///
    /// Convert |point| from this View's coordinate system to DIP screen
    /// coordinates. This View must belong to a Window when calling this function.
    /// Returns true (1) if the conversion is successful or false (0) otherwise.
    /// Use cef_display_t::convert_point_to_pixels() after calling this function
    /// if further conversion to display-specific pixel coordinates is desired.
    /// int(CEF_CALLBACK* convert_point_to_screen)(struct _cef_view_t* self, cef_point_t* point);
    public var convert_point_to_screen: CFunc<(self: CPointer<_cef_view_t>, point: CPointer<cef_point_t>) -> Int32> = CFunc<(CPointer<_cef_view_t>,
            CPointer<cef_point_t>) -> Int32>(CPointer<Int8>())
    ///
    /// Convert |point| to this View's coordinate system from DIP screen
    /// coordinates. This View must belong to a Window when calling this function.
    /// Returns true (1) if the conversion is successful or false (0) otherwise.
    /// Use cef_display_t::convert_point_from_pixels() before calling this
    /// function if conversion from display-specific pixel coordinates is
    /// necessary.
    /// int(CEF_CALLBACK* convert_point_from_screen)(struct _cef_view_t* self, cef_point_t* point);
    public var convert_point_from_screen: CFunc<(self: CPointer<_cef_view_t>, point: CPointer<cef_point_t>) -> Int32> = CFunc<(CPointer<_cef_view_t>,
            CPointer<cef_point_t>) -> Int32>(CPointer<Int8>())
    ///
    /// Convert |point| from this View's coordinate system to that of the Window.
    /// This View must belong to a Window when calling this function. Returns true
    /// (1) if the conversion is successful or false (0) otherwise.
    /// int(CEF_CALLBACK* convert_point_to_window)(struct _cef_view_t* self, cef_point_t* point);
    public var convert_point_to_window: CFunc<(self: CPointer<_cef_view_t>, point: CPointer<cef_point_t>) -> Int32> = CFunc<(CPointer<_cef_view_t>,
            CPointer<cef_point_t>) -> Int32>(CPointer<Int8>())
    ///
    /// Convert |point| to this View's coordinate system from that of the Window.
    /// This View must belong to a Window when calling this function. Returns true
    /// (1) if the conversion is successful or false (0) otherwise.
    /// int(CEF_CALLBACK* convert_point_from_window)(struct _cef_view_t* self, cef_point_t* point);
    public var convert_point_from_window: CFunc<(self: CPointer<_cef_view_t>, point: CPointer<cef_point_t>) -> Int32> = CFunc<(CPointer<_cef_view_t>,
            CPointer<cef_point_t>) -> Int32>(CPointer<Int8>())
    ///
    /// Convert |point| from this View's coordinate system to that of |view|.
    /// |view| needs to be in the same Window but not necessarily the same view
    /// hierarchy. Returns true (1) if the conversion is successful or false (0)
    /// otherwise.
    ///
    //   int(CEF_CALLBACK* convert_point_to_view)(struct _cef_view_t* self,
    //                                            struct _cef_view_t* view,
    //                                            cef_point_t* point);
    public var convert_point_to_view: CFunc<(self: CPointer<_cef_view_t>, view: CPointer<_cef_view_t>, point: CPointer<cef_point_t>) -> Int32> = CFunc<(CPointer<_cef_view_t>,
            CPointer<_cef_view_t>, CPointer<cef_point_t>) -> Int32>(CPointer<Int8>())
    ///
    /// Convert |point| to this View's coordinate system from that |view|. |view|
    /// needs to be in the same Window but not necessarily the same view
    /// hierarchy. Returns true (1) if the conversion is successful or false (0)
    /// otherwise.
    ///
    //   int(CEF_CALLBACK* convert_point_from_view)(struct _cef_view_t* self,
    //                                              struct _cef_view_t* view,
    //                                              cef_point_t* point);
    public var convert_point_from_view: CFunc<(self: CPointer<_cef_view_t>, view: CPointer<_cef_view_t>, point: CPointer<cef_point_t>) -> Int32> = CFunc<(CPointer<_cef_view_t>,
            CPointer<_cef_view_t>, CPointer<cef_point_t>) -> Int32>(CPointer<Int8>())
}

public type cef_view_t = _cef_view_t
