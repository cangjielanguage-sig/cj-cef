package cef.ffi

///
/// Implement this structure to handle events related to commands. The functions
/// of this structure will be called on the UI thread.
@C
public struct _cef_command_handler_t {
    ///
    /// Base structure.
    ///cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Called to execute a Chrome command triggered via menu selection or
    /// keyboard shortcut. Values for |command_id| can be found in the
    /// cef_command_ids.h file. |disposition| provides information about the
    /// intended command target. Return true (1) if the command was handled or
    /// false (0) for the default implementation. For context menu commands this
    /// will be called after cef_context_menu_handler_t::OnContextMenuCommand.
    /// Only used with Chrome style.
    ///
    //   int(CEF_CALLBACK* on_chrome_command)(
    //       struct _cef_command_handler_t* self,
    //       struct _cef_browser_t* browser,
    //       int command_id,
    //       cef_window_open_disposition_t disposition);
    public var on_chrome_command: CFunc<(self: CPointer<_cef_command_handler_t>, browser: CPointer<cef_browser_t>,
        command_id: Int32) -> Int32> = CFunc<(CPointer<_cef_command_handler_t>, CPointer<cef_browser_t>, Int32) -> Int32>(
        CPointer<Int8>())
    ///
    /// Called to check if a Chrome app menu item should be visible. Values for
    /// |command_id| can be found in the cef_command_ids.h file. Only called for
    /// menu items that would be visible by default. Only used with Chrome style.
    ///
    //   int(CEF_CALLBACK* is_chrome_app_menu_item_visible)(
    //       struct _cef_command_handler_t* self,
    //       struct _cef_browser_t* browser,
    //       int command_id);
    public var is_chrome_app_menu_item_visible: CFunc<(CPointer<_cef_command_handler_t>, CPointer<cef_browser_t>, Int32) -> Int32> = CFunc<(CPointer<_cef_command_handler_t>,
            CPointer<cef_browser_t>, Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Called to check if a Chrome app menu item should be enabled. Values for
    /// |command_id| can be found in the cef_command_ids.h file. Only called for
    /// menu items that would be enabled by default. Only used with Chrome style.
    ///
    //   int(CEF_CALLBACK* is_chrome_app_menu_item_enabled)(
    //       struct _cef_command_handler_t* self,
    //       struct _cef_browser_t* browser,
    //       int command_id);
    public var is_chrome_app_menu_item_enabled: CFunc<(CPointer<_cef_command_handler_t>, CPointer<cef_browser_t>, Int32) -> Int32> = CFunc<(CPointer<_cef_command_handler_t>,
            CPointer<cef_browser_t>, Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Called during browser creation to check if a Chrome page action icon
    /// should be visible. Only called for icons that would be visible by default.
    /// Only used with Chrome style.
    ///
    //   int(CEF_CALLBACK* is_chrome_page_action_icon_visible)(
    //       struct _cef_command_handler_t* self,
    //       cef_chrome_page_action_icon_type_t icon_type);
    public var is_chrome_page_action_icon_visible: CFunc<(CPointer<_cef_command_handler_t>, Int32) -> Int32> = CFunc<(CPointer<_cef_command_handler_t>,
            Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Called during browser creation to check if a Chrome toolbar button should
    /// be visible. Only called for buttons that would be visible by default. Only
    /// used with Chrome style.
    ///
    //   int(CEF_CALLBACK* is_chrome_toolbar_button_visible)(
    //       struct _cef_command_handler_t* self,
    //       cef_chrome_toolbar_button_type_t button_type);
    public var is_chrome_toolbar_button_visible: CFunc<(CPointer<_cef_command_handler_t>, Int32) -> Int32> = CFunc<(CPointer<_cef_command_handler_t>,
            Int32) -> Int32>(CPointer<Int8>())
}

public type cef_command_handler_t = _cef_command_handler_t
