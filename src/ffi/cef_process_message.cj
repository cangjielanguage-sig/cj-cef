package cef.ffi

///
/// Structure representing a message. Can be used on any process and thread.
@C
public struct _cef_process_message_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Returns true (1) if this object is valid. Do not call any other functions
    /// if this function returns false (0).
    ///int(CEF_CALLBACK* is_valid)(struct _cef_process_message_t* self);
    public var is_valid: CFunc<(self: CPointer<_cef_process_message_t>) -> Int32> = CFunc<(CPointer<_cef_process_message_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if the values of this object are read-only. Some APIs may
    /// expose read-only objects.
    /// int(CEF_CALLBACK* is_read_only)(struct _cef_process_message_t* self);
    public var is_read_only: CFunc<(self: CPointer<_cef_process_message_t>) -> Int32> = CFunc<(CPointer<_cef_process_message_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns a writable copy of this object. Returns nullptr when message
    /// contains a shared memory region.
    ///struct _cef_process_message_t*(CEF_CALLBACK* copy)(struct _cef_process_message_t* self);
    public var copy: CFunc<(self: CPointer<_cef_process_message_t>) -> CPointer<_cef_process_message_t>> = CFunc<(CPointer<_cef_process_message_t>) -> CPointer<_cef_process_message_t>>(
        CPointer<Int8>())
    ///
    /// Returns the message name.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_name)(struct _cef_process_message_t* self);
    public var get_name: CFunc<(self: CPointer<_cef_process_message_t>) -> CPointer<cef_string_userfree_t>> = CFunc<(CPointer<_cef_process_message_t>) -> CPointer<cef_string_userfree_t>>(
        CPointer<Int8>())
    ///
    /// Returns the list of arguments. Returns nullptr when message contains a
    /// shared memory region.
    /// struct _cef_list_value_t*(CEF_CALLBACK* get_argument_list)(struct _cef_process_message_t* self);
    public var get_argument_list: CFunc<(self: CPointer<_cef_process_message_t>) -> CPointer<_cef_list_value_t>> = CFunc<(CPointer<_cef_process_message_t>) -> CPointer<_cef_list_value_t>>(
        CPointer<Int8>())
    ///
    /// Returns the shared memory region. Returns nullptr when message contains an
    /// argument list.
    /// struct _cef_shared_memory_region_t*(CEF_CALLBACK* get_shared_memory_region)(struct _cef_process_message_t* self);
    public var get_shared_memory_region: CFunc<(self: CPointer<_cef_process_message_t>) -> CPointer<_cef_shared_memory_region_t>> = CFunc<(CPointer<_cef_process_message_t>) -> CPointer<_cef_shared_memory_region_t>>(
        CPointer<Int8>())
}

public type cef_process_message_t = _cef_process_message_t

///
/// Create a new cef_process_message_t object with the specified name.
///
// CEF_EXPORT cef_process_message_t* cef_process_message_create(
//     const cef_string_t* name);
