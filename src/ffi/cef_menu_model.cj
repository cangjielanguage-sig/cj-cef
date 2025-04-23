package cef.ffi
///
/// Supports creation and modification of menus. See cef_menu_id_t for the
/// command ids that have default implementations. All user-defined command ids
/// should be between MENU_ID_USER_FIRST and MENU_ID_USER_LAST. The functions of
/// this structure can only be accessed on the browser process the UI thread.
@C
public struct _cef_menu_model_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Returns true (1) if this menu is a submenu.
    /// int(CEF_CALLBACK* is_sub_menu)(struct _cef_menu_model_t* self);
    public var is_sub_menu: CFunc<(self: CPointer<_cef_menu_model_t>) -> Int32> = CFunc<(self: CPointer<_cef_menu_model_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Clears the menu. Returns true (1) on success.
    /// int(CEF_CALLBACK* clear)(struct _cef_menu_model_t* self);
    public var clear: CFunc<(self: CPointer<_cef_menu_model_t>) -> Int32> = CFunc<(self: CPointer<_cef_menu_model_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns the number of items in this menu.
    // size_t(CEF_CALLBACK* get_count)(struct _cef_menu_model_t* self);
    public var get_count: CFunc<(self: CPointer<_cef_menu_model_t>) -> UIntNative> = CFunc<(self: CPointer<_cef_menu_model_t>) -> UIntNative>(
        CPointer<Int8>())
    ///
    /// Add a separator to the menu. Returns true (1) on success.
    /// int(CEF_CALLBACK* add_separator)(struct _cef_menu_model_t* self);
    public var add_separator: CFunc<(self: CPointer<_cef_menu_model_t>) -> Int32> = CFunc<(self: CPointer<_cef_menu_model_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Add an item to the menu. Returns true (1) on success.
    ///
    //   int(CEF_CALLBACK* add_item)(struct _cef_menu_model_t* self,
    //                               int command_id,
    //                               const cef_string_t* label);
    public var add_item: CFunc<(self: CPointer<_cef_menu_model_t>, command_id: Int32, label: CPointer<cef_string_t>) -> Int32> = CFunc<(self: CPointer<_cef_menu_model_t>,
            command_id: Int32, label: CPointer<cef_string_t>) -> Int32>(CPointer<Int8>())
    ///
    /// Add a check item to the menu. Returns true (1) on success.
    ///
    //   int(CEF_CALLBACK* add_check_item)(struct _cef_menu_model_t* self,
    //                                     int command_id,
    //                                     const cef_string_t* label);
    public var add_check_item: CFunc<(self: CPointer<_cef_menu_model_t>, command_id: Int32, label: CPointer<cef_string_t>) -> Int32> = CFunc<(self: CPointer<_cef_menu_model_t>,
            command_id: Int32, label: CPointer<cef_string_t>) -> Int32>(CPointer<Int8>())
    ///
    /// Add a radio item to the menu. Only a single item with the specified
    /// |group_id| can be checked at a time. Returns true (1) on success.
    ///
    //   int(CEF_CALLBACK* add_radio_item)(struct _cef_menu_model_t* self,
    //                                     int command_id,
    //                                     const cef_string_t* label,
    //                                     int group_id);
    public var add_radio_item: CFunc<(self: CPointer<_cef_menu_model_t>, command_id: Int32, label: CPointer<cef_string_t>,
        group_id: Int32) -> Int32> = CFunc<(self: CPointer<_cef_menu_model_t>, command_id: Int32, label: CPointer<cef_string_t>,
            group_id: Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Add a sub-menu to the menu. The new sub-menu is returned.
    ///
    //   struct _cef_menu_model_t*(CEF_CALLBACK* add_sub_menu)(
    //       struct _cef_menu_model_t* self,
    //       int command_id,
    //       const cef_string_t* label);
    public var add_sub_menu: CFunc<(self: CPointer<_cef_menu_model_t>, command_id: Int32, label: CPointer<cef_string_t>) -> CPointer<_cef_menu_model_t>> = CFunc<(self: CPointer<_cef_menu_model_t>,
            command_id: Int32, label: CPointer<cef_string_t>) -> CPointer<_cef_menu_model_t>>(CPointer<Int8>())
    ///
    /// Insert a separator in the menu at the specified |index|. Returns true (1)
    /// on success.
    ///  int(CEF_CALLBACK* insert_separator_at)(struct _cef_menu_model_t* self, size_t index);
    public var insert_separator_at: CFunc<(self: CPointer<_cef_menu_model_t>, index: UIntNative) -> Int32> = CFunc<(self: CPointer<_cef_menu_model_t>,
            index: UIntNative) -> Int32>(CPointer<Int8>())
    ///
    /// Insert an item in the menu at the specified |index|. Returns true (1) on
    /// success.
    ///
    //   int(CEF_CALLBACK* insert_item_at)(struct _cef_menu_model_t* self,
    //                                     size_t index,
    //                                     int command_id,
    //                                     const cef_string_t* label);
    public var insert_item_at: CFunc<(self: CPointer<_cef_menu_model_t>, index: UIntNative, command_id: Int32, label: CPointer<cef_string_t>) -> Int32> = CFunc<(self: CPointer<_cef_menu_model_t>,
            index: UIntNative, command_id: Int32, label: CPointer<cef_string_t>) -> Int32>(CPointer<Int8>())
    ///
    /// Insert a check item in the menu at the specified |index|. Returns true (1)
    /// on success.
    ///
    //   int(CEF_CALLBACK* insert_check_item_at)(struct _cef_menu_model_t* self,
    //                                           size_t index,
    //                                           int command_id,
    //                                           const cef_string_t* label);
    public var insert_check_item_at: CFunc<(self: CPointer<_cef_menu_model_t>, index: UIntNative, command_id: Int32,
        label: CPointer<cef_string_t>) -> Int32> = CFunc<(self: CPointer<_cef_menu_model_t>, index: UIntNative,
            command_id: Int32, label: CPointer<cef_string_t>) -> Int32>(CPointer<Int8>())
    ///
    /// Insert a radio item in the menu at the specified |index|. Only a single
    /// item with the specified |group_id| can be checked at a time. Returns true
    /// (1) on success.
    ///
    //   int(CEF_CALLBACK* insert_radio_item_at)(struct _cef_menu_model_t* self,
    //                                           size_t index,
    //                                           int command_id,
    //                                           const cef_string_t* label,
    //                                           int group_id);
    public var insert_radio_item_at: CFunc<(self: CPointer<_cef_menu_model_t>, index: UIntNative, command_id: Int32,
        label: CPointer<cef_string_t>, group_id: Int32) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>, UIntNative,
            Int32, CPointer<cef_string_t>, Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Insert a sub-menu in the menu at the specified |index|. The new sub-menu
    /// is returned.
    ///
    //   struct _cef_menu_model_t*(CEF_CALLBACK* insert_sub_menu_at)(
    //       struct _cef_menu_model_t* self,
    //       size_t index,
    //       int command_id,
    //       const cef_string_t* label);
    public var insert_sub_menu_at: CFunc<(self: CPointer<_cef_menu_model_t>, index: UIntNative, command_id: Int32, label: CPointer<cef_string_t>) -> CPointer<_cef_menu_model_t>> = CFunc<(CPointer<_cef_menu_model_t>,
            UIntNative, Int32, CPointer<cef_string_t>) -> CPointer<_cef_menu_model_t>>(CPointer<Int8>())
    ///
    /// Removes the item with the specified |command_id|. Returns true (1) on
    /// success.
    /// int(CEF_CALLBACK* remove)(struct _cef_menu_model_t* self, int command_id);
    public var remove: CFunc<(self: CPointer<_cef_menu_model_t>, command_id: Int32) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>,
            Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Removes the item at the specified |index|. Returns true (1) on success.
    ///  int(CEF_CALLBACK* remove_at)(struct _cef_menu_model_t* self, size_t index);
    public var remove_at: CFunc<(self: CPointer<_cef_menu_model_t>, index: UIntNative) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>,
            UIntNative) -> Int32>(CPointer<Int8>())
    ///
    /// Returns the index associated with the specified |command_id| or -1 if not
    /// found due to the command id not existing in the menu.
    //  int(CEF_CALLBACK* get_index_of)(struct _cef_menu_model_t* self, int command_id);
    public var get_index_of: CFunc<(self: CPointer<_cef_menu_model_t>, command_id: Int32) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>,
            Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Returns the command id at the specified |index| or -1 if not found due to
    /// invalid range or the index being a separator.
    /// int(CEF_CALLBACK* get_command_id_at)(struct _cef_menu_model_t* self, size_t index);
    public var get_command_id_at: CFunc<(self: CPointer<_cef_menu_model_t>, index: UIntNative) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>,
            UIntNative) -> Int32>(CPointer<Int8>())
    ///
    /// Sets the command id at the specified |index|. Returns true (1) on success.
    ///
    //   int(CEF_CALLBACK* set_command_id_at)(struct _cef_menu_model_t* self,
    //                                        size_t index,
    //                                        int command_id);
    public var set_command_id_at: CFunc<(self: CPointer<_cef_menu_model_t>, index: UIntNative, command_id: Int32) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>,
            UIntNative, Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Returns the label for the specified |command_id| or NULL if not found.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    //   cef_string_userfree_t(CEF_CALLBACK* get_label)(struct _cef_menu_model_t* self,int command_id);
    public var get_label: CFunc<(self: CPointer<_cef_menu_model_t>, command_id: Int32) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_menu_model_t>,
            Int32) -> cef_string_userfree_t>(CPointer<Int8>())
    ///
    /// Returns the label at the specified |index| or NULL if not found due to
    /// invalid range or the index being a separator.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_label_at)(struct _cef_menu_model_t* self, size_t index);
    public var get_label_at: CFunc<(self: CPointer<_cef_menu_model_t>, index: UIntNative) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_menu_model_t>,
            UIntNative) -> cef_string_userfree_t>(CPointer<Int8>())
    ///
    /// Sets the label for the specified |command_id|. Returns true (1) on
    /// success.
    ///
    //   int(CEF_CALLBACK* set_label)(struct _cef_menu_model_t* self,
    //                                int command_id,
    //                                const cef_string_t* label);
    public var set_label: CFunc<(self: CPointer<_cef_menu_model_t>, command_id: Int32, label: CPointer<cef_string_t>) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>,
            Int32, CPointer<cef_string_t>) -> Int32>(CPointer<Int8>())
    ///
    /// Set the label at the specified |index|. Returns true (1) on success.
    ///
    //   int(CEF_CALLBACK* set_label_at)(struct _cef_menu_model_t* self,
    //                                   size_t index,
    //                                   const cef_string_t* label);
    public var set_label_at: CFunc<(self: CPointer<_cef_menu_model_t>, index: UIntNative, label: CPointer<cef_string_t>) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>,
            UIntNative, CPointer<cef_string_t>) -> Int32>(CPointer<Int8>())
    ///
    /// Returns the item type for the specified |command_id|.
    /// cef_menu_item_type_t(CEF_CALLBACK* get_type)(struct _cef_menu_model_t* self, int command_id);
    public var get_type: CFunc<(self: CPointer<_cef_menu_model_t>, command_id: Int32) -> cef_menu_item_type_t> = CFunc<(CPointer<_cef_menu_model_t>,
            Int32) -> cef_menu_item_type_t>(CPointer<Int8>())
    ///
    /// Returns the item type at the specified |index|.
    /// cef_menu_item_type_t(CEF_CALLBACK* get_type_at)(struct _cef_menu_model_t* self, size_t index);
    public var get_type_at: CFunc<(self: CPointer<_cef_menu_model_t>, index: UIntNative) -> cef_menu_item_type_t> = CFunc<(CPointer<_cef_menu_model_t>,
            UIntNative) -> cef_menu_item_type_t>(CPointer<Int8>())
    ///
    /// Returns the group id for the specified |command_id| or -1 if invalid.
    ///  int(CEF_CALLBACK* get_group_id)(struct _cef_menu_model_t* self, int command_id);
    public var get_group_id: CFunc<(self: CPointer<_cef_menu_model_t>, command_id: Int32) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>,
            Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Returns the group id at the specified |index| or -1 if invalid.
    /// int(CEF_CALLBACK* get_group_id_at)(struct _cef_menu_model_t* self, size_t index);
    public var get_group_id_at: CFunc<(self: CPointer<_cef_menu_model_t>, index: UIntNative) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>,
            UIntNative) -> Int32>(CPointer<Int8>())
    ///
    /// Sets the group id for the specified |command_id|. Returns true (1) on
    /// success.
    /// int(CEF_CALLBACK* set_group_id)(struct _cef_menu_model_t* self, int command_id, int group_id);
    public var set_group_id: CFunc<(self: CPointer<_cef_menu_model_t>, command_id: Int32, group_id: Int32) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>,
            Int32, Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Sets the group id at the specified |index|. Returns true (1) on success.
    /// int(CEF_CALLBACK* set_group_id_at)(struct _cef_menu_model_t* self,size_t index, int group_id);
    public var set_group_id_at: CFunc<(self: CPointer<_cef_menu_model_t>, index: UIntNative, group_id: Int32) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>,
            UIntNative, Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Returns the submenu for the specified |command_id| or NULL if invalid.
    ///
    //   struct _cef_menu_model_t*(CEF_CALLBACK* get_sub_menu)(
    //       struct _cef_menu_model_t* self,
    //       int command_id);
    public var get_sub_menu: CFunc<(self: CPointer<_cef_menu_model_t>, command_id: Int32) -> CPointer<_cef_menu_model_t>> = CFunc<(CPointer<_cef_menu_model_t>,
            Int32) -> CPointer<_cef_menu_model_t>>(CPointer<Int8>())
    ///
    /// Returns the submenu at the specified |index| or NULL if invalid.
    ///
    //   struct _cef_menu_model_t*(CEF_CALLBACK* get_sub_menu_at)(
    //       struct _cef_menu_model_t* self,
    //       size_t index);
    public var get_sub_menu_at: CFunc<(self: CPointer<_cef_menu_model_t>, index: UIntNative) -> CPointer<_cef_menu_model_t>> = CFunc<(CPointer<_cef_menu_model_t>,
            UIntNative) -> CPointer<_cef_menu_model_t>>(CPointer<Int8>())
    ///
    /// Returns true (1) if the specified |command_id| is visible.
    /// int(CEF_CALLBACK* is_visible)(struct _cef_menu_model_t* self, int command_id);
    public var is_visible: CFunc<(self: CPointer<_cef_menu_model_t>, command_id: Int32) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>,
            Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Returns true (1) if the specified |index| is visible.
    /// int(CEF_CALLBACK* is_visible_at)(struct _cef_menu_model_t* self, size_t index);
    public var is_visible_at: CFunc<(self: CPointer<_cef_menu_model_t>, index: UIntNative) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>,
            UIntNative) -> Int32>(CPointer<Int8>())
    ///
    /// Change the visibility of the specified |command_id|. Returns true (1) on
    /// success.
    ///
    //   int(CEF_CALLBACK* set_visible)(struct _cef_menu_model_t* self,
    //                                  int command_id,
    //                                  int visible);
    public var set_visible: CFunc<(self: CPointer<_cef_menu_model_t>, command_id: Int32, visible: Int32) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>,
            Int32, Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Change the visibility at the specified |index|. Returns true (1) on
    /// success.
    ///
    //   int(CEF_CALLBACK* set_visible_at)(struct _cef_menu_model_t* self,
    //                                     size_t index,
    //                                     int visible);
    public var set_visible_at: CFunc<(self: CPointer<_cef_menu_model_t>, index: UIntNative, visible: Int32) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>,
            UIntNative, Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Returns true (1) if the specified |command_id| is enabled.
    ///  int(CEF_CALLBACK* is_enabled)(struct _cef_menu_model_t* self, int command_id);
    public var is_enabled: CFunc<(self: CPointer<_cef_menu_model_t>, command_id: Int32) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>,
            Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Returns true (1) if the specified |index| is enabled.
    /// int(CEF_CALLBACK* is_enabled_at)(struct _cef_menu_model_t* self, size_t index);
    public var is_enabled_at: CFunc<(self: CPointer<_cef_menu_model_t>, index: UIntNative) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>,
            UIntNative) -> Int32>(CPointer<Int8>())
    ///
    /// Change the enabled status of the specified |command_id|. Returns true (1)
    /// on success.
    ///
    //   int(CEF_CALLBACK* set_enabled)(struct _cef_menu_model_t* self,
    //                                  int command_id,
    //                                  int enabled);
    public var set_enabled: CFunc<(self: CPointer<_cef_menu_model_t>, command_id: Int32, enabled: Int32) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>,
            Int32, Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Change the enabled status at the specified |index|. Returns true (1) on
    /// success.
    ///
    //   int(CEF_CALLBACK* set_enabled_at)(struct _cef_menu_model_t* self,
    //                                     size_t index,
    //                                     int enabled);
    public var set_enabled_at: CFunc<(self: CPointer<_cef_menu_model_t>, index: UIntNative, enabled: Int32) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>,
            UIntNative, Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Returns true (1) if the specified |command_id| is checked. Only applies to
    /// check and radio items.
    /// int(CEF_CALLBACK* is_checked)(struct _cef_menu_model_t* self, int command_id);
    public var is_checked: CFunc<(self: CPointer<_cef_menu_model_t>, command_id: Int32) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>,
            Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Returns true (1) if the specified |index| is checked. Only applies to
    /// check and radio items.
    /// int(CEF_CALLBACK* is_checked_at)(struct _cef_menu_model_t* self, size_t index);
    public var is_checked_at: CFunc<(self: CPointer<_cef_menu_model_t>, index: UIntNative) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>,
            UIntNative) -> Int32>(CPointer<Int8>())
    ///
    /// Check the specified |command_id|. Only applies to check and radio items.
    /// Returns true (1) on success.
    ///
    //   int(CEF_CALLBACK* set_checked)(struct _cef_menu_model_t* self,
    //                                  int command_id,
    //                                  int checked);
    public var set_checked: CFunc<(self: CPointer<_cef_menu_model_t>, command_id: Int32, checked: Int32) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>,
            Int32, Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Check the specified |index|. Only applies to check and radio items.
    /// Returns true (1) on success.
    ///
    //   int(CEF_CALLBACK* set_checked_at)(struct _cef_menu_model_t* self,
    //                                     size_t index,
    //                                     int checked);
    public var set_checked_at: CFunc<(self: CPointer<_cef_menu_model_t>, index: UIntNative, checked: Int32) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>,
            UIntNative, Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Returns true (1) if the specified |command_id| has a keyboard accelerator
    /// assigned.
    /// int(CEF_CALLBACK* has_accelerator)(struct _cef_menu_model_t* self, int command_id);
    public var has_accelerator: CFunc<(self: CPointer<_cef_menu_model_t>, command_id: Int32) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>,
            Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Returns true (1) if the specified |index| has a keyboard accelerator
    /// assigned.
    ///  int(CEF_CALLBACK* has_accelerator_at)(struct _cef_menu_model_t* self, size_t index);
    public var has_accelerator_at: CFunc<(self: CPointer<_cef_menu_model_t>, index: UIntNative) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>,
            UIntNative) -> Int32>(CPointer<Int8>())
    ///
    /// Set the keyboard accelerator for the specified |command_id|. |key_code|
    /// can be any virtual key or character value. Returns true (1) on success.
    ///
    //   int(CEF_CALLBACK* set_accelerator)(struct _cef_menu_model_t* self,
    //                                      int command_id,
    //                                      int key_code,
    //                                      int shift_pressed,
    //                                      int ctrl_pressed,
    //                                      int alt_pressed);
    public var set_accelerator: CFunc<(self: CPointer<_cef_menu_model_t>, command_id: Int32, key_code: Int32,
        shift_pressed: Int32, ctrl_pressed: Int32, alt_pressed: Int32) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>,
            Int32, Int32, Int32, Int32, Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Set the keyboard accelerator at the specified |index|. |key_code| can be
    /// any virtual key or character value. Returns true (1) on success.
    ///
    //   int(CEF_CALLBACK* set_accelerator_at)(struct _cef_menu_model_t* self,
    //                                         size_t index,
    //                                         int key_code,
    //                                         int shift_pressed,
    //                                         int ctrl_pressed,
    //                                         int alt_pressed);
    public var set_accelerator_at: CFunc<(self: CPointer<_cef_menu_model_t>, index: UIntNative, key_code: Int32,
        shift_pressed: Int32, ctrl_pressed: Int32, alt_pressed: Int32) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>,
            UIntNative, Int32, Int32, Int32, Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Remove the keyboard accelerator for the specified |command_id|. Returns
    /// true (1) on success.
    /// int(CEF_CALLBACK* remove_accelerator)(struct _cef_menu_model_t* self,int command_id);
    public var remove_accelerator: CFunc<(self: CPointer<_cef_menu_model_t>, command_id: Int32) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>,
            Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Remove the keyboard accelerator at the specified |index|. Returns true (1)
    /// on success.
    /// int(CEF_CALLBACK* remove_accelerator_at)(struct _cef_menu_model_t* self, size_t index);
    public var remove_accelerator_at: CFunc<(self: CPointer<_cef_menu_model_t>, index: UIntNative) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>,
            UIntNative) -> Int32>(CPointer<Int8>())
    ///
    /// Retrieves the keyboard accelerator for the specified |command_id|. Returns
    /// true (1) on success.
    ///
    //   int(CEF_CALLBACK* get_accelerator)(struct _cef_menu_model_t* self,
    //                                      int command_id,
    //                                      int* key_code,
    //                                      int* shift_pressed,
    //                                      int* ctrl_pressed,
    //                                      int* alt_pressed);
    public var get_accelerator: CFunc<(self: CPointer<_cef_menu_model_t>, command_id: Int32, key_code: CPointer<Int32>,
        shift_pressed: CPointer<Int32>, ctrl_pressed: CPointer<Int32>, alt_pressed: CPointer<Int32>) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>,
            Int32, CPointer<Int32>, CPointer<Int32>, CPointer<Int32>, CPointer<Int32>) -> Int32>(CPointer<Int8>())
    ///
    /// Retrieves the keyboard accelerator for the specified |index|. Returns true
    /// (1) on success.
    ///
    //   int(CEF_CALLBACK* get_accelerator_at)(struct _cef_menu_model_t* self,
    //                                         size_t index,
    //                                         int* key_code,
    //                                         int* shift_pressed,
    //                                         int* ctrl_pressed,
    //                                         int* alt_pressed);
    public var get_accelerator_at: CFunc<(self: CPointer<_cef_menu_model_t>, index: UIntNative, key_code: CPointer<Int32>,
        shift_pressed: CPointer<Int32>, ctrl_pressed: CPointer<Int32>, alt_pressed: CPointer<Int32>) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>,
            UIntNative, CPointer<Int32>, CPointer<Int32>, CPointer<Int32>, CPointer<Int32>) -> Int32>(CPointer<Int8>())
    ///
    /// Set the explicit color for |command_id| and |color_type| to |color|.
    /// Specify a |color| value of 0 to remove the explicit color. If no explicit
    /// color or default color is set for |color_type| then the system color will
    /// be used. Returns true (1) on success.
    ///
    //   int(CEF_CALLBACK* set_color)(struct _cef_menu_model_t* self,
    //                                int command_id,
    //                                cef_menu_color_type_t color_type,
    //                                cef_color_t color);
    public var set_color: CFunc<(self: CPointer<_cef_menu_model_t>, command_id: Int32, color_type: Int32,
        color: UIntNative) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>, Int32, Int32, UIntNative) -> Int32>(
        CPointer<Int8>())

    ///
    /// Set the explicit color for |command_id| and |index| to |color|. Specify a
    /// |color| value of 0 to remove the explicit color. Specify an |index| value
    /// of -1 to set the default color for items that do not have an explicit
    /// color set. If no explicit color or default color is set for |color_type|
    /// then the system color will be used. Returns true (1) on success.
    ///
    //   int(CEF_CALLBACK* set_color_at)(struct _cef_menu_model_t* self,
    //                                   int index,
    //                                   cef_menu_color_type_t color_type,
    //                                   cef_color_t color);
    public var set_color_at: CFunc<(self: CPointer<_cef_menu_model_t>, index: Int32, color_type: Int32,
        color: UIntNative) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>, Int32, Int32, UIntNative) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns in |color| the color that was explicitly set for |command_id| and
    /// |color_type|. If a color was not set then 0 will be returned in |color|.
    /// Returns true (1) on success.
    ///
    //   int(CEF_CALLBACK* get_color)(struct _cef_menu_model_t* self,
    //                                int command_id,
    //                                cef_menu_color_type_t color_type,
    //                                cef_color_t* color);
    public var get_color: CFunc<(self: CPointer<_cef_menu_model_t>, command_id: Int32, color_type: Int32, color: CPointer<UIntNative>) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>,
            Int32, Int32, CPointer<UIntNative>) -> Int32>(CPointer<Int8>())
    ///
    /// Returns in |color| the color that was explicitly set for |command_id| and
    /// |color_type|. Specify an |index| value of -1 to return the default color
    /// in |color|. If a color was not set then 0 will be returned in |color|.
    /// Returns true (1) on success.
    ///
    //   int(CEF_CALLBACK* get_color_at)(struct _cef_menu_model_t* self,
    //                                   int index,
    //                                   cef_menu_color_type_t color_type,
    //                                   cef_color_t* color);
    public var get_color_at: CFunc<(self: CPointer<_cef_menu_model_t>, index: Int32, color_type: Int32, color: CPointer<UIntNative>) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>,
            Int32, Int32, CPointer<UIntNative>) -> Int32>(CPointer<Int8>())
    ///
    /// Sets the font list for the specified |command_id|. If |font_list| is NULL
    /// the system font will be used. Returns true (1) on success. The format is
    /// "<FONT_FAMILY_LIST>,[STYLES] <SIZE>", where:
    /// - FONT_FAMILY_LIST is a comma-separated list of font family names,
    /// - STYLES is an optional space-separated list of style names (case-
    ///   sensitive "Bold" and "Italic" are supported), and
    /// - SIZE is an integer font size in pixels with the suffix "px".
    ///
    /// Here are examples of valid font description strings:
    /// - "Arial, Helvetica, Bold Italic 14px"
    /// - "Arial, 14px"
    ///
    //   int(CEF_CALLBACK* set_font_list)(struct _cef_menu_model_t* self,
    //                                    int command_id,
    //                                    const cef_string_t* font_list);
    public var set_font_list: CFunc<(self: CPointer<_cef_menu_model_t>, command_id: Int32, font_list: CPointer<cef_string_t>) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>,
            Int32, CPointer<cef_string_t>) -> Int32>(CPointer<Int8>())
    ///
    /// Sets the font list for the specified |index|. Specify an |index| value of
    /// - 1 to set the default font. If |font_list| is NULL the system font will
    /// - FONT_FAMILY_LIST is a comma-separated list of font family names,
    /// - STYLES is an optional space-separated list of style names (case-
    ///   sensitive "Bold" and "Italic" are supported), and
    /// - SIZE is an integer font size in pixels with the suffix "px".
    ///
    /// Here are examples of valid font description strings:
    /// - "Arial, Helvetica, Bold Italic 14px"
    /// - "Arial, 14px"
    ///
    //   int(CEF_CALLBACK* set_font_list_at)(struct _cef_menu_model_t* self,
    //                                       int index,
    //                                       const cef_string_t* font_list);
    public var set_font_list_at: CFunc<(self: CPointer<_cef_menu_model_t>, index: Int32, font_list: CPointer<cef_string_t>) -> Int32> = CFunc<(CPointer<_cef_menu_model_t>,
            Int32, CPointer<cef_string_t>) -> Int32>(CPointer<Int8>())
}

public type cef_menu_model_t = _cef_menu_model_t

///
/// Create a new MenuModel with the specified |delegate|.
///
// CEF_EXPORT cef_menu_model_t* cef_menu_model_create(
//     struct _cef_menu_model_delegate_t* delegate);
