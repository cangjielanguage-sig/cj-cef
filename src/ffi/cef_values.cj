package cef.ffi

/// Structure representing a binary value. Can be used on any process and
/// thread.
@C
public struct _cef_binary_value_t {
    /// Base structure.
    ///cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    /// Returns true (1) if this object is valid. This object may become invalid
    /// if the underlying data is owned by another object (e.g. list or
    /// dictionary) and that other object is then modified or destroyed. Do not
    /// call any other functions if this function returns false (0).
    /// int(CEF_CALLBACK* is_valid)(struct _cef_binary_value_t* self);
    public var is_valid: CFunc<(self: CPointer<_cef_binary_value_t>) -> Int32> = CFunc<(CPointer<_cef_binary_value_t>) -> Int32>(
        CPointer<Int8>())
    /// Returns true (1) if this object is currently owned by another object.
    /// int(CEF_CALLBACK* is_owned)(struct _cef_binary_value_t* self);
    public var is_owned: CFunc<(self: CPointer<_cef_binary_value_t>) -> Int32> = CFunc<(CPointer<_cef_binary_value_t>) -> Int32>(
        CPointer<Int8>())
    /// Returns true (1) if this object and |that| object have the same underlying
    /// data.
    ///int(CEF_CALLBACK* is_same)(struct _cef_binary_value_t* self, struct _cef_binary_value_t* that);
    public var is_same: CFunc<(self: CPointer<_cef_binary_value_t>, that: CPointer<_cef_binary_value_t>) -> Int32> = CFunc<(CPointer<_cef_binary_value_t>,
            CPointer<_cef_binary_value_t>) -> Int32>(CPointer<Int8>())
    /// Returns true (1) if this object and |that| object have an equivalent
    /// underlying value but are not necessarily the same object.
    ///int(CEF_CALLBACK* is_equal)(struct _cef_binary_value_t* self,struct _cef_binary_value_t* that);
    public var is_equal: CFunc<(self: CPointer<_cef_binary_value_t>, that: CPointer<_cef_binary_value_t>) -> Int32> = CFunc<(CPointer<_cef_binary_value_t>,
            CPointer<_cef_binary_value_t>) -> Int32>(CPointer<Int8>())
    /// Returns a copy of this object. The data in this object will also be
    /// copied.
    ///struct _cef_binary_value_t*(CEF_CALLBACK* copy)(struct _cef_binary_value_t* self);
    public var copy: CFunc<(self: CPointer<_cef_binary_value_t>) -> CPointer<_cef_binary_value_t>> = CFunc<(CPointer<_cef_binary_value_t>) -> CPointer<_cef_binary_value_t>>(
        CPointer<Int8>())
    /// Returns a pointer to the beginning of the memory block. The returned
    /// pointer is valid as long as the cef_binary_value_t is alive.
    /// const void*(CEF_CALLBACK* get_raw_data)(struct _cef_binary_value_t* self);
    public var get_raw_data: CFunc<(self: CPointer<_cef_binary_value_t>) -> CPointer<Unit>> = CFunc<(CPointer<_cef_binary_value_t>) -> CPointer<Unit>>(
        CPointer<Int8>())
    /// Returns the data size.
    ///size_t(CEF_CALLBACK* get_size)(struct _cef_binary_value_t* self);
    public var get_size: CFunc<(self: CPointer<_cef_binary_value_t>) -> UIntNative> = CFunc<(CPointer<_cef_binary_value_t>) -> UIntNative>(
        CPointer<Int8>())
    /// Read up to |buffer_size| number of bytes into |buffer|. Reading begins at
    /// the specified byte |data_offset|. Returns the number of bytes read.
    /// size_t(CEF_CALLBACK* get_data)(struct _cef_binary_value_t* self,void* buffer,size_t buffer_size,size_t data_offset);
    public var get_data: CFunc<(self: CPointer<_cef_binary_value_t>, buffer: CPointer<Unit>, buffer_size: UIntNative,
        data_offset: UIntNative) -> UIntNative> = CFunc<(CPointer<_cef_binary_value_t>, CPointer<Unit>, UIntNative,
            UIntNative) -> UIntNative>(CPointer<Int8>())
}

public type cef_binary_value_t = _cef_binary_value_t

/// Structure representing a dictionary value. Can be used on any process and
/// thread.
@C
public struct _cef_dictionary_value_t {
    /// Base structure.
    ///cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    /// Returns true (1) if this object is valid. This object may become invalid
    /// if the underlying data is owned by another object (e.g. list or
    /// dictionary) and that other object is then modified or destroyed. Do not
    /// call any other functions if this function returns false (0).
    ///int(CEF_CALLBACK* is_valid)(struct _cef_dictionary_value_t* self);
    public var is_valid: CFunc<(self: CPointer<_cef_dictionary_value_t>) -> Int32> = CFunc<(CPointer<_cef_dictionary_value_t>) -> Int32>(
        CPointer<Int8>())
    /// Returns true (1) if this object is currently owned by another object.
    /// int(CEF_CALLBACK* is_owned)(struct _cef_dictionary_value_t* self);
    public var is_owned: CFunc<(self: CPointer<_cef_dictionary_value_t>) -> Int32> = CFunc<(CPointer<_cef_dictionary_value_t>) -> Int32>(
        CPointer<Int8>())
    /// Returns true (1) if the values of this object are read-only. Some APIs may
    /// expose read-only objects.
    /// int(CEF_CALLBACK* is_read_only)(struct _cef_dictionary_value_t* self);
    public var is_read_only: CFunc<(self: CPointer<_cef_dictionary_value_t>) -> Int32> = CFunc<(CPointer<_cef_dictionary_value_t>) -> Int32>(
        CPointer<Int8>())
    /// Returns true (1) if this object and |that| object have the same underlying
    /// data. If true (1) modifications to this object will also affect |that|
    /// object and vice-versa.
    /// int(CEF_CALLBACK* is_same)(struct _cef_dictionary_value_t* self, struct _cef_dictionary_value_t* that);
    public var is_same: CFunc<(self: CPointer<_cef_dictionary_value_t>, that: CPointer<_cef_dictionary_value_t>) -> Int32> = CFunc<(CPointer<_cef_dictionary_value_t>,
            CPointer<_cef_dictionary_value_t>) -> Int32>(CPointer<Int8>())
    /// Returns true (1) if this object and |that| object have an equivalent
    /// underlying value but are not necessarily the same object.
    /// int(CEF_CALLBACK* is_equal)(struct _cef_dictionary_value_t* self, struct _cef_dictionary_value_t* that);
    public var is_equal: CFunc<(self: CPointer<_cef_dictionary_value_t>, that: CPointer<_cef_dictionary_value_t>) -> Int32> = CFunc<(CPointer<_cef_dictionary_value_t>,
            CPointer<_cef_dictionary_value_t>) -> Int32>(CPointer<Int8>())
    /// Returns a writable copy of this object. If |exclude_NULL_children| is true
    /// (1) any NULL dictionaries or lists will be excluded from the copy.
    ///struct _cef_dictionary_value_t*(CEF_CALLBACK* copy)(struct _cef_dictionary_value_t* self,int exclude_empty_children);
    public var copy: CFunc<(self: CPointer<_cef_dictionary_value_t>, exclude_empty_children: Int32) -> CPointer<_cef_dictionary_value_t>> = CFunc<(CPointer<_cef_dictionary_value_t>,
            Int32) -> CPointer<_cef_dictionary_value_t>>(CPointer<Int8>())
    /// Returns the number of values.
    /// size_t(CEF_CALLBACK* get_size)(struct _cef_dictionary_value_t* self);
    public var get_size: CFunc<(self: CPointer<_cef_dictionary_value_t>) -> UIntNative> = CFunc<(CPointer<_cef_dictionary_value_t>) -> UIntNative>(
        CPointer<Int8>())
    /// Removes all values. Returns true (1) on success.
    ///int(CEF_CALLBACK* clear)(struct _cef_dictionary_value_t* self);
    public var clear: CFunc<(self: CPointer<_cef_dictionary_value_t>) -> Int32> = CFunc<(CPointer<_cef_dictionary_value_t>) -> Int32>(
        CPointer<Int8>())
    /// Returns true (1) if the current dictionary has a value for the given key.
    ///int(CEF_CALLBACK* has_key)(struct _cef_dictionary_value_t* self,const cef_string_t* key);
    public var has_key: CFunc<(self: CPointer<_cef_dictionary_value_t>, key: CPointer<cef_string_t>) -> Int32> = CFunc<(CPointer<_cef_dictionary_value_t>,
            CPointer<cef_string_t>) -> Int32>(CPointer<Int8>())
    /// Reads all keys for this dictionary into the specified vector.
    /// typedef struct _cef_string_list_t* cef_string_list_t;
    // int(CEF_CALLBACK* get_keys)(struct _cef_dictionary_value_t* self,cef_string_list_t keys);
    public var get_keys: CFunc<(self: CPointer<_cef_dictionary_value_t>, keys: CPointer<cef_string_list_t>) -> Int32> = CFunc<(CPointer<_cef_dictionary_value_t>,
            CPointer<cef_string_list_t>) -> Int32>(CPointer<Int8>())
    /// Removes the value at the specified key. Returns true (1) is the value was
    /// removed successfully.
    /// int(CEF_CALLBACK* remove)(struct _cef_dictionary_value_t* self, const cef_string_t* key);
    public var remove: CFunc<(self: CPointer<_cef_dictionary_value_t>, key: CPointer<cef_string_t>) -> Int32> = CFunc<(CPointer<_cef_dictionary_value_t>,
            CPointer<cef_string_t>) -> Int32>(CPointer<Int8>())
    /// Returns the value type for the specified key.
    /// cef_value_type_t(CEF_CALLBACK* get_type)(struct _cef_dictionary_value_t* self, const cef_string_t* key);
    public var get_type: CPointer<CFunc<(CPointer<_cef_dictionary_value_t>, CPointer<cef_string_t>) -> cef_value_type_t>> = CPointer<CFunc<(CPointer<_cef_dictionary_value_t>,
            CPointer<cef_string_t>) -> cef_value_type_t>>()
    /// Returns the value at the specified key. For simple types the returned
    /// value will copy existing data and modifications to the value will not
    /// modify this object. For complex types (binary, dictionary and list) the
    /// returned value will reference existing data and modifications to the value
    /// will modify this object.
    /// struct _cef_value_t*(CEF_CALLBACK* get_value)(struct _cef_dictionary_value_t* self,const cef_string_t* key);
    public var get_value: CFunc<(self: CPointer<_cef_dictionary_value_t>, key: CPointer<cef_string_t>) -> CPointer<_cef_value_t>> = CFunc<(CPointer<_cef_dictionary_value_t>,
            CPointer<cef_string_t>) -> CPointer<_cef_value_t>>(CPointer<Int8>())
    /// Returns the value at the specified key as type bool.
    /// int(CEF_CALLBACK* get_bool)(struct _cef_dictionary_value_t* self, const cef_string_t* key);
    public var get_bool: CFunc<(self: CPointer<_cef_dictionary_value_t>, key: CPointer<cef_string_t>) -> Int32> = CFunc<(CPointer<_cef_dictionary_value_t>,
            CPointer<cef_string_t>) -> Int32>(CPointer<Int8>())
    /// Returns the value at the specified key as type int.
    /// int(CEF_CALLBACK* get_int)(struct _cef_dictionary_value_t* self, const cef_string_t* key);
    public var get_int: CFunc<(self: CPointer<_cef_dictionary_value_t>, key: CPointer<cef_string_t>) -> Int32> = CFunc<(CPointer<_cef_dictionary_value_t>,
            CPointer<cef_string_t>) -> Int32>(CPointer<Int8>())

    /// Returns the value at the specified key as type double.
    /// double(CEF_CALLBACK* get_double)(struct _cef_dictionary_value_t* self, const cef_string_t* key);
    public var get_double: CFunc<(self: CPointer<_cef_dictionary_value_t>, key: CPointer<cef_string_t>) -> Float64> = CFunc<(CPointer<_cef_dictionary_value_t>,
            CPointer<cef_string_t>) -> Float64>(CPointer<Int8>())

    /// Returns the value at the specified key as type string.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // typedef cef_string_userfree_utf16_t cef_string_userfree_t;
    // typedef cef_string_utf16_t* cef_string_userfree_utf16_t;
    // cef_string_userfree_t(CEF_CALLBACK* get_string)(struct _cef_dictionary_value_t* self, const cef_string_t* key);
    public var get_string: CFunc<(self: CPointer<_cef_dictionary_value_t>, key: CPointer<cef_string_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_dictionary_value_t>,
            CPointer<cef_string_t>) -> cef_string_userfree_t>(CPointer<Int8>())

    /// Returns the value at the specified key as type binary. The returned value
    /// will reference existing data.
    /// struct _cef_binary_value_t*(CEF_CALLBACK* get_binary)(struct _cef_dictionary_value_t* self,const cef_string_t* key);
    public var get_binary: CFunc<(self: CPointer<_cef_dictionary_value_t>, key: CPointer<cef_string_t>) -> CPointer<_cef_binary_value_t>> = CFunc<(CPointer<_cef_dictionary_value_t>,
            CPointer<cef_string_t>) -> CPointer<_cef_binary_value_t>>(CPointer<Int8>())

    /// Returns the value at the specified key as type dictionary. The returned
    /// value will reference existing data and modifications to the value will
    /// modify this object.
    /// struct _cef_dictionary_value_t*(CEF_CALLBACK* get_dictionary)(struct _cef_dictionary_value_t* self, const cef_string_t* key);
    public var get_dictionary: CFunc<(self: CPointer<_cef_dictionary_value_t>, key: CPointer<cef_string_t>) -> CPointer<_cef_dictionary_value_t>> = CFunc<(CPointer<_cef_dictionary_value_t>,
            CPointer<cef_string_t>) -> CPointer<_cef_dictionary_value_t>>(CPointer<Int8>())

    /// Returns the value at the specified key as type list. The returned value
    /// will reference existing data and modifications to the value will modify
    /// this object.
    /// struct _cef_list_value_t*(CEF_CALLBACK* get_list)(struct _cef_dictionary_value_t* self, const cef_string_t* key);
    public var get_list: CFunc<(self: CPointer<_cef_dictionary_value_t>, key: CPointer<cef_string_t>) -> CPointer<_cef_list_value_t>> = CFunc<(CPointer<_cef_dictionary_value_t>,
            CPointer<cef_string_t>) -> CPointer<_cef_list_value_t>>(CPointer<Int8>())

    /// Sets the value at the specified key. Returns true (1) if the value was set
    /// successfully. If |value| represents simple data then the underlying data
    /// will be copied and modifications to |value| will not modify this object.
    /// If |value| represents complex data (binary, dictionary or list) then the
    /// underlying data will be referenced and modifications to |value| will
    /// modify this object.
    ///int(CEF_CALLBACK* set_value)(struct _cef_dictionary_value_t* self, const cef_string_t* key,  struct _cef_value_t* value);
    public var set_value: CFunc<(self: CPointer<_cef_dictionary_value_t>, key: CPointer<cef_string_t>, value: CPointer<_cef_value_t>) -> Int32> = CFunc<(CPointer<_cef_dictionary_value_t>,
            CPointer<cef_string_t>, CPointer<_cef_value_t>) -> Int32>(CPointer<Int8>())

    /// Sets the value at the specified key as type null. Returns true (1) if the
    /// value was set successfully.
    /// int(CEF_CALLBACK* set_null)(struct _cef_dictionary_value_t* self, const cef_string_t* key);
    public var set_null: CFunc<(self: CPointer<_cef_dictionary_value_t>, key: CPointer<cef_string_t>) -> Int32> = CFunc<(CPointer<_cef_dictionary_value_t>,
            CPointer<cef_string_t>) -> Int32>(CPointer<Int8>())

    /// Sets the value at the specified key as type bool. Returns true (1) if the
    /// value was set successfully.
    ///int(CEF_CALLBACK* set_bool)(struct _cef_dictionary_value_t* self, const cef_string_t* key,  int value);
    public var set_bool: CFunc<(self: CPointer<_cef_dictionary_value_t>, key: CPointer<cef_string_t>, value: Int32) -> Int32> = CFunc<(CPointer<_cef_dictionary_value_t>,
            CPointer<cef_string_t>, Int32) -> Int32>(CPointer<Int8>())

    /// Sets the value at the specified key as type int. Returns true (1) if the
    /// value was set successfully.
    /// int(CEF_CALLBACK* set_int)(struct _cef_dictionary_value_t* self,  const cef_string_t* key,  int value);
    public var set_int: CFunc<(self: CPointer<_cef_dictionary_value_t>, key: CPointer<cef_string_t>, value: Int32) -> Int32> = CFunc<(CPointer<_cef_dictionary_value_t>,
            CPointer<cef_string_t>, Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Sets the value at the specified key as type double. Returns true (1) if
    /// the value was set successfully.
    /// int(CEF_CALLBACK* set_double)(struct _cef_dictionary_value_t* self, const cef_string_t* key,  double value);
    public var set_double: CFunc<(self: CPointer<_cef_dictionary_value_t>, key: CPointer<cef_string_t>, value: Float64) -> Int32> = CFunc<(CPointer<_cef_dictionary_value_t>,
            CPointer<cef_string_t>, Float64) -> Int32>(CPointer<Int8>())

    /// Sets the value at the specified key as type string. Returns true (1) if
    /// the value was set successfully.
    ///int(CEF_CALLBACK* set_string)(struct _cef_dictionary_value_t* self,const cef_string_t* key, const cef_string_t* value);
    public var set_string: CFunc<(self: CPointer<_cef_dictionary_value_t>, key: CPointer<cef_string_t>, value: CPointer<cef_string_t>) -> Int32> = CFunc<(CPointer<_cef_dictionary_value_t>,
            CPointer<cef_string_t>, CPointer<cef_string_t>) -> Int32>(CPointer<Int8>())

    /// Sets the value at the specified key as type binary. Returns true (1) if
    /// the value was set successfully. If |value| is currently owned by another
    /// object then the value will be copied and the |value| reference will not
    /// change. Otherwise, ownership will be transferred to this object and the
    /// |value| reference will be invalidated.
    /// int(CEF_CALLBACK* set_binary)(struct _cef_dictionary_value_t* self, const cef_string_t* key,  struct _cef_binary_value_t* value);
    public var set_binary: CFunc<(self: CPointer<_cef_dictionary_value_t>, key: CPointer<cef_string_t>, value: CPointer<_cef_binary_value_t>) -> Int32> = CFunc<(CPointer<_cef_dictionary_value_t>,
            CPointer<cef_string_t>, CPointer<_cef_binary_value_t>) -> Int32>(CPointer<Int8>())

    /// Sets the value at the specified key as type dict. Returns true (1) if the
    /// value was set successfully. If |value| is currently owned by another
    /// object then the value will be copied and the |value| reference will not
    /// change. Otherwise, ownership will be transferred to this object and the
    /// |value| reference will be invalidated.
    /// int(CEF_CALLBACK* set_dictionary)(struct _cef_dictionary_value_t* self,const cef_string_t* key, struct _cef_dictionary_value_t* value);
    public var set_dictionary: CFunc<(self: CPointer<_cef_dictionary_value_t>, key: CPointer<cef_string_t>, value: CPointer<_cef_dictionary_value_t>) -> Int32> = CFunc<(CPointer<_cef_dictionary_value_t>,
            CPointer<cef_string_t>, CPointer<_cef_dictionary_value_t>) -> Int32>(CPointer<Int8>())

    /// Sets the value at the specified key as type list. Returns true (1) if the
    /// value was set successfully. If |value| is currently owned by another
    /// object then the value will be copied and the |value| reference will not
    /// change. Otherwise, ownership will be transferred to this object and the
    /// |value| reference will be invalidated.
    /// int(CEF_CALLBACK* set_list)(struct _cef_dictionary_value_t* self,const cef_string_t* key, struct _cef_list_value_t* value);
    public var set_list: CFunc<(self: CPointer<_cef_dictionary_value_t>, key: CPointer<cef_string_t>, value: CPointer<_cef_list_value_t>) -> Int32> = CFunc<(CPointer<_cef_dictionary_value_t>,
            CPointer<cef_string_t>, CPointer<_cef_list_value_t>) -> Int32>(CPointer<Int8>())
}

public type cef_dictionary_value_t = _cef_dictionary_value_t

/// Structure that wraps other data value types. Complex types (binary,
/// dictionary and list) will be referenced but not owned by this object. Can be
/// used on any process and thread.
@C
public struct _cef_value_t {
    /// Base structure.
    // cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t();

    /// Returns true (1) if the underlying data is valid. This will always be true
    /// (1) for simple types. For complex types (binary, dictionary and list) the
    /// underlying data may become invalid if owned by another object (e.g. list
    /// or dictionary) and that other object is then modified or destroyed. This
    /// value object can be re-used by calling Set*() even if the underlying data
    /// is invalid.
    /// int(CEF_CALLBACK* is_valid)(struct _cef_value_t* self);
    public var is_valid: CFunc<(self: CPointer<_cef_value_t>) -> Int32> = CFunc<(CPointer<_cef_value_t>) -> Int32>(
        CPointer<Int8>())

    /// Returns true (1) if the underlying data is owned by another object.
    /// int(CEF_CALLBACK* is_owned)(struct _cef_value_t* self);
    public var is_owned: CFunc<(self: CPointer<_cef_value_t>) -> Int32> = CFunc<(CPointer<_cef_value_t>) -> Int32>(
        CPointer<Int8>())

    /// Returns true (1) if the underlying data is read-only. Some APIs may expose
    /// read-only objects.
    /// int(CEF_CALLBACK* is_read_only)(struct _cef_value_t* self);
    public var is_read_only: CFunc<(self: CPointer<_cef_value_t>) -> Int32> = CFunc<(CPointer<_cef_value_t>) -> Int32>(
        CPointer<Int8>())

    /// Returns true (1) if this object and |that| object have the same underlying
    /// data. If true (1) modifications to this object will also affect |that|
    /// object and vice-versa.
    /// int(CEF_CALLBACK* is_same)(struct _cef_value_t* self, struct _cef_value_t* that);
    public var is_same: CFunc<(self: CPointer<_cef_value_t>, that: CPointer<_cef_value_t>) -> Int32> = CFunc<(CPointer<_cef_value_t>,
            CPointer<_cef_value_t>) -> Int32>(CPointer<Int8>())

    /// Returns true (1) if this object and |that| object have an equivalent
    /// underlying value but are not necessarily the same object.
    /// int(CEF_CALLBACK* is_equal)(struct _cef_value_t* self,  struct _cef_value_t* that);
    public var is_equal: CFunc<(self: CPointer<_cef_value_t>, that: CPointer<_cef_value_t>) -> Int32> = CFunc<(CPointer<_cef_value_t>,
            CPointer<_cef_value_t>) -> Int32>(CPointer<Int8>())

    /// Returns a copy of this object. The underlying data will also be copied.
    /// struct _cef_value_t*(CEF_CALLBACK* copy)(struct _cef_value_t* self);
    public var copy: CFunc<(self: CPointer<_cef_value_t>) -> CPointer<_cef_value_t>> = CFunc<(CPointer<_cef_value_t>) -> CPointer<_cef_value_t>>(
        CPointer<Int8>())

    /// Returns the underlying value type.
    /// cef_value_type_t(CEF_CALLBACK* get_type)(struct _cef_value_t* self);
    public var get_type: CFunc<(self: CPointer<_cef_value_t>) -> cef_value_type_t> = CFunc<(CPointer<_cef_value_t>) -> cef_value_type_t>(
        CPointer<Int8>())

    /// Returns the underlying value as type bool.
    /// int(CEF_CALLBACK* get_bool)(struct _cef_value_t* self);
    public var get_bool: CFunc<(self: CPointer<_cef_value_t>) -> Int32> = CFunc<(CPointer<_cef_value_t>) -> Int32>(
        CPointer<Int8>())

    /// Returns the underlying value as type int.
    ///int(CEF_CALLBACK* get_int)(struct _cef_value_t* self);
    public var get_int: CFunc<(self: CPointer<_cef_value_t>) -> Int32> = CFunc<(CPointer<_cef_value_t>) -> Int32>(
        CPointer<Int8>())

    /// Returns the underlying value as type double.
    /// double(CEF_CALLBACK* get_double)(struct _cef_value_t* self);
    public var get_double: CFunc<(self: CPointer<_cef_value_t>) -> Float64> = CFunc<(CPointer<_cef_value_t>) -> Float64>(
        CPointer<Int8>())

    /// Returns the underlying value as type string.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // typedef cef_string_userfree_utf16_t cef_string_userfree_t;
    // typedef cef_string_utf16_t* cef_string_userfree_utf16_t;
    // cef_string_userfree_t(CEF_CALLBACK* get_string)(struct _cef_value_t* self);
    public var get_string: CFunc<(self: CPointer<_cef_value_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_value_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())

    /// Returns the underlying value as type binary. The returned reference may
    /// become invalid if the value is owned by another object or if ownership is
    /// transferred to another object in the future. To maintain a reference to
    /// the value after assigning ownership to a dictionary or list pass this
    /// object to the set_value() function instead of passing the returned
    /// reference to set_binary().
    /// struct _cef_binary_value_t*(CEF_CALLBACK* get_binary)(struct _cef_value_t* self);
    public var get_binary: CFunc<(self: CPointer<_cef_value_t>) -> CPointer<_cef_binary_value_t>> = CFunc<(CPointer<_cef_value_t>) -> CPointer<_cef_binary_value_t>>(
        CPointer<Int8>())

    /// Returns the underlying value as type dictionary. The returned reference
    /// may become invalid if the value is owned by another object or if ownership
    /// is transferred to another object in the future. To maintain a reference to
    /// the value after assigning ownership to a dictionary or list pass this
    /// object to the set_value() function instead of passing the returned
    /// reference to set_dictionary().
    /// struct _cef_dictionary_value_t*(CEF_CALLBACK* get_dictionary)(struct _cef_value_t* self);
    public var get_dictionary: CFunc<(self: CPointer<_cef_value_t>) -> CPointer<_cef_dictionary_value_t>> = CFunc<(CPointer<_cef_value_t>) -> CPointer<_cef_dictionary_value_t>>(
        CPointer<Int8>())

    /// Returns the underlying value as type list. The returned reference may
    /// become invalid if the value is owned by another object or if ownership is
    /// transferred to another object in the future. To maintain a reference to
    /// the value after assigning ownership to a dictionary or list pass this
    /// object to the set_value() function instead of passing the returned
    /// reference to set_list().
    /// struct _cef_list_value_t*(CEF_CALLBACK* get_list)(struct _cef_value_t* self);
    public var get_list: CFunc<(self: CPointer<_cef_value_t>) -> CPointer<_cef_list_value_t>> = CFunc<(CPointer<_cef_value_t>) -> CPointer<_cef_list_value_t>>(
        CPointer<Int8>())

    /// Sets the underlying value as type null. Returns true (1) if the value was
    /// set successfully.
    /// int(CEF_CALLBACK* set_null)(struct _cef_value_t* self);
    public var set_null: CFunc<(self: CPointer<_cef_value_t>) -> Int32> = CFunc<(CPointer<_cef_value_t>) -> Int32>(
        CPointer<Int8>())

    /// Sets the underlying value as type bool. Returns true (1) if the value was
    /// set successfully.
    /// int(CEF_CALLBACK* set_bool)(struct _cef_value_t* self, int value);
    public var set_bool: CFunc<(self: CPointer<_cef_value_t>, value: Int32) -> Int32> = CFunc<(CPointer<_cef_value_t>,
            Int32) -> Int32>(CPointer<Int8>())

    /// Sets the underlying value as type int. Returns true (1) if the value was
    /// set successfully.
    /// int(CEF_CALLBACK* set_int)(struct _cef_value_t* self, int value);
    public var set_int: CFunc<(self: CPointer<_cef_value_t>, value: Int32) -> Int32> = CFunc<(CPointer<_cef_value_t>,
            Int32) -> Int32>(CPointer<Int8>())

    /// Sets the underlying value as type double. Returns true (1) if the value
    /// was set successfully.
    ///int(CEF_CALLBACK* set_double)(struct _cef_value_t* self, double value);
    public var set_double: CFunc<(self: CPointer<_cef_value_t>, value: Float64) -> Int32> = CFunc<(CPointer<_cef_value_t>,
            Float64) -> Int32>(CPointer<Int8>())
    ///
    /// Sets the underlying value as type string. Returns true (1) if the value
    /// was set successfully.
    /// int(CEF_CALLBACK* set_string)(struct _cef_value_t* self, const cef_string_t* value);
    public var set_string: CFunc<(self: CPointer<_cef_value_t>, value: cef_string_t) -> Int32> = CFunc<(CPointer<_cef_value_t>,
            cef_string_t) -> Int32>(CPointer<Int8>())
    ///
    /// Sets the underlying value as type binary. Returns true (1) if the value
    /// was set successfully. This object keeps a reference to |value| and
    /// ownership of the underlying data remains unchanged.
    /// int(CEF_CALLBACK* set_binary)(struct _cef_value_t* self, struct _cef_binary_value_t* value);
    public var set_binary: CFunc<(self: CPointer<_cef_value_t>, value: CPointer<_cef_binary_value_t>) -> Int32> = CFunc<(CPointer<_cef_value_t>,
            CPointer<_cef_binary_value_t>) -> Int32>(CPointer<Int8>())

    /// Sets the underlying value as type dict. Returns true (1) if the value was
    /// set successfully. This object keeps a reference to |value| and ownership
    /// of the underlying data remains unchanged.
    /// int(CEF_CALLBACK* set_dictionary)(struct _cef_value_t* self, struct _cef_dictionary_value_t* value);
    public var set_dictionary: CFunc<(self: CPointer<_cef_value_t>, value: CPointer<_cef_dictionary_value_t>) -> Int32> = CFunc<(CPointer<_cef_value_t>,
            CPointer<_cef_dictionary_value_t>) -> Int32>(CPointer<Int8>())

    /// Sets the underlying value as type list. Returns true (1) if the value was
    /// set successfully. This object keeps a reference to |value| and ownership
    /// of the underlying data remains unchanged.
    /// int(CEF_CALLBACK* set_list)(struct _cef_value_t* self, struct _cef_list_value_t* value);
    public var set_list: CFunc<(self: CPointer<_cef_value_t>, value: CPointer<_cef_list_value_t>) -> Int32> = CFunc<(CPointer<_cef_value_t>,
            CPointer<_cef_list_value_t>) -> Int32>(CPointer<Int8>())
}

public type cef_value_t = _cef_value_t

/// Structure representing a list value. Can be used on any process and thread.
@C
public struct _cef_list_value_t {
    /// Base structure.
    ///cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()

    /// Returns true (1) if this object is valid. This object may become invalid
    /// if the underlying data is owned by another object (e.g. list or
    /// dictionary) and that other object is then modified or destroyed. Do not
    /// call any other functions if this function returns false (0).
    /// int(CEF_CALLBACK* is_valid)(struct _cef_list_value_t* self);
    public var is_valid: CFunc<(self: CPointer<_cef_list_value_t>) -> Int32> = CFunc<(CPointer<_cef_list_value_t>) -> Int32>(
        CPointer<Int8>())

    /// Returns true (1) if this object is currently owned by another object.
    /// int(CEF_CALLBACK* is_owned)(struct _cef_list_value_t* self);
    public var is_owned: CFunc<(self: CPointer<_cef_list_value_t>) -> Int32> = CFunc<(CPointer<_cef_list_value_t>) -> Int32>(
        CPointer<Int8>())

    /// Returns true (1) if the values of this object are read-only. Some APIs may
    /// expose read-only objects.
    /// int(CEF_CALLBACK* is_read_only)(struct _cef_list_value_t* self);
    public var is_read_only: CFunc<(self: CPointer<_cef_list_value_t>) -> Int32> = CFunc<(CPointer<_cef_list_value_t>) -> Int32>(
        CPointer<Int8>())

    /// Returns true (1) if this object and |that| object have the same underlying
    /// data. If true (1) modifications to this object will also affect |that|
    /// object and vice-versa.
    /// int(CEF_CALLBACK* is_same)(struct _cef_list_value_t* self, struct _cef_list_value_t* that);
    public var is_same: CFunc<(self: CPointer<_cef_list_value_t>, that: CPointer<_cef_list_value_t>) -> Int32> = CFunc<(CPointer<_cef_list_value_t>,
            CPointer<_cef_list_value_t>) -> Int32>(CPointer<Int8>())

    /// Returns true (1) if this object and |that| object have an equivalent
    /// underlying value but are not necessarily the same object.
    /// int(CEF_CALLBACK* is_equal)(struct _cef_list_value_t* self,  struct _cef_list_value_t* that);
    public var is_equal: CFunc<(self: CPointer<_cef_list_value_t>, that: CPointer<_cef_list_value_t>) -> Int32> = CFunc<(CPointer<_cef_list_value_t>,
            CPointer<_cef_list_value_t>) -> Int32>(CPointer<Int8>())

    /// Returns a writable copy of this object.
    /// struct _cef_list_value_t*(CEF_CALLBACK* copy)(struct _cef_list_value_t* self);
    public var copy: CFunc<(self: CPointer<_cef_list_value_t>) -> CPointer<_cef_list_value_t>> = CFunc<(CPointer<_cef_list_value_t>) -> CPointer<_cef_list_value_t>>(
        CPointer<Int8>())
    ///
    /// Sets the number of values. If the number of values is expanded all new
    /// value slots will default to type null. Returns true (1) on success.
    /// int(CEF_CALLBACK* set_size)(struct _cef_list_value_t* self, size_t size);
    public var set_size: CFunc<(self: CPointer<_cef_list_value_t>, size: UIntNative) -> Int32> = CFunc<(CPointer<_cef_list_value_t>,
            UIntNative) -> Int32>(CPointer<Int8>())

    /// Returns the number of values.
    /// size_t(CEF_CALLBACK* get_size)(struct _cef_list_value_t* self);
    public var get_size: CFunc<(self: CPointer<_cef_list_value_t>) -> UIntNative> = CFunc<(CPointer<_cef_list_value_t>) -> UIntNative>(
        CPointer<Int8>())

    /// Removes all values. Returns true (1) on success.
    /// int(CEF_CALLBACK* clear)(struct _cef_list_value_t* self);
    public var clear: CFunc<(self: CPointer<_cef_list_value_t>) -> Int32> = CFunc<(CPointer<_cef_list_value_t>) -> Int32>(
        CPointer<Int8>())

    /// Removes the value at the specified index.
    /// int(CEF_CALLBACK* remove)(struct _cef_list_value_t* self, size_t index);
    public var remove: CFunc<(self: CPointer<_cef_list_value_t>, index: UIntNative) -> Int32> = CFunc<(CPointer<_cef_list_value_t>,
            UIntNative) -> Int32>(CPointer<Int8>())

    /// Returns the value type at the specified index.
    /// cef_value_type_t(CEF_CALLBACK* get_type)(struct _cef_list_value_t* self,  size_t index);
    public var get_type: CFunc<(self: CPointer<_cef_list_value_t>, index: UIntNative) -> cef_value_type_t> = CFunc<(CPointer<_cef_list_value_t>,
            UIntNative) -> cef_value_type_t>(CPointer<Int8>())

    /// Returns the value at the specified index. For simple types the returned
    /// value will copy existing data and modifications to the value will not
    /// modify this object. For complex types (binary, dictionary and list) the
    /// returned value will reference existing data and modifications to the value
    /// will modify this object.
    /// struct _cef_value_t*(CEF_CALLBACK* get_value)(struct _cef_list_value_t* self, size_t index);
    public var get_value: CFunc<(self: CPointer<_cef_list_value_t>, index: UIntNative) -> CPointer<_cef_value_t>> = CFunc<(CPointer<_cef_list_value_t>,
            UIntNative) -> CPointer<_cef_value_t>>(CPointer<Int8>())

    /// Returns the value at the specified index as type bool.
    /// int(CEF_CALLBACK* get_bool)(struct _cef_list_value_t* self, size_t index);
    public var get_bool: CFunc<(self: CPointer<_cef_list_value_t>, index: UIntNative) -> Int32> = CFunc<(CPointer<_cef_list_value_t>,
            UIntNative) -> Int32>(CPointer<Int8>())

    /// Returns the value at the specified index as type int.
    /// int(CEF_CALLBACK* get_int)(struct _cef_list_value_t* self, size_t index);
    public var get_int: CFunc<(self: CPointer<_cef_list_value_t>, index: UIntNative) -> Int32> = CFunc<(CPointer<_cef_list_value_t>,
            UIntNative) -> Int32>(CPointer<Int8>())

    /// Returns the value at the specified index as type double.
    /// double(CEF_CALLBACK* get_double)(struct _cef_list_value_t* self, size_t index);
    public var get_double: CFunc<(self: CPointer<_cef_list_value_t>, index: UIntNative) -> Float64> = CFunc<(CPointer<_cef_list_value_t>,
            UIntNative) -> Float64>(CPointer<Int8>())

    /// Returns the value at the specified index as type string.
    // The resulting string must be freed by calling cef_string_userfree_free().
    // typedef cef_string_userfree_utf16_t cef_string_userfree_t;
    // typedef cef_string_utf16_t* cef_string_userfree_utf16_t;
    // cef_string_userfree_t(CEF_CALLBACK* get_string)(struct _cef_list_value_t* self, size_t index);
    public var get_string: CFunc<(self: CPointer<_cef_list_value_t>, index: UIntNative) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_list_value_t>,
            UIntNative) -> cef_string_userfree_t>(CPointer<Int8>())

    /// Returns the value at the specified index as type binary. The returned
    /// value will reference existing data.
    /// struct _cef_binary_value_t*(CEF_CALLBACK* get_binary)(struct _cef_list_value_t* self, size_t index);
    public var get_binary: CFunc<(self: CPointer<_cef_list_value_t>, index: UIntNative) -> CPointer<_cef_binary_value_t>> = CFunc<(CPointer<_cef_list_value_t>,
            UIntNative) -> CPointer<_cef_binary_value_t>>(CPointer<Int8>())

    /// Returns the value at the specified index as type dictionary. The returned
    /// value will reference existing data and modifications to the value will
    /// modify this object.
    /// struct _cef_dictionary_value_t*(CEF_CALLBACK* get_dictionary)(struct _cef_list_value_t* self, size_t index);
    public var get_dictionary: CFunc<(self: CPointer<_cef_list_value_t>, index: UIntNative) -> CPointer<_cef_dictionary_value_t>> = CFunc<(CPointer<_cef_list_value_t>,
            UIntNative) -> CPointer<_cef_dictionary_value_t>>(CPointer<Int8>())

    /// Returns the value at the specified index as type list. The returned value
    /// will reference existing data and modifications to the value will modify
    /// this object.
    /// struct _cef_list_value_t*(CEF_CALLBACK* get_list)(struct _cef_list_value_t* self, size_t index);
    public var get_list: CFunc<(self: CPointer<_cef_list_value_t>, index: UIntNative) -> CPointer<_cef_list_value_t>> = CFunc<(CPointer<_cef_list_value_t>,
            UIntNative) -> CPointer<_cef_list_value_t>>(CPointer<Int8>())

    /// Sets the value at the specified index. Returns true (1) if the value was
    /// set successfully. If |value| represents simple data then the underlying
    /// data will be copied and modifications to |value| will not modify this
    /// object. If |value| represents complex data (binary, dictionary or list)
    /// then the underlying data will be referenced and modifications to |value|
    /// will modify this object.
    /// int(CEF_CALLBACK* set_value)(struct _cef_list_value_t* self, size_t index,  struct _cef_value_t* value);
    public var set_value: CFunc<(self: CPointer<_cef_list_value_t>, index: UIntNative, value: CPointer<_cef_value_t>) -> Int32> = CFunc<(CPointer<_cef_list_value_t>,
            UIntNative, CPointer<_cef_value_t>) -> Int32>(CPointer<Int8>())

    /// Sets the value at the specified index as type null. Returns true (1) if
    /// the value was set successfully.
    ///int(CEF_CALLBACK* set_null)(struct _cef_list_value_t* self, size_t index);
    public var set_null: CFunc<(self: CPointer<_cef_list_value_t>, index: UIntNative) -> Int32> = CFunc<(CPointer<_cef_list_value_t>,
            UIntNative) -> Int32>(CPointer<Int8>())

    /// Sets the value at the specified index as type bool. Returns true (1) if
    /// the value was set successfully.
    /// int(CEF_CALLBACK* set_bool)(struct _cef_list_value_t* self,  size_t index,  int value);
    public var set_bool: CFunc<(self: CPointer<_cef_list_value_t>, index: UIntNative, value: Int32) -> Int32> = CFunc<(CPointer<_cef_list_value_t>,
            UIntNative, Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Sets the value at the specified index as type int. Returns true (1) if the
    /// value was set successfully.
    /// int(CEF_CALLBACK* set_int)(struct _cef_list_value_t* self, size_t index, int value);
    public var set_int: CFunc<(self: CPointer<_cef_list_value_t>, index: UIntNative, value: Int32) -> Int32> = CFunc<(CPointer<_cef_list_value_t>,
            UIntNative, Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Sets the value at the specified index as type double. Returns true (1) if
    /// the value was set successfully.
    /// int(CEF_CALLBACK* set_double)(struct _cef_list_value_t* self,  size_t index, double value);
    public var set_double: CFunc<(self: CPointer<_cef_list_value_t>, index: UIntNative, value: Float64) -> Int32> = CFunc<(CPointer<_cef_list_value_t>,
            UIntNative, Float64) -> Int32>(CPointer<Int8>())

    /// Sets the value at the specified index as type string. Returns true (1) if
    /// the value was set successfully.
    /// int(CEF_CALLBACK* set_string)(struct _cef_list_value_t* self, size_t index, const cef_string_t* value);
    public var set_string: CFunc<(self: CPointer<_cef_list_value_t>, index: UIntNative, value: cef_string_t) -> Int32> = CFunc<(CPointer<_cef_list_value_t>,
            UIntNative, cef_string_t) -> Int32>(CPointer<Int8>())

    /// Sets the value at the specified index as type binary. Returns true (1) if
    /// the value was set successfully. If |value| is currently owned by another
    /// object then the value will be copied and the |value| reference will not
    /// change. Otherwise, ownership will be transferred to this object and the
    /// |value| reference will be invalidated.
    /// int(CEF_CALLBACK* set_binary)(struct _cef_list_value_t* self, size_t index, struct _cef_binary_value_t* value);
    public var set_binary: CFunc<(self: CPointer<_cef_list_value_t>, index: UIntNative, value: CPointer<_cef_binary_value_t>) -> Int32> = CFunc<(CPointer<_cef_list_value_t>,
            UIntNative, CPointer<_cef_binary_value_t>) -> Int32>(CPointer<Int8>())

    /// Sets the value at the specified index as type dict. Returns true (1) if
    /// the value was set successfully. If |value| is currently owned by another
    /// object then the value will be copied and the |value| reference will not
    /// change. Otherwise, ownership will be transferred to this object and the
    /// |value| reference will be invalidated.
    /// int(CEF_CALLBACK* set_dictionary)(struct _cef_list_value_t* self, size_t index, struct _cef_dictionary_value_t* value);
    public var set_dictionary: CFunc<(self: CPointer<_cef_list_value_t>, index: UIntNative, value: CPointer<_cef_dictionary_value_t>) -> Int32> = CFunc<(CPointer<_cef_list_value_t>,
            UIntNative, CPointer<_cef_dictionary_value_t>) -> Int32>(CPointer<Int8>())
    ///
    /// Sets the value at the specified index as type list. Returns true (1) if
    /// the value was set successfully. If |value| is currently owned by another
    /// object then the value will be copied and the |value| reference will not
    /// change. Otherwise, ownership will be transferred to this object and the
    /// |value| reference will be invalidated.
    /// int(CEF_CALLBACK* set_list)(struct _cef_list_value_t* self, size_t index, struct _cef_list_value_t* value);
    public var set_list: CFunc<(self: CPointer<_cef_list_value_t>, index: UIntNative, value: CPointer<_cef_list_value_t>) -> Int32> = CFunc<(CPointer<_cef_list_value_t>,
            UIntNative, CPointer<_cef_list_value_t>) -> Int32>(CPointer<Int8>())
}

public type cef_list_value_t = _cef_list_value_t
