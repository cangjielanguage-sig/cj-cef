package cef.ffi

///
/// Structure used to represent a web request. The functions of this structure
/// may be called on any thread.
@C
public struct _cef_request_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Returns true (1) if this object is read-only.
    /// int(CEF_CALLBACK* is_read_only)(struct _cef_request_t* self);
    public var is_read_only: CFunc<(self: CPointer<_cef_request_t>) -> Int32> = CFunc<(CPointer<_cef_request_t>) -> Int32>(
        CPointer<Int32>())
    ///
    /// Get the fully qualified URL.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_url)(struct _cef_request_t* self);
    public var get_url: CFunc<(self: CPointer<_cef_request_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_request_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Set the fully qualified URL.
    /// void(CEF_CALLBACK* set_url)(struct _cef_request_t* self,  const cef_string_t* url);
    public var set_url: CFunc<(self: CPointer<_cef_request_t>, url: CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_request_t>,
            CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Get the request function type. The value will default to POST if post data
    /// is provided and GET otherwise.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_method)(struct _cef_request_t* self);
    public var get_method: CFunc<(self: CPointer<_cef_request_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_request_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Set the request function type.
    ///  void(CEF_CALLBACK* set_method)(struct _cef_request_t* self, const cef_string_t* method);
    public var set_method: CFunc<(self: CPointer<_cef_request_t>, method: CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_request_t>,
            CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Set the referrer URL and policy. If non-NULL the referrer URL must be
    /// fully qualified with an HTTP or HTTPS scheme component. Any username,
    /// password or ref component will be removed.
    ///  void(CEF_CALLBACK* set_referrer)(struct _cef_request_t* self, const cef_string_t* referrer_url,  cef_referrer_policy_t policy);
    public var set_referrer: CFunc<(self: CPointer<_cef_request_t>, referrer_url: CPointer<cef_string_t>, policy: cef_referrer_policy_t) -> Unit> = CFunc<(CPointer<_cef_request_t>,
            CPointer<cef_string_t>, cef_referrer_policy_t) -> Unit>(CPointer<Int8>())
    ///
    /// Get the referrer URL.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_referrer_url)(struct _cef_request_t* self);
    public var get_referrer_url: CFunc<(self: CPointer<_cef_request_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_request_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Get the referrer policy.
    /// cef_referrer_policy_t(CEF_CALLBACK* get_referrer_policy)(struct _cef_request_t* self);
    public var get_referrer_policy: CFunc<(self: CPointer<_cef_request_t>) -> cef_referrer_policy_t> = CFunc<(CPointer<_cef_request_t>) -> cef_referrer_policy_t>(
        CPointer<Int8>())
    ///
    /// Get the post data.
    /// struct _cef_post_data_t*(CEF_CALLBACK* get_post_data)(struct _cef_request_t* self);
    public var get_post_data: CFunc<(self: CPointer<_cef_request_t>) -> CPointer<_cef_post_data_t>> = CFunc<(CPointer<_cef_request_t>) -> CPointer<_cef_post_data_t>>(
        CPointer<Int8>())
    ///
    /// Set the post data.
    ///  void(CEF_CALLBACK* set_post_data)(struct _cef_request_t* self, struct _cef_post_data_t* postData);
    public var set_post_data: CFunc<(self: CPointer<_cef_request_t>, postData: CPointer<_cef_post_data_t>) -> Unit> = CFunc<(CPointer<_cef_request_t>,
            CPointer<_cef_post_data_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Get the header values. Will not include the Referer value if any.
    /// void(CEF_CALLBACK* get_header_map)(struct _cef_request_t* self, cef_string_multimap_t headerMap);
    public var get_header_map: CFunc<(self: CPointer<_cef_request_t>, headerMap: cef_string_multimap_t) -> Unit> = CFunc<(CPointer<_cef_request_t>,
            cef_string_multimap_t) -> Unit>(CPointer<Int8>())
    ///
    /// Set the header values. If a Referer value exists in the header map it will
    /// be removed and ignored.
    /// void(CEF_CALLBACK* set_header_map)(struct _cef_request_t* self, cef_string_multimap_t headerMap);
    public var set_header_map: CFunc<(self: CPointer<_cef_request_t>, headerMap: cef_string_multimap_t) -> Unit> = CFunc<(CPointer<_cef_request_t>,
            cef_string_multimap_t) -> Unit>(CPointer<Int8>())
    ///
    /// Returns the first header value for |name| or an NULL string if not found.
    /// Will not return the Referer value if any. Use GetHeaderMap instead if
    /// |name| might have multiple values.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_header_by_name)(struct _cef_request_t* self, const cef_string_t* name);
    public var get_header_by_name: CFunc<(self: CPointer<_cef_request_t>, name: CPointer<cef_string_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_request_t>,
            CPointer<cef_string_t>) -> cef_string_userfree_t>(CPointer<Int8>())
    ///
    /// Set the header |name| to |value|. If |overwrite| is true (1) any existing
    /// values will be replaced with the new value. If |overwrite| is false (0)
    /// any existing values will not be overwritten. The Referer value cannot be
    /// set using this function.
    /// void(CEF_CALLBACK* set_header_by_name)(struct _cef_request_t* self, const cef_string_t* name, const cef_string_t* value, int overwrite);
    public var set_header_by_name: CFunc<(self: CPointer<_cef_request_t>, name: CPointer<cef_string_t>, value: CPointer<cef_string_t>,
        overwrite: Int32) -> Unit> = CFunc<(CPointer<_cef_request_t>, CPointer<cef_string_t>, CPointer<cef_string_t>,
            Int32) -> Unit>(CPointer<Int8>())
    ///
    /// Set all values at one time.
    ///
    //   void(CEF_CALLBACK* set)(struct _cef_request_t* self,
    //                           const cef_string_t* url,
    //                           const cef_string_t* method,
    //                           struct _cef_post_data_t* postData,
    //                           cef_string_multimap_t headerMap);
    public var set: CFunc<(self: CPointer<_cef_request_t>, url: CPointer<cef_string_t>, method: CPointer<cef_string_t>,
        postData: CPointer<_cef_post_data_t>, headerMap: cef_string_multimap_t) -> Unit> = CFunc<(CPointer<_cef_request_t>,
            CPointer<cef_string_t>, CPointer<cef_string_t>, CPointer<_cef_post_data_t>, cef_string_multimap_t) -> Unit>(
        CPointer<Int32>())
    ///
    /// Get the flags used in combination with cef_urlrequest_t. See
    /// cef_urlrequest_flags_t for supported values.
    /// int(CEF_CALLBACK* get_flags)(struct _cef_request_t* self);
    public var get_flags: CFunc<(self: CPointer<_cef_request_t>) -> Int32> = CFunc<(CPointer<_cef_request_t>) -> Int32>(
        CPointer<Int32>())
    ///
    /// Set the flags used in combination with cef_urlrequest_t.  See
    /// cef_urlrequest_flags_t for supported values.
    /// void(CEF_CALLBACK* set_flags)(struct _cef_request_t* self, int flags);
    public var set_flags: CFunc<(self: CPointer<_cef_request_t>, flags: Int32) -> Unit> = CFunc<(CPointer<_cef_request_t>,
            Int32) -> Unit>(CPointer<Int32>())
    ///
    /// Get the URL to the first party for cookies used in combination with
    /// cef_urlrequest_t.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_first_party_for_cookies)(struct _cef_request_t* self);
    public var get_first_party_for_cookies: CFunc<(self: CPointer<_cef_request_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_request_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Set the URL to the first party for cookies used in combination with
    /// cef_urlrequest_t.
    /// void(CEF_CALLBACK* set_first_party_for_cookies)(struct _cef_request_t* self, const cef_string_t* url);
    public var set_first_party_for_cookies: CFunc<(self: CPointer<_cef_request_t>, url: CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_request_t>,
            CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Get the resource type for this request. Only available in the browser
    /// process.
    /// cef_resource_type_t(CEF_CALLBACK* get_resource_type)(  struct _cef_request_t* self);
    public var get_resource_type: CFunc<(self: CPointer<_cef_request_t>) -> cef_resource_type_t> = CFunc<(CPointer<_cef_request_t>) -> cef_resource_type_t>(
        CPointer<Int8>())
    ///
    /// Get the transition type for this request. Only available in the browser
    /// process and only applies to requests that represent a main frame or sub-
    /// frame navigation.
    /// cef_transition_type_t(CEF_CALLBACK* get_transition_type)(struct _cef_request_t* self);
    public var get_transition_type: CFunc<(self: CPointer<_cef_request_t>) -> cef_transition_type_t> = CFunc<(CPointer<_cef_request_t>) -> cef_transition_type_t>(
        CPointer<Int8>())
    ///
    /// Returns the globally unique identifier for this request or 0 if not
    /// specified. Can be used by cef_resource_request_handler_t implementations
    /// in the browser process to track a single request across multiple
    /// callbacks.
    /// uint64_t(CEF_CALLBACK* get_identifier)(struct _cef_request_t* self);
    public var get_identifier: CFunc<(self: CPointer<_cef_request_t>) -> UInt64> = CFunc<(CPointer<_cef_request_t>) -> UInt64>(
        CPointer<Int8>())
}

public type cef_request_t = _cef_request_t

///
/// Create a new cef_request_t object.
///
// CEF_EXPORT cef_request_t* cef_request_create(void);

///
/// Structure used to represent post data for a web request. The functions of
/// this structure may be called on any thread.
@C
public struct _cef_post_data_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Returns true (1) if this object is read-only.
    /// int(CEF_CALLBACK* is_read_only)(struct _cef_post_data_t* self);
    public var is_read_only: CFunc<(self: CPointer<_cef_post_data_t>) -> Int32> = CFunc<(CPointer<_cef_post_data_t>) -> Int32>(
        CPointer<Int32>())
    ///
    /// Returns true (1) if the underlying POST data includes elements that are
    /// not represented by this cef_post_data_t object (for example, multi-part
    /// file upload data). Modifying cef_post_data_t objects with excluded
    /// elements may result in the request failing.
    /// int(CEF_CALLBACK* has_excluded_elements)(struct _cef_post_data_t* self);
    public var has_excluded_elements: CFunc<(self: CPointer<_cef_post_data_t>) -> Int32> = CFunc<(CPointer<_cef_post_data_t>) -> Int32>(
        CPointer<Int32>())
    ///
    /// Returns the number of existing post data elements.
    /// size_t(CEF_CALLBACK* get_element_count)(struct _cef_post_data_t* self);
    public var get_element_count: CFunc<(self: CPointer<_cef_post_data_t>) -> UIntNative> = CFunc<(CPointer<_cef_post_data_t>) -> UIntNative>(
        CPointer<Int8>())
    ///
    /// Retrieve the post data elements.
    /// void(CEF_CALLBACK* get_elements)(struct _cef_post_data_t* self, size_t* elementsCount, struct _cef_post_data_element_t** elements);
    public var get_elements: CFunc<(self: CPointer<_cef_post_data_t>, elementsCount: CPointer<UIntNative>, elements: CPointer<CPointer<_cef_post_data_element_t>>) -> Unit> = CFunc<(CPointer<_cef_post_data_t>,
            CPointer<UIntNative>, CPointer<CPointer<_cef_post_data_element_t>>) -> Unit>(CPointer<Int32>())
    ///
    /// Remove the specified post data element.  Returns true (1) if the removal
    /// succeeds.
    ///int(CEF_CALLBACK* remove_element)(struct _cef_post_data_t* self, struct _cef_post_data_element_t* element);
    public var remove_element: CFunc<(self: CPointer<_cef_post_data_t>, element: CPointer<_cef_post_data_element_t>) -> Int32> = CFunc<(CPointer<_cef_post_data_t>,
            CPointer<_cef_post_data_element_t>) -> Int32>(CPointer<Int8>())
    ///
    /// Add the specified post data element.  Returns true (1) if the add
    /// succeeds.
    ///  int(CEF_CALLBACK* add_element)(struct _cef_post_data_t* self, struct _cef_post_data_element_t* element);
    public var add_element: CFunc<(self: CPointer<_cef_post_data_t>, element: CPointer<_cef_post_data_element_t>) -> Int32> = CFunc<(CPointer<_cef_post_data_t>,
            CPointer<_cef_post_data_element_t>) -> Int32>(CPointer<Int8>())
    ///
    /// Remove all existing post data elements.
    /// void(CEF_CALLBACK* remove_elements)(struct _cef_post_data_t* self);
    public var remove_elements: CFunc<(self: CPointer<_cef_post_data_t>) -> Unit> = CFunc<(CPointer<_cef_post_data_t>) -> Unit>(
        CPointer<Int8>())
}

public type cef_post_data_t = _cef_post_data_t

///
/// Create a new cef_post_data_t object.
///
// CEF_EXPORT cef_post_data_t* cef_post_data_create(void);

///
/// Structure used to represent a single element in the request post data. The
/// functions of this structure may be called on any thread.
@C
public struct _cef_post_data_element_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Returns true (1) if this object is read-only.
    /// int(CEF_CALLBACK* is_read_only)(struct _cef_post_data_element_t* self);
    public var is_read_only: CFunc<(self: CPointer<_cef_post_data_element_t>) -> Int32> = CFunc<(CPointer<_cef_post_data_element_t>) -> Int32>(
        CPointer<Int32>())
    ///
    /// Remove all contents from the post data element.
    /// void(CEF_CALLBACK* set_to_empty)(struct _cef_post_data_element_t* self);
    public var set_to_empty: CFunc<(self: CPointer<_cef_post_data_element_t>) -> Unit> = CFunc<(CPointer<_cef_post_data_element_t>) -> Unit>(
        CPointer<Int8>())
    ///
    /// The post data element will represent a file.
    /// void(CEF_CALLBACK* set_to_file)(struct _cef_post_data_element_t* self, const cef_string_t* fileName);
    public var set_to_file: CFunc<(self: CPointer<_cef_post_data_element_t>, fileName: CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_post_data_element_t>,
            CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
    ///
    /// The post data element will represent bytes.  The bytes passed in will be
    /// copied.
    ///  void(CEF_CALLBACK* set_to_bytes)(struct _cef_post_data_element_t* self, size_t size, const void* bytes);
    public var set_to_bytes: CFunc<(self: CPointer<_cef_post_data_element_t>, size: UIntNative, bytes: CPointer<Unit>) -> Unit> = CFunc<(CPointer<_cef_post_data_element_t>,
            UIntNative, CPointer<Unit>) -> Unit>(CPointer<Int8>())
    ///
    /// Return the type of this post data element.
    ///  cef_postdataelement_type_t(CEF_CALLBACK* get_type)(struct _cef_post_data_element_t* self);
    public var get_type: CFunc<(self: CPointer<_cef_post_data_element_t>) -> cef_postdataelement_type_t> = CFunc<(CPointer<_cef_post_data_element_t>) -> cef_postdataelement_type_t>(
        CPointer<Int8>())
    ///
    /// Return the file name.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    //cef_string_userfree_t(CEF_CALLBACK* get_file)(struct _cef_post_data_element_t* self);
    public var get_file: CFunc<(self: CPointer<_cef_post_data_element_t>) -> CPointer<cef_string_userfree_t>> = CFunc<(CPointer<_cef_post_data_element_t>) -> CPointer<cef_string_userfree_t>>(
        CPointer<Int8>())
    ///
    /// Return the number of bytes.
    /// size_t(CEF_CALLBACK* get_bytes_count)(struct _cef_post_data_element_t* self);
    public var get_bytes_count: CFunc<(self: CPointer<_cef_post_data_element_t>) -> UIntNative> = CFunc<(CPointer<_cef_post_data_element_t>) -> UIntNative>(
        CPointer<Int8>())
    ///
    /// Read up to |size| bytes into |bytes| and return the number of bytes
    /// actually read.
    ///  size_t(CEF_CALLBACK* get_bytes)(struct _cef_post_data_element_t* self,  size_t size, void* bytes);
    public var get_bytes: CFunc<(self: CPointer<_cef_post_data_element_t>, size: UIntNative, bytes: CPointer<Unit>) -> UIntNative> = CFunc<(CPointer<_cef_post_data_element_t>,
            UIntNative, CPointer<Unit>) -> UIntNative>(CPointer<Int8>())
}

public type cef_post_data_element_t = _cef_post_data_element_t

///
/// Create a new cef_post_data_element_t object.
///
// CEF_EXPORT cef_post_data_element_t* cef_post_data_element_create(void);
