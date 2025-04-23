package cef.ffi
///
/// Callback structure used to asynchronously continue a download.
@C
public struct _cef_before_download_callback_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Call to continue the download. Set |download_path| to the full file path
    /// for the download including the file name or leave blank to use the
    /// suggested name and the default temp directory. Set |show_dialog| to true
    /// (1) if you do wish to show the default "Save As" dialog.
    ///
    // void(CEF_CALLBACK* cont)(struct _cef_before_download_callback_t* self,
    //                          const cef_string_t* download_path,
    //                          int show_dialog);
    public var cont: CFunc<(self: CPointer<_cef_before_download_callback_t>, download_path: CPointer<cef_string_t>,
        show_dialog: Int32) -> Unit> = CFunc<(CPointer<_cef_before_download_callback_t>, CPointer<cef_string_t>, Int32) -> Unit>(
        CPointer<Int8>())
}

public type cef_before_download_callback_t = _cef_before_download_callback_t

///
/// Callback structure used to asynchronously cancel a download.
@C
public struct _cef_download_item_callback_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Call to cancel the download.
    /// void(CEF_CALLBACK* cancel)(struct _cef_download_item_callback_t* self);
    public var cancel: CFunc<(CPointer<_cef_download_item_callback_t>) -> Unit> = CFunc<(CPointer<_cef_download_item_callback_t>) -> Unit>(
        CPointer<Int8>())
    ///
    /// Call to pause the download.
    /// void(CEF_CALLBACK* pause)(struct _cef_download_item_callback_t* self);
    public var pause: CFunc<(CPointer<_cef_download_item_callback_t>) -> Unit> = CFunc<(CPointer<_cef_download_item_callback_t>) -> Unit>(
        CPointer<Int8>())
    ///
    /// Call to resume the download.
    /// void(CEF_CALLBACK* resume)(struct _cef_download_item_callback_t* self);
    public var resume: CFunc<(CPointer<_cef_download_item_callback_t>) -> Unit> = CFunc<(CPointer<_cef_download_item_callback_t>) -> Unit>(
        CPointer<Int8>())
}

public type cef_download_item_callback_t = _cef_download_item_callback_t

///
/// Structure used to handle file downloads. The functions of this structure
/// will called on the browser process UI thread.
@C
public struct _cef_download_handler_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Called before a download begins in response to a user-initiated action
    /// (e.g. alt + link click or link click that returns a `Content-Disposition:
    /// attachment` response from the server). |url| is the target download URL
    /// and |request_function| is the target function (GET, POST, etc). Return
    /// true (1) to proceed with the download or false (0) to cancel the download.
    ///
    // int(CEF_CALLBACK* can_download)(struct _cef_download_handler_t* self,
    //                                 struct _cef_browser_t* browser,
    //                                 const cef_string_t* url,
    //                                 const cef_string_t* request_method);
    public var can_download: CFunc<(self: CPointer<_cef_download_handler_t>, browser: CPointer<_cef_browser_t>, url: CPointer<cef_string_t>,
        request_method: CPointer<cef_string_t>) -> Int32> = CFunc<(CPointer<_cef_download_handler_t>, CPointer<_cef_browser_t>,
            CPointer<cef_string_t>, CPointer<cef_string_t>) -> Int32>(CPointer<Int8>())
    ///
    /// Called before a download begins. |suggested_name| is the suggested name
    /// for the download file. Return true (1) and execute |callback| either
    /// asynchronously or in this function to continue or cancel the download.
    /// Return false (0) to proceed with default handling (cancel with Alloy
    /// style, download shelf with Chrome style). Do not keep a reference to
    /// |download_item| outside of this function.
    ///
    // int(CEF_CALLBACK* on_before_download)(
    //     struct _cef_download_handler_t* self,
    //     struct _cef_browser_t* browser,
    //     struct _cef_download_item_t* download_item,
    //     const cef_string_t* suggested_name,
    //     struct _cef_before_download_callback_t* callback);
    public var on_before_download: CFunc<(self: CPointer<_cef_download_handler_t>, browser: CPointer<_cef_browser_t>,
        download_item: CPointer<_cef_download_item_t>, suggested_name: CPointer<cef_string_t>, callback: CPointer<_cef_before_download_callback_t>) -> Int32> = CFunc<(CPointer<_cef_download_handler_t>,
            CPointer<_cef_browser_t>, CPointer<_cef_download_item_t>, CPointer<cef_string_t>, CPointer<_cef_before_download_callback_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Called when a download's status or progress information has been updated.
    /// This may be called multiple times before and after on_before_download().
    /// Execute |callback| either asynchronously or in this function to cancel the
    /// download if desired. Do not keep a reference to |download_item| outside of
    /// this function.
    ///
    // void(CEF_CALLBACK* on_download_updated)(
    //     struct _cef_download_handler_t* self,
    //     struct _cef_browser_t* browser,
    //     struct _cef_download_item_t* download_item,
    //     struct _cef_download_item_callback_t* callback);
    public var on_download_updated: CFunc<(self: CPointer<_cef_download_handler_t>, browser: CPointer<_cef_browser_t>,
        download_item: CPointer<_cef_download_item_t>, callback: CPointer<_cef_download_item_callback_t>) -> Unit> = CFunc<(CPointer<_cef_download_handler_t>,
            CPointer<_cef_browser_t>, CPointer<_cef_download_item_t>, CPointer<_cef_download_item_callback_t>) -> Unit>(
        CPointer<Int8>())
}

public type cef_download_handler_t = _cef_download_handler_t
