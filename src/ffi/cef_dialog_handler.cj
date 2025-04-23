package cef.ffi

///
/// Callback structure for asynchronous continuation of file dialog requests.
@C
public struct _cef_file_dialog_callback_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Continue the file selection. |file_paths| should be a single value or a
    /// list of values depending on the dialog mode. An NULL |file_paths| value is
    /// treated the same as calling cancel().
    /// void(CEF_CALLBACK* cont)(struct _cef_file_dialog_callback_t* self, cef_string_list_t file_paths);
    public var cont: CFunc<(self: CPointer<_cef_file_dialog_callback_t>, file_paths: cef_string_list_t) -> Unit> = CFunc<(self: CPointer<_cef_file_dialog_callback_t>,
            file_paths: cef_string_list_t) -> Unit>(CPointer<Int8>())
    ///
    /// Cancel the file selection.
    ///  void(CEF_CALLBACK* cancel)(struct _cef_file_dialog_callback_t* self);
    public var cancel: CFunc<(self: CPointer<_cef_file_dialog_callback_t>) -> Unit> = CFunc<(self: CPointer<_cef_file_dialog_callback_t>) -> Unit>(
        CPointer<Int8>())
}

public type cef_file_dialog_callback_t = _cef_file_dialog_callback_t

///
/// Implement this structure to handle dialog events. The functions of this
/// structure will be called on the browser process UI thread.
@C
public struct _cef_dialog_handler_t {
    ///
    /// Base structure.
    ///  cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Called to run a file chooser dialog. |mode| represents the type of dialog
    /// to display. |title| to the title to be used for the dialog and may be NULL
    /// to show the default title ("Open" or "Save" depending on the mode).
    /// |default_file_path| is the path with optional directory and/or file name
    /// component that should be initially selected in the dialog.
    /// |accept_filters| are used to restrict the selectable file types and may be
    /// any combination of valid lower-cased MIME types (e.g. "text/*" or
    /// "image/*") and individual file extensions (e.g. ".txt" or ".png").
    /// |accept_extensions| provides the semicolon-delimited expansion of MIME
    /// types to file extensions (if known, or NULL string otherwise).
    /// |accept_descriptions| provides the descriptions for MIME types (if known,
    /// or NULL string otherwise). For example, the "image/*" mime type might have
    /// extensions ".png;.jpg;.bmp;..." and description "Image Files".
    /// |accept_filters|, |accept_extensions| and |accept_descriptions| will all
    /// be the same size. To display a custom dialog return true (1) and execute
    /// |callback| either inline or at a later time. To display the default dialog
    /// return false (0). If this function returns false (0) it may be called an
    /// additional time for the same dialog (both before and after MIME type
    /// expansion).
    ///
    // int(CEF_CALLBACK* on_file_dialog)(
    //     struct _cef_dialog_handler_t* self,
    //     struct _cef_browser_t* browser,
    //     cef_file_dialog_mode_t mode,
    //     const cef_string_t* title,
    //     const cef_string_t* default_file_path,
    //     cef_string_list_t accept_filters,
    //     cef_string_list_t accept_extensions,
    //     cef_string_list_t accept_descriptions,
    //     struct _cef_file_dialog_callback_t* callback);
    public var on_file_dialog: CFunc<(self: CPointer<_cef_dialog_handler_t>, browser: CPointer<_cef_browser_t>, mode: cef_file_dialog_mode_t,
        title: CPointer<cef_string_t>, default_file_path: CPointer<cef_string_t>, accept_filters: cef_string_list_t,
        accept_extensions: cef_string_list_t, accept_descriptions: cef_string_list_t) -> Int8> = CFunc<(CPointer<_cef_dialog_handler_t>,
            CPointer<_cef_browser_t>, cef_file_dialog_mode_t, CPointer<cef_string_t>, CPointer<cef_string_t>,
            cef_string_list_t, cef_string_list_t, cef_string_list_t) -> Int8>(CPointer<Int8>())
}

public type cef_dialog_handler_t = _cef_dialog_handler_t
