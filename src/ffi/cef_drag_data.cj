package cef.ffi

///
/// Structure used to represent drag data. The functions of this structure may
/// be called on any thread.
@C
public struct _cef_drag_data_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t();

    ///
    /// Returns a copy of the current object.
    /// struct _cef_drag_data_t*(CEF_CALLBACK* clone)(struct _cef_drag_data_t* self);
    public var clone: CFunc<(self: CPointer<_cef_drag_data_t>) -> CPointer<_cef_drag_data_t>> = CFunc<(CPointer<_cef_drag_data_t>) -> CPointer<_cef_drag_data_t>>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if this object is read-only.
    ///int(CEF_CALLBACK* is_read_only)(struct _cef_drag_data_t* self);

    ///
    /// Returns true (1) if the drag data is a link.
    /// int(CEF_CALLBACK* is_link)(struct _cef_drag_data_t* self);
    public var is_link: CFunc<(self: CPointer<_cef_drag_data_t>) -> Int32> = CFunc<(CPointer<_cef_drag_data_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if the drag data is a text or html fragment.
    ///int(CEF_CALLBACK* is_fragment)(struct _cef_drag_data_t* self);
    public var is_fragment: CFunc<(self: CPointer<_cef_drag_data_t>) -> Int32> = CFunc<(CPointer<_cef_drag_data_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if the drag data is a file.
    /// int(CEF_CALLBACK* is_file)(struct _cef_drag_data_t* self);
    public var is_file: CFunc<(self: CPointer<_cef_drag_data_t>) -> Int32> = CFunc<(CPointer<_cef_drag_data_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Return the link URL that is being dragged.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_link_url)(struct _cef_drag_data_t* self);
    public var get_link_url: CFunc<(self: CPointer<_cef_drag_data_t>) -> cef_string_userfree_t> = 
        CFunc<(CPointer<_cef_drag_data_t>) -> cef_string_userfree_t>(CPointer<Int8>())
    ///
    /// Return the title associated with the link being dragged.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_link_title)(struct _cef_drag_data_t* self);
    public var get_link_title: CFunc<(self: CPointer<_cef_drag_data_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_drag_data_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Return the metadata, if any, associated with the link being dragged.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_link_metadata)(struct _cef_drag_data_t* self);
    public var get_link_metadata: CFunc<(self: CPointer<_cef_drag_data_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_drag_data_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Return the plain text fragment that is being dragged.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_fragment_text)(struct _cef_drag_data_t* self);
    public var get_fragment_text: CFunc<(self: CPointer<_cef_drag_data_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_drag_data_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Return the text/html fragment that is being dragged.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    //cef_string_userfree_t(CEF_CALLBACK* get_fragment_html)(struct _cef_drag_data_t* self);
    public var get_fragment_html: CFunc<(self: CPointer<_cef_drag_data_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_drag_data_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Return the base URL that the fragment came from. This value is used for
    /// resolving relative URLs and may be NULL.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_fragment_base_url)(struct _cef_drag_data_t* self);
    public var get_fragment_base_url: CFunc<(self: CPointer<_cef_drag_data_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_drag_data_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Return the name of the file being dragged out of the browser window.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_file_name)(struct _cef_drag_data_t* self);
    public var get_file_name: CFunc<(self: CPointer<_cef_drag_data_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_drag_data_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Write the contents of the file being dragged out of the web view into
    /// |writer|. Returns the number of bytes sent to |writer|. If |writer| is
    /// NULL this function will return the size of the file contents in bytes.
    /// Call get_file_name() to get a suggested name for the file.
    /// size_t(CEF_CALLBACK* get_file_contents)(struct _cef_drag_data_t* self,struct _cef_stream_writer_t* writer);
    public var get_file_contents: CFunc<(self: CPointer<_cef_drag_data_t>, writer: CPointer<_cef_stream_writer_t>) -> UInt64> = CFunc<(CPointer<_cef_drag_data_t>,
            CPointer<_cef_stream_writer_t>) -> UInt64>(CPointer<Int8>())
    ///
    /// Retrieve the list of file names that are being dragged into the browser
    /// window.
    /// int(CEF_CALLBACK* get_file_names)(struct _cef_drag_data_t* self, cef_string_list_t names);
    public var get_file_names: CFunc<(self: CPointer<_cef_drag_data_t>, names: cef_string_list_t) -> Int32> = CFunc<(CPointer<_cef_drag_data_t>,
            cef_string_list_t) -> Int32>(CPointer<Int8>())
    ///
    /// Retrieve the list of file paths that are being dragged into the browser
    /// window.
    /// int(CEF_CALLBACK* get_file_paths)(struct _cef_drag_data_t* self, cef_string_list_t paths);
    public var get_file_paths: CFunc<(self: CPointer<_cef_drag_data_t>, paths: cef_string_list_t) -> Int32> = CFunc<(CPointer<_cef_drag_data_t>,
            cef_string_list_t) -> Int32>(CPointer<Int8>())
    ///
    /// Set the link URL that is being dragged.
    /// void(CEF_CALLBACK* set_link_url)(struct _cef_drag_data_t* self, const cef_string_t* url);
    public var set_link_url: CFunc<(self: CPointer<_cef_drag_data_t>, url: CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_drag_data_t>,
            CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Set the title associated with the link being dragged.
    /// void(CEF_CALLBACK* set_link_title)(struct _cef_drag_data_t* self, const cef_string_t* title);
    public var set_link_title: CFunc<(self: CPointer<_cef_drag_data_t>, title: CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_drag_data_t>,
            CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Set the metadata associated with the link being dragged.
    /// void(CEF_CALLBACK* set_link_metadata)(struct _cef_drag_data_t* self, const cef_string_t* data);
    public var set_link_metadata: CFunc<(self: CPointer<_cef_drag_data_t>, data: CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_drag_data_t>,
            CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Set the plain text fragment that is being dragged.
    /// void(CEF_CALLBACK* set_fragment_text)(struct _cef_drag_data_t* self, const cef_string_t* text);
    public var set_fragment_text: CFunc<(self: CPointer<_cef_drag_data_t>, text: CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_drag_data_t>,
            CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Set the text/html fragment that is being dragged.
    /// void(CEF_CALLBACK* set_fragment_html)(struct _cef_drag_data_t* self, const cef_string_t* html);
    public var set_fragment_html: CFunc<(self: CPointer<_cef_drag_data_t>, html: CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_drag_data_t>,
            CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Set the base URL that the fragment came from.
    /// void(CEF_CALLBACK* set_fragment_base_url)(struct _cef_drag_data_t* self, const cef_string_t* base_url);
    public var set_fragment_base_url: CFunc<(self: CPointer<_cef_drag_data_t>, base_url: CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_drag_data_t>,
            CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Reset the file contents. You should do this before calling
    /// cef_browser_host_t::DragTargetDragEnter as the web view does not allow us
    /// to drag in this kind of data.
    /// void(CEF_CALLBACK* reset_file_contents)(struct _cef_drag_data_t* self);
    public var reset_file_contents: CFunc<(self: CPointer<_cef_drag_data_t>) -> Unit> = CFunc<(CPointer<_cef_drag_data_t>) -> Unit>(
        CPointer<Int8>())
    ///
    /// Add a file that is being dragged into the webview.
    ///
    //   void(CEF_CALLBACK* add_file)(struct _cef_drag_data_t* self,
    //                                const cef_string_t* path,
    //                                const cef_string_t* display_name);
    public var add_file: CFunc<(self: CPointer<_cef_drag_data_t>, path: CPointer<cef_string_t>, display_name: CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_drag_data_t>,
            CPointer<cef_string_t>, CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Clear list of filenames.
    /// void(CEF_CALLBACK* clear_filenames)(struct _cef_drag_data_t* self);
    public var clear_filenames: CFunc<(self: CPointer<_cef_drag_data_t>) -> Unit> = CFunc<(CPointer<_cef_drag_data_t>) -> Unit>(
        CPointer<Int8>())
    ///
    /// Get the image representation of drag data. May return NULL if no image
    /// representation is available.
    /// struct _cef_image_t*(CEF_CALLBACK* get_image)(struct _cef_drag_data_t* self);
    public var get_image: CFunc<(self: CPointer<_cef_drag_data_t>) -> Unit> = CFunc<(CPointer<_cef_drag_data_t>) -> Unit>(
        CPointer<Int8>())
    ///
    /// Get the image hotspot (drag start location relative to image dimensions).
    /// cef_point_t(CEF_CALLBACK* get_image_hotspot)(struct _cef_drag_data_t* self);
    public var get_image_hotspot: CFunc<(self: CPointer<_cef_drag_data_t>) -> Unit> = CFunc<(CPointer<_cef_drag_data_t>) -> Unit>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if an image representation of drag data is available.
    /// int(CEF_CALLBACK* has_image)(struct _cef_drag_data_t* self);
    public var has_image: CFunc<(self: CPointer<_cef_drag_data_t>) -> Unit> = CFunc<(CPointer<_cef_drag_data_t>) -> Unit>(
        CPointer<Int8>())
}

public type cef_drag_data_t = _cef_drag_data_t

///
/// Create a new cef_drag_data_t object.
///
// CEF_EXPORT cef_drag_data_t* cef_drag_data_create(void);
