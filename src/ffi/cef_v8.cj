package cef.ffi

/// Structure representing a V8 context handle. V8 handles can only be accessed
/// from the thread on which they are created. Valid threads for creating a V8
/// handle include the render process main thread (TID_RENDERER) and WebWorker
/// threads. A task runner for posting tasks on the associated thread can be
/// retrieved via the cef_v8context_t::get_task_runner() function.
@C
public struct _cef_v8context_t {
    /// Base structure.
    // cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()

    /// Returns the task runner associated with this context. V8 handles can only
    /// be accessed from the thread on which they are created. This function can
    /// be called on any render process thread.
    ///struct _cef_task_runner_t*(CEF_CALLBACK* get_task_runner)(struct _cef_v8context_t* self);
    public var get_task_runner: CFunc<(self: CPointer<_cef_task_runner_t>) -> CPointer<_cef_task_runner_t>> = CFunc<(self: CPointer<_cef_task_runner_t>) -> CPointer<_cef_task_runner_t>>(
        CPointer<Int8>())
    /// Returns true (1) if the underlying handle is valid and it can be accessed
    /// on the current thread. Do not call any other functions if this function
    /// returns false (0).
    /// int(CEF_CALLBACK* is_valid)(struct _cef_v8context_t* self);
    public var is_valid: CFunc<(self: CPointer<_cef_v8context_t>) -> Int> = CFunc<(self: CPointer<_cef_v8context_t>) -> Int>(
        CPointer<Int8>())

    /// Returns the browser for this context. This function will return an NULL
    /// reference for WebWorker contexts.
    /// struct _cef_browser_t*(CEF_CALLBACK* get_browser)(struct _cef_v8context_t* self);
    public var get_browser: CFunc<(self: CPointer<_cef_v8context_t>) -> CPointer<_cef_browser_t>> = CFunc<(self: CPointer<_cef_v8context_t>) -> CPointer<_cef_browser_t>>(
        CPointer<Int8>())

    /// Returns the frame for this context. This function will return an NULL
    /// reference for WebWorker contexts.
    /// struct _cef_frame_t*(CEF_CALLBACK* get_frame)(struct _cef_v8context_t* self);
    public var get_frame: CFunc<(self: CPointer<_cef_v8context_t>) -> CPointer<_cef_frame_t>> = CFunc<(CPointer<_cef_v8context_t>) -> CPointer<_cef_frame_t>>(
        CPointer<Int8>())

    /// Returns the global object for this context. The context must be entered
    /// before calling this function.
    /// struct _cef_v8value_t*(CEF_CALLBACK* get_global)(struct _cef_v8context_t* self);
    public var get_global: CFunc<(self: CPointer<_cef_v8context_t>) -> CPointer<_cef_v8value_t>> = CFunc<(CPointer<_cef_v8context_t>) -> CPointer<_cef_v8value_t>>(
        CPointer<Int8>())
    ///
    /// Enter this context. A context must be explicitly entered before creating a
    /// V8 Object, Array, Function or Date asynchronously. exit() must be called
    /// the same number of times as enter() before releasing this context. V8
    /// objects belong to the context in which they are created. Returns true (1)
    /// if the scope was entered successfully.
    /// int(CEF_CALLBACK* enter)(struct _cef_v8context_t* self);
    public var enter: CFunc<(self: CPointer<_cef_v8context_t>) -> Int> = CFunc<(CPointer<_cef_v8context_t>) -> Int>(
        CPointer<Int8>())
    ///
    /// Exit this context. Call this function only after calling enter(). Returns
    /// true (1) if the scope was exited successfully.
    /// int(CEF_CALLBACK* exit)(struct _cef_v8context_t* self);
    public var exit: CFunc<(self: CPointer<_cef_v8context_t>) -> Int> = CFunc<(CPointer<_cef_v8context_t>) -> Int>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if this object is pointing to the same handle as |that|
    /// object.
    /// int(CEF_CALLBACK* is_same)(struct _cef_v8context_t* self, struct _cef_v8context_t* that);
    public var is_same: CFunc<(self: CPointer<_cef_v8context_t>, that: CPointer<_cef_v8context_t>) -> Int> = CFunc<(CPointer<_cef_v8context_t>,
            CPointer<_cef_v8context_t>) -> Int>(CPointer<Int8>())
    ///
    /// Execute a string of JavaScript code in this V8 context. The |script_url|
    /// parameter is the URL where the script in question can be found, if any.
    /// The |start_line| parameter is the base line number to use for error
    /// reporting. On success |retval| will be set to the return value, if any,
    /// and the function will return true (1). On failure |exception| will be set
    /// to the exception, if any, and the function will return false (0).
    ///
    //   int(CEF_CALLBACK* eval)(struct _cef_v8context_t* self,
    //                           const cef_string_t* code,
    //                           const cef_string_t* script_url,
    //                           int start_line,
    //                           struct _cef_v8value_t** retval,
    //                           struct _cef_v8exception_t** exception);
    public var eval: CFunc<(self: CPointer<_cef_v8context_t>, code: CPointer<cef_string_t>, script_url: CPointer<cef_string_t>,
        start_line: Int, retval: CPointer<CPointer<_cef_v8value_t>>, exception: CPointer<CPointer<_cef_v8exception_t>>) -> Int> = CFunc<(CPointer<_cef_v8context_t>,
            CPointer<cef_string_t>, CPointer<cef_string_t>, Int, CPointer<CPointer<_cef_v8value_t>>, CPointer<CPointer<_cef_v8exception_t>>) -> Int>(
        CPointer<Int8>())
}

public type cef_v8context_t = _cef_v8context_t

/// Structure representing a V8 value handle. V8 handles can only be accessed
/// from the thread on which they are created. Valid threads for creating a V8
/// handle include the render process main thread (TID_RENDERER) and WebWorker
/// threads. A task runner for posting tasks on the associated thread can be
/// retrieved via the cef_v8context_t::get_task_runner() function.
@C
public struct _cef_v8value_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Returns true (1) if the underlying handle is valid and it can be accessed
    /// on the current thread. Do not call any other functions if this function
    /// returns false (0).
    /// int(CEF_CALLBACK* is_valid)(struct _cef_v8value_t* self);
    public var is_valid: CFunc<(self: CPointer<_cef_v8value_t>) -> Int32> = CFunc<(CPointer<_cef_v8value_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// True if the value type is undefined.
    /// int(CEF_CALLBACK* is_undefined)(struct _cef_v8value_t* self);
    public var is_undefined: CFunc<(self: CPointer<_cef_v8value_t>) -> Int32> = CFunc<(CPointer<_cef_v8value_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// True if the value type is null.
    /// int(CEF_CALLBACK* is_null)(struct _cef_v8value_t* self);
    public var is_null: CFunc<(self: CPointer<_cef_v8value_t>) -> Int32> = CFunc<(CPointer<_cef_v8value_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// True if the value type is bool.
    ///int(CEF_CALLBACK* is_bool)(struct _cef_v8value_t* self);
    public var is_bool: CFunc<(self: CPointer<_cef_v8value_t>) -> Int32> = CFunc<(CPointer<_cef_v8value_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// True if the value type is int.
    /// int(CEF_CALLBACK* is_int)(struct _cef_v8value_t* self);
    public var is_int: CFunc<(self: CPointer<_cef_v8value_t>) -> Int32> = CFunc<(CPointer<_cef_v8value_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// True if the value type is unsigned int.
    /// int(CEF_CALLBACK* is_uint)(struct _cef_v8value_t* self);
    public var is_uint: CFunc<(self: CPointer<_cef_v8value_t>) -> Int32> = CFunc<(CPointer<_cef_v8value_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// True if the value type is double.
    /// int(CEF_CALLBACK* is_double)(struct _cef_v8value_t* self);
    public var is_double: CFunc<(self: CPointer<_cef_v8value_t>) -> Int32> = CFunc<(CPointer<_cef_v8value_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// True if the value type is Date.
    ///  int(CEF_CALLBACK* is_date)(struct _cef_v8value_t* self);
    public var is_date: CFunc<(self: CPointer<_cef_v8value_t>) -> Int32> = CFunc<(CPointer<_cef_v8value_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// True if the value type is string.
    /// int(CEF_CALLBACK* is_string)(struct _cef_v8value_t* self);
    public var is_string: CFunc<(self: CPointer<_cef_v8value_t>) -> Int32> = CFunc<(CPointer<_cef_v8value_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// True if the value type is object.
    /// int(CEF_CALLBACK* is_object)(struct _cef_v8value_t* self);
    public var is_object: CFunc<(self: CPointer<_cef_v8value_t>) -> Int32> = CFunc<(CPointer<_cef_v8value_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// True if the value type is array.
    /// int(CEF_CALLBACK* is_array)(struct _cef_v8value_t* self);
    public var is_array: CFunc<(self: CPointer<_cef_v8value_t>) -> Int32> = CFunc<(CPointer<_cef_v8value_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// True if the value type is an ArrayBuffer.
    ///int(CEF_CALLBACK* is_array_buffer)(struct _cef_v8value_t* self);
    public var is_array_buffer: CFunc<(self: CPointer<_cef_v8value_t>) -> Int32> = CFunc<(CPointer<_cef_v8value_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// True if the value type is function.
    /// int(CEF_CALLBACK* is_function)(struct _cef_v8value_t* self);
    public var is_function: CFunc<(self: CPointer<_cef_v8value_t>) -> Int32> = CFunc<(CPointer<_cef_v8value_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// True if the value type is a Promise.
    /// int(CEF_CALLBACK* is_promise)(struct _cef_v8value_t* self);
    public var is_promise: CFunc<(self: CPointer<_cef_v8value_t>) -> Int32> = CFunc<(CPointer<_cef_v8value_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if this object is pointing to the same handle as |that|
    /// object.
    /// int(CEF_CALLBACK* is_same)(struct _cef_v8value_t* self, struct _cef_v8value_t* that);
    public var is_same: CFunc<(self: CPointer<_cef_v8value_t>, that: CPointer<_cef_v8value_t>) -> Int32> = CFunc<(CPointer<_cef_v8value_t>,
            CPointer<_cef_v8value_t>) -> Int32>(CPointer<Int8>())
    ///
    /// Return a bool value.
    /// int(CEF_CALLBACK* get_bool_value)(struct _cef_v8value_t* self);
    public var get_bool_value: CFunc<(self: CPointer<_cef_v8value_t>) -> Int32> = CFunc<(CPointer<_cef_v8value_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Return an int value.
    /// int32_t(CEF_CALLBACK* get_int_value)(struct _cef_v8value_t* self);
    public var get_int_value: CFunc<(self: CPointer<_cef_v8value_t>) -> Int32> = CFunc<(CPointer<_cef_v8value_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Return an unsigned int value.
    ///  uint32_t(CEF_CALLBACK* get_uint_value)(struct _cef_v8value_t* self);
    public var get_uint_value: CFunc<(self: CPointer<_cef_v8value_t>) -> UInt32> = CFunc<(CPointer<_cef_v8value_t>) -> UInt32>(
        CPointer<Int8>())
    ///
    /// Return a double value.
    /// double(CEF_CALLBACK* get_double_value)(struct _cef_v8value_t* self);
    public var get_double_value: CFunc<(self: CPointer<_cef_v8value_t>) -> Float64> = CFunc<(CPointer<_cef_v8value_t>) -> Float64>(
        CPointer<Int8>())
    ///
    /// Return a Date value.
    /// cef_basetime_t(CEF_CALLBACK* get_date_value)(struct _cef_v8value_t* self);
    public var get_date_value: CFunc<(self: CPointer<_cef_v8value_t>) -> cef_basetime_t> = CFunc<(CPointer<_cef_v8value_t>) -> cef_basetime_t>(
        CPointer<Int8>())
    ///
    /// Return a string value.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_string_value)(struct _cef_v8value_t* self);
    public var get_string_value: CFunc<(self: CPointer<_cef_v8value_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_v8value_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if this is a user created object.
    /// int(CEF_CALLBACK* is_user_created)(struct _cef_v8value_t* self);
    public var is_user_created: CFunc<(self: CPointer<_cef_v8value_t>) -> Int32> = CFunc<(CPointer<_cef_v8value_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if the last function call resulted in an exception. This
    /// attribute exists only in the scope of the current CEF value object.
    /// int(CEF_CALLBACK* has_exception)(struct _cef_v8value_t* self);
    public var has_exception: CFunc<(self: CPointer<_cef_v8value_t>) -> Int32> = CFunc<(CPointer<_cef_v8value_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns the exception resulting from the last function call. This
    /// attribute exists only in the scope of the current CEF value object.
    /// struct _cef_v8exception_t*(CEF_CALLBACK* get_exception)(struct _cef_v8value_t* self);
    public var get_exception: CFunc<(self: CPointer<_cef_v8value_t>) -> CPointer<_cef_v8exception_t>> = CFunc<(CPointer<_cef_v8value_t>) -> CPointer<_cef_v8exception_t>>(
        CPointer<Int8>())
    ///
    /// Clears the last exception and returns true (1) on success.
    /// int(CEF_CALLBACK* clear_exception)(struct _cef_v8value_t* self);
    public var clear_exception: CFunc<(self: CPointer<_cef_v8value_t>) -> Int32> = CFunc<(CPointer<_cef_v8value_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if this object will re-throw future exceptions. This
    /// attribute exists only in the scope of the current CEF value object.
    /// int(CEF_CALLBACK* will_rethrow_exceptions)(struct _cef_v8value_t* self);
    public var will_rethrow_exceptions: CFunc<(self: CPointer<_cef_v8value_t>) -> Int32> = CFunc<(CPointer<_cef_v8value_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Set whether this object will re-throw future exceptions. By default
    /// exceptions are not re-thrown. If a exception is re-thrown the current
    /// context should not be accessed again until after the exception has been
    /// caught and not re-thrown. Returns true (1) on success. This attribute
    /// exists only in the scope of the current CEF value object.
    /// int(CEF_CALLBACK* set_rethrow_exceptions)(struct _cef_v8value_t* self, int rethrow);
    public var set_rethrow_exceptions: CFunc<(self: CPointer<_cef_v8value_t>, rethrow: Int32) -> Int32> = CFunc<(CPointer<_cef_v8value_t>,
            Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Returns true (1) if the object has a value with the specified identifier.
    ///  int(CEF_CALLBACK* has_value_bykey)(struct _cef_v8value_t* self, const cef_string_t* key);
    public var has_value_bykey: CFunc<(self: CPointer<_cef_v8value_t>, key: cef_string_t) -> Int32> = CFunc<(CPointer<_cef_v8value_t>,
            cef_string_t) -> Int32>(CPointer<Int8>())
    ///
    /// Returns true (1) if the object has a value with the specified identifier.
    /// int(CEF_CALLBACK* has_value_byindex)(struct _cef_v8value_t* self, int index);
    public var has_value_byindex: CFunc<(self: CPointer<_cef_v8value_t>, index: Int32) -> Int32> = CFunc<(CPointer<_cef_v8value_t>,
            Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Deletes the value with the specified identifier and returns true (1) on
    /// success. Returns false (0) if this function is called incorrectly or an
    /// exception is thrown. For read-only and don't-delete values this function
    /// will return true (1) even though deletion failed.
    /// int(CEF_CALLBACK* delete_value_bykey)(struct _cef_v8value_t* self, const cef_string_t* key);
    public var delete_value_bykey: CFunc<(self: CPointer<_cef_v8value_t>, key: cef_string_t) -> Int32> = CFunc<(CPointer<_cef_v8value_t>,
            cef_string_t) -> Int32>(CPointer<Int8>())
    ///
    /// Deletes the value with the specified identifier and returns true (1) on
    /// success. Returns false (0) if this function is called incorrectly,
    /// deletion fails or an exception is thrown. For read-only and don't-delete
    /// values this function will return true (1) even though deletion failed.
    /// int(CEF_CALLBACK* delete_value_byindex)(struct _cef_v8value_t* self, int index);
    public var delete_value_byindex: CFunc<(self: CPointer<_cef_v8value_t>, index: Int32) -> Int32> = CFunc<(CPointer<_cef_v8value_t>,
            Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Returns the value with the specified identifier on success. Returns NULL
    /// if this function is called incorrectly or an exception is thrown.
    ///
    //   struct _cef_v8value_t*(CEF_CALLBACK* get_value_bykey)(
    //       struct _cef_v8value_t* self,
    //       const cef_string_t* key);
    public var get_value_bykey: CFunc<(self: CPointer<_cef_v8value_t>, key: cef_string_t) -> CPointer<_cef_v8value_t>> = CFunc<(CPointer<_cef_v8value_t>,
            cef_string_t) -> CPointer<_cef_v8value_t>>(CPointer<Int8>())
    ///
    /// Returns the value with the specified identifier on success. Returns NULL
    /// if this function is called incorrectly or an exception is thrown.
    /// struct _cef_v8value_t*(CEF_CALLBACK* get_value_byindex)(struct _cef_v8value_t* self, int index);
    public var get_value_byindex: CFunc<(self: CPointer<_cef_v8value_t>, index: Int32) -> CPointer<_cef_v8value_t>> = CFunc<(CPointer<_cef_v8value_t>,
            Int32) -> CPointer<_cef_v8value_t>>(CPointer<Int8>())
    ///
    /// Associates a value with the specified identifier and returns true (1) on
    /// success. Returns false (0) if this function is called incorrectly or an
    /// exception is thrown. For read-only values this function will return true
    /// (1) even though assignment failed.
    ///
    //   int(CEF_CALLBACK* set_value_bykey)(struct _cef_v8value_t* self,
    //                                      const cef_string_t* key,
    //                                      struct _cef_v8value_t* value,
    //                                      cef_v8_propertyattribute_t attribute);
    public var set_value_bykey: CFunc<(self: CPointer<_cef_v8value_t>, key: cef_string_t, value: CPointer<_cef_v8value_t>,
        attribute: cef_v8_propertyattribute_t) -> Int32> = CFunc<(CPointer<_cef_v8value_t>, cef_string_t, CPointer<_cef_v8value_t>,
            cef_v8_propertyattribute_t) -> Int32>(CPointer<Int8>())
    ///
    /// Associates a value with the specified identifier and returns true (1) on
    /// success. Returns false (0) if this function is called incorrectly or an
    /// exception is thrown. For read-only values this function will return true
    /// (1) even though assignment failed.
    ///
    //   int(CEF_CALLBACK* set_value_byindex)(struct _cef_v8value_t* self,
    //                                        int index,
    //                                        struct _cef_v8value_t* value);
    public var set_value_byindex: CFunc<(self: CPointer<_cef_v8value_t>, index: Int32, value: CPointer<_cef_v8value_t>) -> Int32> = CFunc<(CPointer<_cef_v8value_t>,
            Int32, CPointer<_cef_v8value_t>) -> Int32>(CPointer<Int8>())
    ///
    /// Registers an identifier and returns true (1) on success. Access to the
    /// identifier will be forwarded to the cef_v8accessor_t instance passed to
    /// cef_v8value_t::cef_v8value_create_object(). Returns false (0) if this
    /// function is called incorrectly or an exception is thrown. For read-only
    /// values this function will return true (1) even though assignment failed.
    ///
    //   int(CEF_CALLBACK* set_value_byaccessor)(struct _cef_v8value_t* self,
    //                                           const cef_string_t* key,
    //                                           cef_v8_propertyattribute_t attribute);
    public var set_value_byaccessor: CFunc<(self: CPointer<_cef_v8value_t>, key: cef_string_t, attribute: cef_v8_propertyattribute_t) -> Int32> = CFunc<(CPointer<_cef_v8value_t>,
            cef_string_t, cef_v8_propertyattribute_t) -> Int32>(CPointer<Int8>())
    ///
    /// Read the keys for the object's values into the specified vector. Integer-
    /// based keys will also be returned as strings.
    /// int(CEF_CALLBACK* get_keys)(struct _cef_v8value_t* self, cef_string_list_t keys);
    public var get_keys: CFunc<(self: CPointer<_cef_v8value_t>, keys: cef_string_list_t) -> Int32> = CFunc<(CPointer<_cef_v8value_t>,
            cef_string_list_t) -> Int32>(CPointer<Int8>())
    ///
    /// Sets the user data for this object and returns true (1) on success.
    /// Returns false (0) if this function is called incorrectly. This function
    /// can only be called on user created objects.
    /// int(CEF_CALLBACK* set_user_data)(struct _cef_v8value_t* self, struct _cef_base_ref_counted_t* user_data);
    public var set_user_data: CFunc<(self: CPointer<_cef_v8value_t>, user_data: CPointer<_cef_base_ref_counted_t>) -> Int32> = CFunc<(CPointer<_cef_v8value_t>,
            CPointer<_cef_base_ref_counted_t>) -> Int32>(CPointer<Int8>())
    ///
    /// Returns the user data, if any, assigned to this object.
    /// struct _cef_base_ref_counted_t*(CEF_CALLBACK* get_user_data)(struct _cef_v8value_t* self);
    public var get_user_data: CFunc<(self: CPointer<_cef_v8value_t>) -> CPointer<_cef_base_ref_counted_t>> = CFunc<(CPointer<_cef_v8value_t>) -> CPointer<_cef_base_ref_counted_t>>(
        CPointer<Int8>())
    ///
    /// Returns the amount of externally allocated memory registered for the
    /// object.
    /// int(CEF_CALLBACK* get_externally_allocated_memory)(struct _cef_v8value_t* self);
    public var get_externally_allocated_memory: CFunc<(self: CPointer<_cef_v8value_t>) -> Int32> = CFunc<(CPointer<_cef_v8value_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Adjusts the amount of registered external memory for the object. Used to
    /// give V8 an indication of the amount of externally allocated memory that is
    /// kept alive by JavaScript objects. V8 uses this information to decide when
    /// to perform global garbage collection. Each cef_v8value_t tracks the amount
    /// of external memory associated with it and automatically decreases the
    /// global total by the appropriate amount on its destruction.
    /// |change_in_bytes| specifies the number of bytes to adjust by. This
    /// function returns the number of bytes associated with the object after the
    /// adjustment. This function can only be called on user created objects.
    ///
    //   int(CEF_CALLBACK* adjust_externally_allocated_memory)(
    //       struct _cef_v8value_t* self,
    //       int change_in_bytes);
    public var adjust_externally_allocated_memory: CFunc<(self: CPointer<_cef_v8value_t>, change_in_bytes: Int32) -> Int32> = CFunc<(CPointer<_cef_v8value_t>,
            Int32) -> Int32>(CPointer<Int8>())
    ///
    /// Returns the number of elements in the array.
    ///  int(CEF_CALLBACK* get_array_length)(struct _cef_v8value_t* self);
    public var get_array_length: CFunc<(self: CPointer<_cef_v8value_t>) -> Int32> = CFunc<(CPointer<_cef_v8value_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns the ReleaseCallback object associated with the ArrayBuffer or NULL
    /// if the ArrayBuffer was not created with CreateArrayBuffer.
    ///
    //   struct _cef_v8array_buffer_release_callback_t*(
    //       CEF_CALLBACK* get_array_buffer_release_callback)(
    //       struct _cef_v8value_t* self);
    public var get_array_buffer_release_callback: CFunc<(self: CPointer<_cef_v8value_t>) -> CPointer<_cef_v8array_buffer_release_callback_t>> = CFunc<(CPointer<_cef_v8value_t>) -> CPointer<_cef_v8array_buffer_release_callback_t>>(
        CPointer<Int8>())
    ///
    /// Prevent the ArrayBuffer from using it's memory block by setting the length
    /// to zero. This operation cannot be undone. If the ArrayBuffer was created
    /// with CreateArrayBuffer then
    /// cef_v8array_buffer_release_callback_t::ReleaseBuffer will be called to
    /// release the underlying buffer.
    ///  int(CEF_CALLBACK* neuter_array_buffer)(struct _cef_v8value_t* self);
    public var neuter_array_buffer: CFunc<(self: CPointer<_cef_v8value_t>) -> Int32> = CFunc<(CPointer<_cef_v8value_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns the length (in bytes) of the ArrayBuffer.
    /// size_t(CEF_CALLBACK* get_array_buffer_byte_length)(struct _cef_v8value_t* self);
    public var get_array_buffer_byte_length: CFunc<(self: CPointer<_cef_v8value_t>) -> UIntNative> = CFunc<(CPointer<_cef_v8value_t>) -> UIntNative>(
        CPointer<Int8>())
    ///
    /// Returns a pointer to the beginning of the memory block for this
    /// ArrayBuffer backing store. The returned pointer is valid as long as the
    /// cef_v8value_t is alive.
    /// void*(CEF_CALLBACK* get_array_buffer_data)(struct _cef_v8value_t* self);
    public var get_array_buffer_data: CFunc<(self: CPointer<_cef_v8value_t>) -> CPointer<Unit>> = CFunc<(CPointer<_cef_v8value_t>) -> CPointer<Unit>>(
        CPointer<Int8>())
    ///
    /// Returns the function name.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_function_name)(struct _cef_v8value_t* self);
    public var get_function_name: CFunc<(self: CPointer<_cef_v8value_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_v8value_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns the function handler or NULL if not a CEF-created function.
    /// struct _cef_v8handler_t*(CEF_CALLBACK* get_function_handler)(struct _cef_v8value_t* self);
    public var get_function_handler: CFunc<(self: CPointer<_cef_v8value_t>) -> CPointer<_cef_v8handler_t>> = CFunc<(CPointer<_cef_v8value_t>) -> CPointer<_cef_v8handler_t>>(
        CPointer<Int8>())
    ///
    /// Execute the function using the current V8 context. This function should
    /// only be called from within the scope of a cef_v8handler_t or
    /// cef_v8accessor_t callback, or in combination with calling enter() and
    /// exit() on a stored cef_v8context_t reference. |object| is the receiver
    /// ('this' object) of the function. If |object| is NULL the current context's
    /// global object will be used. |arguments| is the list of arguments that will
    /// be passed to the function. Returns the function return value on success.
    /// Returns NULL if this function is called incorrectly or an exception is
    /// thrown.
    ///
    //   struct _cef_v8value_t*(CEF_CALLBACK* execute_function)(
    //       struct _cef_v8value_t* self,
    //       struct _cef_v8value_t* object,
    //       size_t argumentsCount,
    //       struct _cef_v8value_t* const* arguments);
    public var execute_function: CFunc<(self: CPointer<_cef_v8value_t>, object: CPointer<_cef_v8value_t>,
        argumentsCount: UIntNative, arguments: CPointer<CPointer<_cef_v8value_t>>) -> CPointer<_cef_v8value_t>> = CFunc<(CPointer<_cef_v8value_t>,
            CPointer<_cef_v8value_t>, UIntNative, CPointer<CPointer<_cef_v8value_t>>) -> CPointer<_cef_v8value_t>>(
        CPointer<Int8>())
    ///
    /// Execute the function using the specified V8 context. |object| is the
    /// receiver ('this' object) of the function. If |object| is NULL the
    /// specified context's global object will be used. |arguments| is the list of
    /// arguments that will be passed to the function. Returns the function return
    /// value on success. Returns NULL if this function is called incorrectly or
    /// an exception is thrown.
    ///
    //   struct _cef_v8value_t*(CEF_CALLBACK* execute_function_with_context)(
    //       struct _cef_v8value_t* self,
    //       struct _cef_v8context_t* context,
    //       struct _cef_v8value_t* object,
    //       size_t argumentsCount,
    //       struct _cef_v8value_t* const* arguments);
    public var execute_function_with_context: CFunc<(self: CPointer<_cef_v8value_t>, context: CPointer<_cef_v8context_t>,
        object: CPointer<_cef_v8value_t>, argumentsCount: UIntNative, arguments: CPointer<CPointer<_cef_v8value_t>>) -> CPointer<_cef_v8value_t>> = CFunc<(CPointer<_cef_v8value_t>,
            CPointer<_cef_v8context_t>, CPointer<_cef_v8value_t>, UIntNative, CPointer<CPointer<_cef_v8value_t>>) -> CPointer<_cef_v8value_t>>(
        CPointer<Int8>())
    ///
    /// Resolve the Promise using the current V8 context. This function should
    /// only be called from within the scope of a cef_v8handler_t or
    /// cef_v8accessor_t callback, or in combination with calling enter() and
    /// exit() on a stored cef_v8context_t reference. |arg| is the argument passed
    /// to the resolved promise. Returns true (1) on success. Returns false (0) if
    /// this function is called incorrectly or an exception is thrown.
    /// int(CEF_CALLBACK* resolve_promise)(struct _cef_v8value_t* self, struct _cef_v8value_t* arg);
    public var resolve_promise: CFunc<(self: CPointer<_cef_v8value_t>, arg: CPointer<_cef_v8value_t>) -> Int32> = CFunc<(CPointer<_cef_v8value_t>,
            CPointer<_cef_v8value_t>) -> Int32>(CPointer<Int8>())
    ///
    /// Reject the Promise using the current V8 context. This function should only
    /// be called from within the scope of a cef_v8handler_t or cef_v8accessor_t
    /// callback, or in combination with calling enter() and exit() on a stored
    /// cef_v8context_t reference. Returns true (1) on success. Returns false (0)
    /// if this function is called incorrectly or an exception is thrown.
    /// int(CEF_CALLBACK* reject_promise)(struct _cef_v8value_t* self, const cef_string_t* errorMsg);
    public var reject_promise: CFunc<(self: CPointer<_cef_v8value_t>, errorMsg: CPointer<cef_string_t>) -> Int32> = CFunc<(CPointer<_cef_v8value_t>,
            CPointer<cef_string_t>) -> Int32>(CPointer<Int8>())
}

public type cef_v8value_t = _cef_v8value_t

/// Structure representing a V8 exception. The functions of this structure may
/// be called on any render process thread.
@C
public struct _cef_v8exception_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Returns the exception message.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_message)(struct _cef_v8exception_t* self);
    public var get_message: CFunc<(self: CPointer<_cef_v8exception_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_v8exception_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns the line of source code that the exception occurred within.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_source_line)(struct _cef_v8exception_t* self);
    public var get_source_line: CFunc<(self: CPointer<_cef_v8exception_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_v8exception_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns the resource name for the script from where the function causing
    /// the error originates.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_script_resource_name)(struct _cef_v8exception_t* self);
    public var get_script_resource_name: CFunc<(self: CPointer<_cef_v8exception_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_v8exception_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns the 1-based number of the line where the error occurred or 0 if
    /// the line number is unknown.
    /// int(CEF_CALLBACK* get_line_number)(struct _cef_v8exception_t* self);
    public var get_line_number: CFunc<(self: CPointer<_cef_v8exception_t>) -> Int32> = CFunc<(CPointer<_cef_v8exception_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns the index within the script of the first character where the error
    /// occurred.
    /// int(CEF_CALLBACK* get_start_position)(struct _cef_v8exception_t* self);
    public var get_start_position: CFunc<(self: CPointer<_cef_v8exception_t>) -> Int32> = CFunc<(CPointer<_cef_v8exception_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns the index within the script of the last character where the error
    /// occurred.
    /// int(CEF_CALLBACK* get_end_position)(struct _cef_v8exception_t* self);
    public var get_end_position: CFunc<(self: CPointer<_cef_v8exception_t>) -> Int32> = CFunc<(CPointer<_cef_v8exception_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns the index within the line of the first character where the error
    /// occurred.
    ///  int(CEF_CALLBACK* get_start_column)(struct _cef_v8exception_t* self);
    public var get_start_column: CFunc<(self: CPointer<_cef_v8exception_t>) -> Int32> = CFunc<(CPointer<_cef_v8exception_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns the index within the line of the last character where the error
    /// occurred.
    /// int(CEF_CALLBACK* get_end_column)(struct _cef_v8exception_t* self);
    public var get_end_column: CFunc<(self: CPointer<_cef_v8exception_t>) -> Int32> = CFunc<(CPointer<_cef_v8exception_t>) -> Int32>(
        CPointer<Int8>())
}

public type cef_v8exception_t = _cef_v8exception_t

/// Callback structure that is passed to cef_v8value_t::CreateArrayBuffer.
@C
public struct _cef_v8array_buffer_release_callback_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Called to release |buffer| when the ArrayBuffer JS object is garbage
    /// collected. |buffer| is the value that was passed to CreateArrayBuffer
    /// along with this object.
    ///
    //   void(CEF_CALLBACK* release_buffer)(
    //       struct _cef_v8array_buffer_release_callback_t* self,
    //       void* buffer);
    public var release_buffer: CFunc<(self: CPointer<_cef_v8array_buffer_release_callback_t>, buffer: CPointer<Unit>) -> Unit> = CFunc<(CPointer<_cef_v8array_buffer_release_callback_t>,
            CPointer<Unit>) -> Unit>(CPointer<Int8>())
}

public type cef_v8array_buffer_release_callback_t = _cef_v8array_buffer_release_callback_t

/// Structure that should be implemented to handle V8 function calls. The
/// functions of this structure will be called on the thread associated with the
/// V8 function.
@C
public struct _cef_v8handler_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Handle execution of the function identified by |name|. |object| is the
    /// receiver ('this' object) of the function. |arguments| is the list of
    /// arguments passed to the function. If execution succeeds set |retval| to
    /// the function return value. If execution fails set |exception| to the
    /// exception that will be thrown. Return true (1) if execution was handled.
    ///
    //   int(CEF_CALLBACK* execute)(struct _cef_v8handler_t* self,
    //                              const cef_string_t* name,
    //                              struct _cef_v8value_t* object,
    //                              size_t argumentsCount,
    //                              struct _cef_v8value_t* const* arguments,
    //                              struct _cef_v8value_t** retval,
    //                              cef_string_t* exception);
    public var execute: CFunc<(self: CPointer<_cef_v8handler_t>, name: CPointer<cef_string_t>, object: CPointer<_cef_v8value_t>,
        argumentsCount: Int32, arguments: CPointer<CPointer<_cef_v8value_t>>, retval: CPointer<CPointer<_cef_v8value_t>>,
        exception: CPointer<cef_string_t>) -> Int32> = CFunc<(CPointer<_cef_v8handler_t>, CPointer<cef_string_t>,
            CPointer<_cef_v8value_t>, Int32, CPointer<CPointer<_cef_v8value_t>>, CPointer<CPointer<_cef_v8value_t>>,
            CPointer<cef_string_t>) -> Int32>(CPointer<Int8>())
}

public type cef_v8handler_t = _cef_v8handler_t

/// Structure representing a V8 stack trace handle. V8 handles can only be
/// accessed from the thread on which they are created. Valid threads for
/// creating a V8 handle include the render process main thread (TID_RENDERER)
/// and WebWorker threads. A task runner for posting tasks on the associated
/// thread can be retrieved via the cef_v8context_t::get_task_runner() function.
@C
public struct _cef_v8stack_trace_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Returns true (1) if the underlying handle is valid and it can be accessed
    /// on the current thread. Do not call any other functions if this function
    /// returns false (0).
    /// int(CEF_CALLBACK* is_valid)(struct _cef_v8stack_trace_t* self);
    public var is_valid: CFunc<(self: CPointer<_cef_v8stack_trace_t>) -> Int32> = CFunc<(CPointer<_cef_v8stack_trace_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns the number of stack frames.
    /// int(CEF_CALLBACK* get_frame_count)(struct _cef_v8stack_trace_t* self);
    public var get_frame_count: CFunc<(self: CPointer<_cef_v8stack_trace_t>) -> Int32> = CFunc<(CPointer<_cef_v8stack_trace_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns the stack frame at the specified 0-based index.
    /// struct _cef_v8stack_frame_t*(CEF_CALLBACK* get_frame)(struct _cef_v8stack_trace_t* self, int index);
    public var get_frame: CFunc<(self: CPointer<_cef_v8stack_trace_t>, index: Int32) -> CPointer<_cef_v8stack_frame_t>> = CFunc<(CPointer<_cef_v8stack_trace_t>,
            Int32) -> CPointer<_cef_v8stack_frame_t>>(CPointer<Int8>())
}

public type cef_v8stack_trace_t = _cef_v8stack_trace_t
///
/// Returns the stack trace for the currently active context. |frame_limit| is
/// the maximum number of frames that will be captured.
///
// CEF_EXPORT cef_v8stack_trace_t* cef_v8stack_trace_get_current(int frame_limit);

///
/// Structure representing a V8 stack frame handle. V8 handles can only be
/// accessed from the thread on which they are created. Valid threads for
/// creating a V8 handle include the render process main thread (TID_RENDERER)
/// and WebWorker threads. A task runner for posting tasks on the associated
/// thread can be retrieved via the cef_v8context_t::get_task_runner() function.
@C
public struct _cef_v8stack_frame_t {
    ///
    /// Base structure.
    /// cef_base_ref_counted_t base;
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Returns true (1) if the underlying handle is valid and it can be accessed
    /// on the current thread. Do not call any other functions if this function
    /// returns false (0).
    /// int(CEF_CALLBACK* is_valid)(struct _cef_v8stack_frame_t* self);
    public var is_valid: CFunc<(self: CPointer<_cef_v8stack_frame_t>) -> Int32> = CFunc<(CPointer<_cef_v8stack_frame_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns the name of the resource script that contains the function.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_script_name)(struct _cef_v8stack_frame_t* self);
    public var get_script_name: CFunc<(self: CPointer<_cef_v8stack_frame_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_v8stack_frame_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns the name of the resource script that contains the function or the
    /// sourceURL value if the script name is undefined and its source ends with a
    /// "//@ sourceURL=..." string.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    //  cef_string_userfree_t(CEF_CALLBACK* get_script_name_or_source_url)(struct _cef_v8stack_frame_t* self);
    public var get_script_name_or_source_url: CFunc<(self: CPointer<_cef_v8stack_frame_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_v8stack_frame_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns the name of the function.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    // cef_string_userfree_t(CEF_CALLBACK* get_function_name)( struct _cef_v8stack_frame_t* self);
    public var get_function_name: CFunc<(self: CPointer<_cef_v8stack_frame_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_v8stack_frame_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Returns the 1-based line number for the function call or 0 if unknown.
    ///  int(CEF_CALLBACK* get_line_number)(struct _cef_v8stack_frame_t* self);
    public var get_line_number: CFunc<(self: CPointer<_cef_v8stack_frame_t>) -> Int32> = CFunc<(CPointer<_cef_v8stack_frame_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns the 1-based column offset on the line for the function call or 0
    /// if unknown.
    /// int(CEF_CALLBACK* get_column)(struct _cef_v8stack_frame_t* self);
    public var get_column: CFunc<(self: CPointer<_cef_v8stack_frame_t>) -> Int32> = CFunc<(CPointer<_cef_v8stack_frame_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if the function was compiled using eval().
    /// int(CEF_CALLBACK* is_eval)(struct _cef_v8stack_frame_t* self);
    public var is_eval: CFunc<(self: CPointer<_cef_v8stack_frame_t>) -> Int32> = CFunc<(CPointer<_cef_v8stack_frame_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if the function was called as a constructor via "new".
    /// int(CEF_CALLBACK* is_constructor)(struct _cef_v8stack_frame_t* self);
    public var is_constructor: CFunc<(self: CPointer<_cef_v8stack_frame_t>) -> Int32> = CFunc<(CPointer<_cef_v8stack_frame_t>) -> Int32>(
        CPointer<Int8>())
}

public type cef_v8stack_frame_t = _cef_v8stack_frame_t
