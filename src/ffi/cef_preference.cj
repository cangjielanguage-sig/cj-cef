package cef.ffi
/// Structure that manages custom preference registrations.
@C
public struct _cef_preference_registrar_t {
    /// Base structure.
    ///cef_base_scoped_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    /// Register a preference with the specified |name| and |default_value|. To
    /// avoid conflicts with built-in preferences the |name| value should contain
    /// an application-specific prefix followed by a period (e.g. "myapp.value").
    /// The contents of |default_value| will be copied. The data type for the
    /// preference will be inferred from |default_value|'s type and cannot be
    /// changed after registration. Returns true (1) on success. Returns false (0)
    /// if |name| is already registered or if |default_value| has an invalid type.
    /// This function must be called from within the scope of the
    /// cef_browser_process_handler_t::OnRegisterCustomPreferences callback.
    /// int(CEF_CALLBACK* add_preference)(struct _cef_preference_registrar_t* self,const cef_string_t* name,struct _cef_value_t* default_value);
    public var add_preference: CFunc<(self: CPointer<_cef_preference_registrar_t>, name: CPointer<cef_string_t>,
        default_value: CPointer<_cef_value_t>) -> Int32> = CFunc<(CPointer<_cef_preference_registrar_t>, CPointer<cef_string_t>,
            CPointer<_cef_value_t>) -> Int32>(CPointer<Int8>())
}

type cef_preference_registrar_t = _cef_preference_registrar_t

/// Manage access to preferences. Many built-in preferences are registered by
/// Chromium. Custom preferences can be registered in
/// cef_browser_process_handler_t::OnRegisterCustomPreferences.
@C
public struct _cef_preference_manager_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()

    ///
    /// Returns true (1) if a preference with the specified |name| exists. This
    /// function must be called on the browser process UI thread.
    /// int(CEF_CALLBACK* has_preference)(struct _cef_preference_manager_t* self, const cef_string_t* name);
    public var has_preference: CFunc<(self: CPointer<_cef_preference_manager_t>, name: CPointer<cef_string_t>) -> Int32> = CFunc<(CPointer<_cef_preference_manager_t>,
            CPointer<cef_string_t>) -> Int32>(CPointer<Int8>())
    ///
    /// Returns the value for the preference with the specified |name|. Returns
    /// NULL if the preference does not exist. The returned object contains a copy
    /// of the underlying preference value and modifications to the returned
    /// object will not modify the underlying preference value. This function must
    /// be called on the browser process UI thread.
    ///struct _cef_value_t*(CEF_CALLBACK* get_preference)(struct _cef_preference_manager_t* self,const cef_string_t* name);
    public var get_preference: CFunc<(self: CPointer<_cef_preference_manager_t>, name: CPointer<cef_string_t>) -> CPointer<_cef_value_t>> = CFunc<(CPointer<_cef_preference_manager_t>,
            CPointer<cef_string_t>) -> CPointer<_cef_value_t>>(CPointer<Int8>())
    ///
    /// Returns all preferences as a dictionary. If |include_defaults| is true (1)
    /// then preferences currently at their default value will be included. The
    /// returned object contains a copy of the underlying preference values and
    /// modifications to the returned object will not modify the underlying
    /// preference values. This function must be called on the browser process UI
    /// thread.
    ///struct _cef_dictionary_value_t*(CEF_CALLBACK* get_all_preferences)(struct _cef_preference_manager_t* self,int include_defaults);
    public var get_all_preferences: CFunc<(self: CPointer<_cef_preference_manager_t>, include_defaults: Int32) -> CPointer<cef_dictionary_value_t>> = CFunc<(CPointer<_cef_preference_manager_t>,
            Int32) -> CPointer<cef_dictionary_value_t>>(CPointer<Int8>())
    ///
    /// Returns true (1) if the preference with the specified |name| can be
    /// modified using SetPreference. As one example preferences set via the
    /// command-line usually cannot be modified. This function must be called on
    /// the browser process UI thread.
    ///int(CEF_CALLBACK* can_set_preference)(struct _cef_preference_manager_t* self, const cef_string_t* name);
    public var can_set_preference: CFunc<(self: CPointer<_cef_preference_manager_t>, name: CPointer<cef_string_t>) -> Int32> = CFunc<(CPointer<_cef_preference_manager_t>,
            CPointer<cef_string_t>) -> Int32>(CPointer<Int8>())
    ///
    /// Set the |value| associated with preference |name|. Returns true (1) if the
    /// value is set successfully and false (0) otherwise. If |value| is NULL the
    /// preference will be restored to its default value. If setting the
    /// preference fails then |error| will be populated with a detailed
    /// description of the problem. This function must be called on the browser
    /// process UI thread.
    ///int(CEF_CALLBACK* set_preference)(struct _cef_preference_manager_t* self,const cef_string_t* name,struct _cef_value_t* value, cef_string_t* error);
    public var set_preference: CFunc<(self: CPointer<_cef_preference_manager_t>, name: CPointer<cef_string_t>, value: CPointer<_cef_value_t>,
        error: CPointer<cef_string_t>) -> Int32> = CFunc<(CPointer<_cef_preference_manager_t>, CPointer<cef_string_t>,
            CPointer<_cef_value_t>, CPointer<cef_string_t>) -> Int32>(CPointer<Int8>())
}

public type cef_preference_manager_t = _cef_preference_manager_t

///
/// Returns the global preference manager object.
///
// CEF_EXPORT cef_preference_manager_t* cef_preference_manager_get_global(void);
