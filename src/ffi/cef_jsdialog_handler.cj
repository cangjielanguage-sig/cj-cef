package cef.ffi

///
/// Callback structure used for asynchronous continuation of JavaScript dialog
/// requests.
@C
public struct _cef_jsdialog_callback_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Continue the JS dialog request. Set |success| to true (1) if the OK button
    /// was pressed. The |user_input| value should be specified for prompt
    /// dialogs.
    ///
    // void(CEF_CALLBACK* cont)(struct _cef_jsdialog_callback_t* self,
    //                          int success,
    //                          const cef_string_t* user_input);
    public var cont: CFunc<(self: CPointer<_cef_jsdialog_callback_t>, success: Int32, user_input: CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_jsdialog_callback_t>,
            Int32, CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
}

public type cef_jsdialog_callback_t = _cef_jsdialog_callback_t

///
/// Implement this structure to handle events related to JavaScript dialogs. The
/// functions of this structure will be called on the UI thread.
@C
public struct _cef_jsdialog_handler_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Called to run a JavaScript dialog. If |origin_url| is non-NULL it can be
    /// passed to the CefFormatUrlForSecurityDisplay function to retrieve a secure
    /// and user-friendly display string. The |default_prompt_text| value will be
    /// specified for prompt dialogs only. Set |suppress_message| to true (1) and
    /// return false (0) to suppress the message (suppressing messages is
    /// preferable to immediately executing the callback as this is used to detect
    /// presumably malicious behavior like spamming alert messages in
    /// onbeforeunload). Set |suppress_message| to false (0) and return false (0)
    /// to use the default implementation (the default implementation will show
    /// one modal dialog at a time and suppress any additional dialog requests
    /// until the displayed dialog is dismissed). Return true (1) if the
    /// application will use a custom dialog or if the callback has been executed
    /// immediately. Custom dialogs may be either modal or modeless. If a custom
    /// dialog is used the application must execute |callback| once the custom
    /// dialog is dismissed.
    ///
    // int(CEF_CALLBACK* on_jsdialog)(struct _cef_jsdialog_handler_t* self,
    //                                struct _cef_browser_t* browser,
    //                                const cef_string_t* origin_url,
    //                                cef_jsdialog_type_t dialog_type,
    //                                const cef_string_t* message_text,
    //                                const cef_string_t* default_prompt_text,
    //                                struct _cef_jsdialog_callback_t* callback,
    //                                int* suppress_message);
    public var on_jsdialog: CFunc<(self: CPointer<_cef_jsdialog_handler_t>, browser: CPointer<cef_browser_t>, origin_url: CPointer<cef_string_t>,
        dialog_type: cef_jsdialog_type_t, message_text: CPointer<cef_string_t>, default_prompt_text: CPointer<cef_string_t>,
        callback: CPointer<cef_jsdialog_callback_t>, suppress_message: CPointer<Int32>) -> Int32> = CFunc<(CPointer<_cef_jsdialog_handler_t>,
            CPointer<cef_browser_t>, CPointer<cef_string_t>, cef_jsdialog_type_t, CPointer<cef_string_t>, CPointer<cef_string_t>,
            CPointer<cef_jsdialog_callback_t>, CPointer<Int32>) -> Int32>(CPointer<Int8>())
    ///
    /// Called to run a dialog asking the user if they want to leave a page.
    /// Return false (0) to use the default dialog implementation. Return true (1)
    /// if the application will use a custom dialog or if the callback has been
    /// executed immediately. Custom dialogs may be either modal or modeless. If a
    /// custom dialog is used the application must execute |callback| once the
    /// custom dialog is dismissed.
    ///
    // int(CEF_CALLBACK* on_before_unload_dialog)(
    //     struct _cef_jsdialog_handler_t* self,
    //     struct _cef_browser_t* browser,
    //     const cef_string_t* message_text,
    //     int is_reload,
    //     struct _cef_jsdialog_callback_t* callback);
    public var on_before_unload_dialog: CFunc<(self: CPointer<_cef_jsdialog_handler_t>, browser: CPointer<cef_browser_t>,
        message_text: CPointer<cef_string_t>, is_reload: Int32, callback: CPointer<cef_jsdialog_callback_t>) -> Int32> = CFunc<(CPointer<_cef_jsdialog_handler_t>,
            CPointer<cef_browser_t>, CPointer<cef_string_t>, Int32, CPointer<cef_jsdialog_callback_t>) -> Int32>(
        CPointer<Int8>())
    /// Called to cancel any pending dialogs and reset any saved dialog state.
    /// Will be called due to events like page navigation irregardless of whether
    /// any dialogs are currently pending.
    ///
    // void(CEF_CALLBACK* on_reset_dialog_state)(
    //     struct _cef_jsdialog_handler_t* self,
    //     struct _cef_browser_t* browser);
    public var on_reset_dialog_state: CFunc<(self: CPointer<_cef_jsdialog_handler_t>, browser: CPointer<cef_browser_t>) -> Unit> = CFunc<(CPointer<_cef_jsdialog_handler_t>,
            CPointer<cef_browser_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Called when the dialog is closed.
    ///
    // void(CEF_CALLBACK* on_dialog_closed)(struct _cef_jsdialog_handler_t* self,
    //                                      struct _cef_browser_t* browser);
    public var on_dialog_closed: CFunc<(self: CPointer<_cef_jsdialog_handler_t>, browser: CPointer<cef_browser_t>) -> Unit> = CFunc<(CPointer<_cef_jsdialog_handler_t>,
            CPointer<cef_browser_t>) -> Unit>(CPointer<Int8>())
}

public type cef_jsdialog_handler_t = _cef_jsdialog_handler_t
