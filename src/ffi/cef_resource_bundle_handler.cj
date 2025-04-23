package cef.ffi

/// Structure used to implement a custom resource bundle structure. See
/// CefSettings for additional options related to resource bundle loading. The
/// functions of this structure may be called on multiple threads.
@C
public struct _cef_resource_bundle_handler_t {
    /// Base structure.
    //cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    /// Called to retrieve a localized translation for the specified |string_id|.
    /// To provide the translation set |string| to the translation string and
    /// return true (1). To use the default translation return false (0). Include
    /// cef_pack_strings.h for a listing of valid string ID values.
    /// int(CEF_CALLBACK* get_localized_string)(struct _cef_resource_bundle_handler_t* self,int string_id,cef_string_t* string);
    public var get_localized_string: CFunc<(self: CPointer<_cef_resource_bundle_handler_t>, string_id: Int32, string: CPointer<cef_string_t>) -> Int32> = CFunc<(CPointer<_cef_resource_bundle_handler_t>,
            Int32, CPointer<cef_string_t>) -> Int32>(CPointer<Int8>())
    /// Called to retrieve data for the specified scale independent |resource_id|.
    /// To provide the resource data set |data| and |data_size| to the data
    /// pointer and size respectively and return true (1). To use the default
    /// resource data return false (0). The resource data will not be copied and
    /// must remain resident in memory. Include cef_pack_resources.h for a listing
    /// of valid resource ID values.
    ///int(CEF_CALLBACK* get_data_resource)(struct _cef_resource_bundle_handler_t* self,int resource_id,void** data,size_t* data_size);
    public var get_data_resource: CFunc<(self: CPointer<_cef_resource_bundle_handler_t>, resource_id: Int32, data: CPointer<CPointer<Unit>>,
        data_size: CPointer<UIntNative>) -> Int32> = CFunc<(CPointer<_cef_resource_bundle_handler_t>, Int32, CPointer<CPointer<Unit>>,
            CPointer<UIntNative>) -> Int32>(CPointer<Int8>())
    /// Called to retrieve data for the specified |resource_id| nearest the scale
    /// factor |scale_factor|. To provide the resource data set |data| and
    /// |data_size| to the data pointer and size respectively and return true (1).
    /// To use the default resource data return false (0). The resource data will
    /// not be copied and must remain resident in memory. Include
    /// cef_pack_resources.h for a listing of valid resource ID values.
    /// int(CEF_CALLBACK* get_data_resource_for_scale)(struct _cef_resource_bundle_handler_t* self,int resource_id,cef_scale_factor_t scale_factor,void** data,size_t* data_size);
    public var get_data_resource_for_scale: CFunc<(self: CPointer<_cef_resource_bundle_handler_t>, resource_id: Int32,
        scale_factor: cef_scale_factor_t, data: CPointer<CPointer<Unit>>, data_size: CPointer<UIntNative>) -> Int32> = CFunc<(CPointer<_cef_resource_bundle_handler_t>,
            Int32, cef_scale_factor_t, CPointer<CPointer<Unit>>, CPointer<UIntNative>) -> Int32>(CPointer<Int8>())
}

public type cef_resource_bundle_handler_t = _cef_resource_bundle_handler_t
