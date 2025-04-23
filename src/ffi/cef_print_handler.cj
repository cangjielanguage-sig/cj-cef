package cef.ffi

///
/// Callback structure for asynchronous continuation of print dialog requests.
@C
public struct _cef_print_dialog_callback_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Continue printing with the specified |settings|.
    ///
    // void(CEF_CALLBACK* cont)(struct _cef_print_dialog_callback_t* self,
    //                          struct _cef_print_settings_t* settings);
    public var cont: CFunc<(self: CPointer<_cef_print_dialog_callback_t>, settings: CPointer<_cef_print_settings_t>) -> Unit> = CFunc<(CPointer<_cef_print_dialog_callback_t>,
            CPointer<_cef_print_settings_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Cancel the printing.
    /// void(CEF_CALLBACK* cancel)(struct _cef_print_dialog_callback_t* self);
    public var cancel: CFunc<(CPointer<_cef_print_dialog_callback_t>) -> Unit> = CFunc<(CPointer<_cef_print_dialog_callback_t>) -> Unit>(
        CPointer<Int8>())
}

public type cef_print_dialog_callback_t = _cef_print_dialog_callback_t
///
/// Callback structure for asynchronous continuation of print job requests.
@C
public struct _cef_print_job_callback_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Indicate completion of the print job.
    /// void(CEF_CALLBACK* cont)(struct _cef_print_job_callback_t* self);
    public var cont: CFunc<(CPointer<_cef_print_job_callback_t>) -> Unit> = CFunc<(CPointer<_cef_print_job_callback_t>) -> Unit>(
        CPointer<Int8>())
}

public type cef_print_job_callback_t = _cef_print_job_callback_t

///
/// Implement this structure to handle printing on Linux. Each browser will have
/// only one print job in progress at a time. The functions of this structure
/// will be called on the browser process UI thread.
@C
public struct _cef_print_handler_t {
    ///
    /// Base structure.
    ///  cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Called when printing has started for the specified |browser|. This
    /// function will be called before the other OnPrint*() functions and
    /// irrespective of how printing was initiated (e.g.
    /// cef_browser_host_t::print(), JavaScript window.print() or PDF extension
    /// print button).
    ///
    // void(CEF_CALLBACK* on_print_start)(struct _cef_print_handler_t* self,
    //                                    struct _cef_browser_t* browser);
    public var on_print_start: CFunc<(CPointer<_cef_print_handler_t>, CPointer<_cef_browser_t>) -> Unit> = CFunc<(CPointer<_cef_print_handler_t>,
            CPointer<_cef_browser_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Synchronize |settings| with client state. If |get_defaults| is true (1)
    /// then populate |settings| with the default print settings. Do not keep a
    /// reference to |settings| outside of this callback.
    ///
    // void(CEF_CALLBACK* on_print_settings)(struct _cef_print_handler_t* self,
    //                                       struct _cef_browser_t* browser,
    //                                       struct _cef_print_settings_t* settings,
    //                                       int get_defaults);
    public var on_print_settings: CFunc<(CPointer<_cef_print_handler_t>, CPointer<_cef_browser_t>, CPointer<_cef_print_settings_t>,
        Int32) -> Unit> = CFunc<(CPointer<_cef_print_handler_t>, CPointer<_cef_browser_t>, CPointer<_cef_print_settings_t>,
            Int32) -> Unit>(CPointer<Int8>())
    ///
    /// Show the print dialog. Execute |callback| once the dialog is dismissed.
    /// Return true (1) if the dialog will be displayed or false (0) to cancel the
    /// printing immediately.
    ///
    // int(CEF_CALLBACK* on_print_dialog)(
    //     struct _cef_print_handler_t* self,
    //     struct _cef_browser_t* browser,
    //     int has_selection,
    //     struct _cef_print_dialog_callback_t* callback);
    public var on_print_dialog: CFunc<(CPointer<_cef_print_handler_t>, CPointer<_cef_browser_t>, Int32, CPointer<_cef_print_dialog_callback_t>) -> Int32> = CFunc<(CPointer<_cef_print_handler_t>,
            CPointer<_cef_browser_t>, Int32, CPointer<_cef_print_dialog_callback_t>) -> Int32>(CPointer<Int8>())
    ///
    /// Send the print job to the printer. Execute |callback| once the job is
    /// completed. Return true (1) if the job will proceed or false (0) to cancel
    /// the job immediately.
    ///
    // int(CEF_CALLBACK* on_print_job)(struct _cef_print_handler_t* self,
    //                                 struct _cef_browser_t* browser,
    //                                 const cef_string_t* document_name,
    //                                 const cef_string_t* pdf_file_path,
    //                                 struct _cef_print_job_callback_t* callback);
    public var on_print_job: CFunc<(CPointer<_cef_print_handler_t>, CPointer<_cef_browser_t>, CPointer<cef_string_t>,
        CPointer<cef_string_t>, CPointer<_cef_print_job_callback_t>) -> Int32> = CFunc<(CPointer<_cef_print_handler_t>,
            CPointer<_cef_browser_t>, CPointer<cef_string_t>, CPointer<cef_string_t>, CPointer<_cef_print_job_callback_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Reset client state related to printing.
    ///
    // void(CEF_CALLBACK* on_print_reset)(struct _cef_print_handler_t* self,
    //                                    struct _cef_browser_t* browser);
    public var on_print_reset: CFunc<(CPointer<_cef_print_handler_t>, CPointer<_cef_browser_t>) -> Unit> = CFunc<(CPointer<_cef_print_handler_t>,
            CPointer<_cef_browser_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Return the PDF paper size in device units. Used in combination with
    /// cef_browser_host_t::print_to_pdf().
    ///
    // cef_size_t(CEF_CALLBACK* get_pdf_paper_size)(
    //     struct _cef_print_handler_t* self,
    //     struct _cef_browser_t* browser,
    //     int device_units_per_inch);
    public var get_pdf_paper_size: CFunc<(CPointer<_cef_print_handler_t>, CPointer<_cef_browser_t>, Int32) -> cef_size_t> = CFunc<(CPointer<_cef_print_handler_t>,
            CPointer<_cef_browser_t>, Int32) -> cef_size_t>(CPointer<Int8>())
}

public type cef_print_handler_t = _cef_print_handler_t
