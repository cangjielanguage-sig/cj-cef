package cef.ffi

///
/// Structure used to represent a download item.
@C
public struct _cef_download_item_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Returns true (1) if this object is valid. Do not call any other functions
    /// if this function returns false (0).
    /// int(CEF_CALLBACK* is_valid)(struct _cef_download_item_t* self);
    public var is_valid: CFunc<(self: CPointer<_cef_download_item_t>) -> Int32> = CFunc<(CPointer<_cef_download_item_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if the download is in progress.
    ///  int(CEF_CALLBACK* is_in_progress)(struct _cef_download_item_t* self);
    public var is_in_progress: CFunc<(self: CPointer<_cef_download_item_t>) -> Int32> = CFunc<(CPointer<_cef_download_item_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if the download is complete.
    /// int(CEF_CALLBACK* is_complete)(struct _cef_download_item_t* self);
    public var is_complete: CFunc<(self: CPointer<_cef_download_item_t>) -> Int32> = CFunc<(CPointer<_cef_download_item_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if the download has been canceled.
    ///int(CEF_CALLBACK* is_canceled)(struct _cef_download_item_t* self);
    public var is_canceled: CFunc<(self: CPointer<_cef_download_item_t>) -> Int32> = CFunc<(CPointer<_cef_download_item_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if the download has been interrupted.
    ///int(CEF_CALLBACK* is_interrupted)(struct _cef_download_item_t* self);
    public var is_interrupted: CFunc<(self: CPointer<_cef_download_item_t>) -> Int32> = CFunc<(CPointer<_cef_download_item_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns the most recent interrupt reason.
    /// cef_download_interrupt_reason_t(CEF_CALLBACK* get_interrupt_reason)(struct _cef_download_item_t* self);
    public var get_interrupt_reason: CFunc<(self: CPointer<_cef_download_item_t>) -> cef_download_interrupt_reason_t> = CFunc<(CPointer<_cef_download_item_t>) -> cef_download_interrupt_reason_t>(
        CPointer<Int8>())
    ///
    /// Returns a simple speed estimate in bytes/s.
    /// int64_t(CEF_CALLBACK* get_current_speed)(struct _cef_download_item_t* self);
    public var get_current_speed: CFunc<(self: CPointer<_cef_download_item_t>) -> Int64> = CFunc<(CPointer<_cef_download_item_t>) -> Int64>(
        CPointer<Int8>())
    ///
    /// Returns the rough percent complete or -1 if the receive total size is
    /// unknown.
    /// int(CEF_CALLBACK* get_percent_complete)(struct _cef_download_item_t* self);
    public var get_percent_complete: CFunc<(self: CPointer<_cef_download_item_t>) -> Int32> = CFunc<(CPointer<_cef_download_item_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns the total number of bytes.
    /// int64_t(CEF_CALLBACK* get_total_bytes)(struct _cef_download_item_t* self);
    public var get_total_bytes: CFunc<(self: CPointer<_cef_download_item_t>) -> Int64> = CFunc<(CPointer<_cef_download_item_t>) -> Int64>(
        CPointer<Int8>())
    ///
    /// Returns the number of received bytes.
    /// int64_t(CEF_CALLBACK* get_received_bytes)(struct _cef_download_item_t* self);
    public var get_received_bytes: CFunc<(self: CPointer<_cef_download_item_t>) -> Int64> = CFunc<(CPointer<_cef_download_item_t>) -> Int64>(
        CPointer<Int8>())
    ///
    /// Returns the time that the download started.
    ///  cef_basetime_t(CEF_CALLBACK* get_start_time)(struct _cef_download_item_t* self);
    public var get_start_time: CFunc<(self: CPointer<_cef_download_item_t>) -> cef_basetime_t> = CFunc<(CPointer<_cef_download_item_t>) -> cef_basetime_t>(
        CPointer<Int8>())
    ///
    /// Returns the time that the download ended.
    ///  cef_basetime_t(CEF_CALLBACK* get_end_time)(struct _cef_download_item_t* self);
    public var get_end_time: CFunc<(self: CPointer<_cef_download_item_t>) -> cef_basetime_t> = CFunc<(CPointer<_cef_download_item_t>) -> cef_basetime_t>(
        CPointer<Int8>())
    ///
    /// Returns the full path to the downloaded or downloading file.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_full_path)( struct _cef_download_item_t* self);
    public var get_full_path: CFunc<(self: CPointer<_cef_download_item_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_download_item_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns the unique identifier for this download.
    /// uint32_t(CEF_CALLBACK* get_id)(struct _cef_download_item_t* self);
    public var get_id: CFunc<(self: CPointer<_cef_download_item_t>) -> UInt32> = CFunc<(CPointer<_cef_download_item_t>) -> UInt32>(
        CPointer<Int8>())
    ///
    /// Returns the URL.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_url)(struct _cef_download_item_t* self);
    public var get_url: CFunc<(self: CPointer<_cef_download_item_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_download_item_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns the original URL before any redirections.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_original_url)(struct _cef_download_item_t* self);
    public var get_original_url: CFunc<(self: CPointer<_cef_download_item_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_download_item_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns the suggested file name.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_suggested_file_name)(struct _cef_download_item_t* self);
    public var get_suggested_file_name: CFunc<(self: CPointer<_cef_download_item_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_download_item_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns the content disposition.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    //  cef_string_userfree_t(CEF_CALLBACK* get_content_disposition)(struct _cef_download_item_t* self);
    public var get_content_disposition: CFunc<(self: CPointer<_cef_download_item_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_download_item_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns the mime type.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    //cef_string_userfree_t(CEF_CALLBACK* get_mime_type)(struct _cef_download_item_t* self);
    public var get_mime_type: CFunc<(self: CPointer<_cef_download_item_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_download_item_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
}

public type cef_download_item_t = _cef_download_item_t
