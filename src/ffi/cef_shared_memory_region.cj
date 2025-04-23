package cef.ffi

///
/// Structure that wraps platform-dependent share memory region mapping.
@C
public struct _cef_shared_memory_region_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Returns true (1) if the mapping is valid.
    /// int(CEF_CALLBACK* is_valid)(struct _cef_shared_memory_region_t* self);
    public var is_valid: CFunc<(self: CPointer<_cef_shared_memory_region_t>) -> Int32> = CFunc<(CPointer<_cef_shared_memory_region_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns the size of the mapping in bytes. Returns 0 for invalid instances.
    /// size_t(CEF_CALLBACK* size)(struct _cef_shared_memory_region_t* self);
    public var size: CFunc<(self: CPointer<_cef_shared_memory_region_t>) -> UInt64> = CFunc<(CPointer<_cef_shared_memory_region_t>) -> UInt64>(
        CPointer<Int8>())
    ///
    /// Returns the pointer to the memory. Returns nullptr for invalid instances.
    /// The returned pointer is only valid for the life span of this object.
    /// void*(CEF_CALLBACK* memory)(struct _cef_shared_memory_region_t* self);
    public var memory: CFunc<(self: CPointer<_cef_shared_memory_region_t>) -> CPointer<Int8>> = CFunc<(CPointer<_cef_shared_memory_region_t>) -> CPointer<Int8>>(
        CPointer<Int8>())
}

public type cef_shared_memory_region_t = _cef_shared_memory_region_t
