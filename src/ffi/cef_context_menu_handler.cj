package cef.ffi

///
/// Callback structure used for continuation of custom context menu display.
@C
public struct _cef_run_context_menu_callback_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Complete context menu display by selecting the specified |command_id| and
    /// |event_flags|.
    ///
    //   void(CEF_CALLBACK* cont)(struct _cef_run_context_menu_callback_t* self,
    //                            int command_id,
    //                            cef_event_flags_t event_flags);
    public var cont: CFunc<(self: CPointer<_cef_run_context_menu_callback_t>, command_id: Int32, event_flags: cef_event_flags_t) -> Unit> = CFunc<(CPointer<_cef_run_context_menu_callback_t>,
            Int32, cef_event_flags_t) -> Unit>(CPointer<Int8>())
    ///
    /// Cancel context menu display.
    ///  void(CEF_CALLBACK* cancel)(struct _cef_run_context_menu_callback_t* self);
    public var cancel: CFunc<(CPointer<_cef_run_context_menu_callback_t>) -> Unit> = CFunc<(CPointer<_cef_run_context_menu_callback_t>) -> Unit>(
        CPointer<Int8>())
}

public type cef_run_context_menu_callback_t = _cef_run_context_menu_callback_t

///
/// Callback structure used for continuation of custom quick menu display.
@C
public struct _cef_run_quick_menu_callback_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Complete quick menu display by selecting the specified |command_id| and
    /// |event_flags|.
    ///
    //   void(CEF_CALLBACK* cont)(struct _cef_run_quick_menu_callback_t* self,
    //                            int command_id,
    //                            cef_event_flags_t event_flags);
    public var cont: CFunc<(self: CPointer<_cef_run_quick_menu_callback_t>, command_id: Int32, event_flags: cef_event_flags_t) -> Unit> = CFunc<(CPointer<_cef_run_quick_menu_callback_t>,
            Int32, cef_event_flags_t) -> Unit>(CPointer<Int8>())
    ///
    /// Cancel quick menu display.
    /// void(CEF_CALLBACK* cancel)(struct _cef_run_quick_menu_callback_t* self);
    public var cancel: CFunc<(CPointer<_cef_run_quick_menu_callback_t>) -> Unit> = CFunc<(CPointer<_cef_run_quick_menu_callback_t>) -> Unit>(
        CPointer<Int8>())
}

public type cef_run_quick_menu_callback_t = _cef_run_quick_menu_callback_t

///
/// Implement this structure to handle context menu events. The functions of
/// this structure will be called on the UI thread.
@C
public struct _cef_context_menu_handler_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Called before a context menu is displayed. |params| provides information
    /// about the context menu state. |model| initially contains the default
    /// context menu. The |model| can be cleared to show no context menu or
    /// modified to show a custom menu. Do not keep references to |params| or
    /// |model| outside of this callback.
    ///
    //   void(CEF_CALLBACK* on_before_context_menu)(
    //       struct _cef_context_menu_handler_t* self,
    //       struct _cef_browser_t* browser,
    //       struct _cef_frame_t* frame,
    //       struct _cef_context_menu_params_t* params,
    //       struct _cef_menu_model_t* model);
    public var on_before_context_menu: CFunc<(self: CPointer<_cef_context_menu_handler_t>, browser: CPointer<_cef_browser_t>,
        frame: CPointer<_cef_frame_t>, params: CPointer<_cef_context_menu_params_t>, model: CPointer<_cef_menu_model_t>) -> Unit> = CFunc<(CPointer<_cef_context_menu_handler_t>,
            CPointer<_cef_browser_t>, CPointer<_cef_frame_t>, CPointer<_cef_context_menu_params_t>, CPointer<_cef_menu_model_t>) -> Unit>(
        CPointer<Int8>())
    ///
    /// Called to allow custom display of the context menu. |params| provides
    /// information about the context menu state. |model| contains the context
    /// menu model resulting from OnBeforeContextMenu. For custom display return
    /// true (1) and execute |callback| either synchronously or asynchronously
    /// with the selected command ID. For default display return false (0). Do not
    /// keep references to |params| or |model| outside of this callback.
    ///
    //   int(CEF_CALLBACK* run_context_menu)(
    //       struct _cef_context_menu_handler_t* self,
    //       struct _cef_browser_t* browser,
    //       struct _cef_frame_t* frame,
    //       struct _cef_context_menu_params_t* params,
    //       struct _cef_menu_model_t* model,
    //       struct _cef_run_context_menu_callback_t* callback);
    public var run_context_menu: CFunc<(self: CPointer<_cef_context_menu_handler_t>, browser: CPointer<_cef_browser_t>,
        frame: CPointer<_cef_frame_t>, params: CPointer<_cef_context_menu_params_t>, model: CPointer<_cef_menu_model_t>,
        callback: CPointer<_cef_run_context_menu_callback_t>) -> Int32> = CFunc<(CPointer<_cef_context_menu_handler_t>,
            CPointer<_cef_browser_t>, CPointer<_cef_frame_t>, CPointer<_cef_context_menu_params_t>, CPointer<_cef_menu_model_t>,
            CPointer<_cef_run_context_menu_callback_t>) -> Int32>(CPointer<Int8>())
    ///
    /// Called to execute a command selected from the context menu. Return true
    /// (1) if the command was handled or false (0) for the default
    /// implementation. See cef_menu_id_t for the command ids that have default
    /// implementations. All user-defined command ids should be between
    /// MENU_ID_USER_FIRST and MENU_ID_USER_LAST. |params| will have the same
    /// values as what was passed to on_before_context_menu(). Do not keep a
    /// reference to |params| outside of this callback.
    ///
    //   int(CEF_CALLBACK* on_context_menu_command)(
    //       struct _cef_context_menu_handler_t* self,
    //       struct _cef_browser_t* browser,
    //       struct _cef_frame_t* frame,
    //       struct _cef_context_menu_params_t* params,
    //       int command_id,
    //       cef_event_flags_t event_flags);
    public var on_context_menu_command: CFunc<(self: CPointer<_cef_context_menu_handler_t>, browser: CPointer<_cef_browser_t>,
        frame: CPointer<_cef_frame_t>, params: CPointer<_cef_context_menu_params_t>, command_id: Int32, event_flags: cef_event_flags_t) -> Int32> = CFunc<(CPointer<_cef_context_menu_handler_t>,
            CPointer<_cef_browser_t>, CPointer<_cef_frame_t>, CPointer<_cef_context_menu_params_t>, Int32,
            cef_event_flags_t) -> Int32>(CPointer<Int8>())
    ///
    /// Called when the context menu is dismissed irregardless of whether the menu
    /// was canceled or a command was selected.
    ///
    //   void(CEF_CALLBACK* on_context_menu_dismissed)(
    //       struct _cef_context_menu_handler_t* self,
    //       struct _cef_browser_t* browser,
    //       struct _cef_frame_t* frame);
    public var on_context_menu_dismissed: CFunc<(self: CPointer<_cef_context_menu_handler_t>, browser: CPointer<_cef_browser_t>,
        frame: CPointer<_cef_frame_t>) -> Unit> = CFunc<(CPointer<_cef_context_menu_handler_t>, CPointer<_cef_browser_t>,
            CPointer<_cef_frame_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Called to allow custom display of the quick menu for a windowless browser.
    /// |location| is the top left corner of the selected region. |size| is the
    /// size of the selected region. |edit_state_flags| is a combination of flags
    /// that represent the state of the quick menu. Return true (1) if the menu
    /// will be handled and execute |callback| either synchronously or
    /// asynchronously with the selected command ID. Return false (0) to cancel
    /// the menu.
    ///
    //   int(CEF_CALLBACK* run_quick_menu)(
    //       struct _cef_context_menu_handler_t* self,
    //       struct _cef_browser_t* browser,
    //       struct _cef_frame_t* frame,
    //       const cef_point_t* location,
    //       const cef_size_t* size,
    //       cef_quick_menu_edit_state_flags_t edit_state_flags,
    //       struct _cef_run_quick_menu_callback_t* callback);
    public var run_quick_menu: CFunc<(self: CPointer<_cef_context_menu_handler_t>, browser: CPointer<_cef_browser_t>,
        frame: CPointer<_cef_frame_t>, location: CPointer<cef_point_t>, size: CPointer<cef_size_t>, edit_state_flags: cef_quick_menu_edit_state_flags_t,
        callback: CPointer<_cef_run_quick_menu_callback_t>) -> Int32> = CFunc<(CPointer<_cef_context_menu_handler_t>,
            CPointer<_cef_browser_t>, CPointer<_cef_frame_t>, CPointer<cef_point_t>, CPointer<cef_size_t>,
            cef_quick_menu_edit_state_flags_t, CPointer<_cef_run_quick_menu_callback_t>) -> Int32>(CPointer<Int8>())
    ///
    /// Called to execute a command selected from the quick menu for a windowless
    /// browser. Return true (1) if the command was handled or false (0) for the
    /// default implementation. See cef_menu_id_t for command IDs that have
    /// default implementations.
    ///
    //   int(CEF_CALLBACK* on_quick_menu_command)(
    //       struct _cef_context_menu_handler_t* self,
    //       struct _cef_browser_t* browser,
    //       struct _cef_frame_t* frame,
    //       int command_id,
    //       cef_event_flags_t event_flags);
    public var on_quick_menu_command: CFunc<(self: CPointer<_cef_context_menu_handler_t>, browser: CPointer<_cef_browser_t>,
        frame: CPointer<_cef_frame_t>, command_id: Int32, event_flags: cef_event_flags_t) -> Int32> = CFunc<(CPointer<_cef_context_menu_handler_t>,
            CPointer<_cef_browser_t>, CPointer<_cef_frame_t>, Int32, cef_event_flags_t) -> Int32>(CPointer<Int8>())
    ///
    /// Called when the quick menu for a windowless browser is dismissed
    /// irregardless of whether the menu was canceled or a command was selected.
    ///
    //   void(CEF_CALLBACK* on_quick_menu_dismissed)(
    //       struct _cef_context_menu_handler_t* self,
    //       struct _cef_browser_t* browser,
    //       struct _cef_frame_t* frame);
    public var on_quick_menu_dismissed: CFunc<(self: CPointer<_cef_context_menu_handler_t>, browser: CPointer<_cef_browser_t>,
        frame: CPointer<_cef_frame_t>) -> Unit> = CFunc<(CPointer<_cef_context_menu_handler_t>, CPointer<_cef_browser_t>,
            CPointer<_cef_frame_t>) -> Unit>(CPointer<Int8>())
}

public type cef_context_menu_handler_t = _cef_context_menu_handler_t

///
/// Provides information about the context menu state. The functions of this
/// structure can only be accessed on browser process the UI thread.
@C
public struct _cef_context_menu_params_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Returns the X coordinate of the mouse where the context menu was invoked.
    /// Coords are relative to the associated RenderView's origin.
    ///int(CEF_CALLBACK* get_xcoord)(struct _cef_context_menu_params_t* self);
    public var get_xcoord: CFunc<(self: CPointer<_cef_context_menu_params_t>) -> Int32> = CFunc<(CPointer<_cef_context_menu_params_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns the Y coordinate of the mouse where the context menu was invoked.
    /// Coords are relative to the associated RenderView's origin.
    ///int(CEF_CALLBACK* get_ycoord)(struct _cef_context_menu_params_t* self);
    public var get_ycoord: CFunc<(CPointer<_cef_context_menu_params_t>) -> Int32> = CFunc<(CPointer<_cef_context_menu_params_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns flags representing the type of node that the context menu was
    /// invoked on.
    ///cef_context_menu_type_flags_t(CEF_CALLBACK* get_type_flags)(struct _cef_context_menu_params_t* self);
    public var get_type_flags: CFunc<(CPointer<_cef_context_menu_params_t>) -> cef_context_menu_type_flags_t> = CFunc<(CPointer<_cef_context_menu_params_t>) -> cef_context_menu_type_flags_t>(
        CPointer<Int8>())
    ///
    /// Returns the URL of the link, if any, that encloses the node that the
    /// context menu was invoked on.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_link_url)(struct _cef_context_menu_params_t* self);
    public var get_link_url: CFunc<(CPointer<_cef_context_menu_params_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_context_menu_params_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns the link URL, if any, to be used ONLY for "copy link address". We
    /// don't validate this field in the frontend process.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_unfiltered_link_url)(struct _cef_context_menu_params_t* self);
    public var get_unfiltered_link_url: CFunc<(CPointer<_cef_context_menu_params_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_context_menu_params_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns the source URL, if any, for the element that the context menu was
    /// invoked on. Example of elements with source URLs are img, audio, and
    /// video.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_source_url)(struct _cef_context_menu_params_t* self);
    public var get_source_url: CFunc<(CPointer<_cef_context_menu_params_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_context_menu_params_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if the context menu was invoked on an image which has
    /// non-NULL contents.
    /// int(CEF_CALLBACK* has_image_contents)(struct _cef_context_menu_params_t* self);
    public var has_image_contents: CFunc<(CPointer<_cef_context_menu_params_t>) -> Int32> = CFunc<(CPointer<_cef_context_menu_params_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns the title text or the alt text if the context menu was invoked on
    /// an image.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    //  cef_string_userfree_t(CEF_CALLBACK* get_title_text)(struct _cef_context_menu_params_t* self);
    public var get_title_text: CFunc<(CPointer<_cef_context_menu_params_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_context_menu_params_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns the URL of the top level page that the context menu was invoked
    /// on.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_page_url)(struct _cef_context_menu_params_t* self);
    public var get_page_url: CFunc<(CPointer<_cef_context_menu_params_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_context_menu_params_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns the URL of the subframe that the context menu was invoked on.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_frame_url)(struct _cef_context_menu_params_t* self);
    public var get_frame_url: CFunc<(CPointer<_cef_context_menu_params_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_context_menu_params_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns the character encoding of the subframe that the context menu was
    /// invoked on.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    //  cef_string_userfree_t(CEF_CALLBACK* get_frame_charset)(struct _cef_context_menu_params_t* self);
    public var get_frame_charset: CFunc<(CPointer<_cef_context_menu_params_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_context_menu_params_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns the type of context node that the context menu was invoked on.
    /// cef_context_menu_media_type_t(CEF_CALLBACK* get_media_type)(struct _cef_context_menu_params_t* self);
    public var get_media_type: CFunc<(CPointer<_cef_context_menu_params_t>) -> cef_context_menu_media_type_t> = CFunc<(CPointer<_cef_context_menu_params_t>) -> cef_context_menu_media_type_t>(
        CPointer<Int8>())
    ///
    /// Returns flags representing the actions supported by the media element, if
    /// any, that the context menu was invoked on.
    /// cef_context_menu_media_state_flags_t(CEF_CALLBACK* get_media_state_flags)(struct _cef_context_menu_params_t* self);
    public var get_media_state_flags: CFunc<(CPointer<_cef_context_menu_params_t>) -> cef_context_menu_media_state_flags_t> = CFunc<(CPointer<_cef_context_menu_params_t>) -> cef_context_menu_media_state_flags_t>(
        CPointer<Int8>())
    ///
    /// Returns the text of the selection, if any, that the context menu was
    /// invoked on.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_selection_text)(struct _cef_context_menu_params_t* self);
    public var get_selection_text: CFunc<(CPointer<_cef_context_menu_params_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_context_menu_params_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns the text of the misspelled word, if any, that the context menu was
    /// invoked on.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_misspelled_word)(struct _cef_context_menu_params_t* self);
    public var get_misspelled_word: CFunc<(CPointer<_cef_context_menu_params_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_context_menu_params_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if suggestions exist, false (0) otherwise. Fills in
    /// |suggestions| from the spell check service for the misspelled word if
    /// there is one.
    ///
    //   int(CEF_CALLBACK* get_dictionary_suggestions)(
    //       struct _cef_context_menu_params_t* self,
    //       cef_string_list_t suggestions);
    public var get_dictionary_suggestions: CFunc<(CPointer<_cef_context_menu_params_t>, cef_string_list_t) -> Int32> = CFunc<(CPointer<_cef_context_menu_params_t>,
            cef_string_list_t) -> Int32>(CPointer<Int8>())
    ///
    /// Returns true (1) if the context menu was invoked on an editable node.
    /// int(CEF_CALLBACK* is_editable)(struct _cef_context_menu_params_t* self);
    public var is_editable: CFunc<(CPointer<_cef_context_menu_params_t>) -> Int32> = CFunc<(CPointer<_cef_context_menu_params_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if the context menu was invoked on an editable node where
    /// spell-check is enabled.
    /// int(CEF_CALLBACK* is_spell_check_enabled)(struct _cef_context_menu_params_t* self);
    public var is_spell_check_enabled: CFunc<(CPointer<_cef_context_menu_params_t>) -> Int32> = CFunc<(CPointer<_cef_context_menu_params_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns flags representing the actions supported by the editable node, if
    /// any, that the context menu was invoked on.
    /// cef_context_menu_edit_state_flags_t(CEF_CALLBACK* get_edit_state_flags)( struct _cef_context_menu_params_t* self);
    public var get_edit_state_flags: CFunc<(CPointer<_cef_context_menu_params_t>) -> cef_context_menu_edit_state_flags_t> = CFunc<(CPointer<_cef_context_menu_params_t>) -> cef_context_menu_edit_state_flags_t>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if the context menu contains items specified by the
    /// renderer process.
    ///int(CEF_CALLBACK* is_custom_menu)(struct _cef_context_menu_params_t* self);
    public var is_custom_menu: CFunc<(CPointer<_cef_context_menu_params_t>) -> Int32> = CFunc<(CPointer<_cef_context_menu_params_t>) -> Int32>(
        CPointer<Int8>())
}

public type cef_context_menu_params_t = _cef_context_menu_params_t
