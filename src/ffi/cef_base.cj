package cef.ffi

///
// All ref-counted framework structures must include this structure first.
@C
public struct _cef_base_ref_counted_t {
    ///
    // Size of the data structure.
    ///size_t size;
    public var size: UIntNative = 0
    ///
    // Called to increment the reference count for the object. Should be called
    // for every new copy of a pointer to a given object.
    ///void(CEF_CALLBACK* add_ref)(struct _cef_base_ref_counted_t* self);
    public var add_ref: CFunc<(self: CPointer<_cef_base_ref_counted_t>) -> Unit> = CFunc<(CPointer<_cef_base_ref_counted_t>) -> Unit>(
        CPointer<Int8>())
    ///
    // Called to decrement the reference count for the object. If the reference
    // count falls to 0 the object should self-delete. Returns true (1) if the
    // resulting reference count is 0.
    ///int(CEF_CALLBACK* release)(struct _cef_base_ref_counted_t* self);
    public var release: CFunc<(self: CPointer<_cef_base_ref_counted_t>) -> Int32> = CFunc<(CPointer<_cef_base_ref_counted_t>) -> Int32>(
        CPointer<Int8>())
    ///
    // Returns true (1) if the current reference count is 1.
    /// int(CEF_CALLBACK* has_one_ref)(struct _cef_base_ref_counted_t* self);
    public var has_one_ref: CFunc<(self: CPointer<_cef_base_ref_counted_t>) -> Int32> = CFunc<(CPointer<_cef_base_ref_counted_t>) -> Int32>(
        CPointer<Int8>())
    ///
    // Returns true (1) if the current reference count is at least 1.
    /// int(CEF_CALLBACK* has_at_least_one_ref)(struct _cef_base_ref_counted_t* self);
    public var has_at_least_one_ref: CFunc<(self: CPointer<_cef_base_ref_counted_t>) -> Int32> = CFunc<(CPointer<_cef_base_ref_counted_t>) -> Int32>(
        CPointer<Int8>())
}

public type cef_base_ref_counted_t = _cef_base_ref_counted_t

///
// All scoped framework structures must include this structure first.
///
// typedef struct _cef_base_scoped_t {
//   ///
//   // Size of the data structure.
//   ///
//   size_t size;

//   ///
//   // Called to delete this object. May be NULL if the object is not owned.
//   ///
//   void(CEF_CALLBACK* del)(struct _cef_base_scoped_t* self);

// } cef_base_scoped_t;
