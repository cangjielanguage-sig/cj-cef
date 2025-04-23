package cef.ffi

/**
 * argv类型：
    CEF string maps are a set of key/value string pairs.
    typedef struct _cef_string_list_t* cef_string_list_t;

    typedef cef_string_utf16_t* cef_string_userfree_utf16_t;
    typedef cef_string_userfree_utf16_t cef_string_userfree_t;
 */
@C
public struct _cef_command_line_t {
    /// Base structure.
    public var base: cef_base_ref_counted_t = cef_base_ref_counted_t()
    ///
    /// Returns true (1) if this object is valid. Do not call any other functions
    /// if this function returns false (0).
    /// int(CEF_CALLBACK* is_valid)(struct _cef_command_line_t* self);
    public var is_valid: CFunc<(self: CPointer<_cef_command_line_t>) -> Int32> = CFunc<(CPointer<_cef_command_line_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns true (1) if the values of this object are read-only. Some APIs may
    /// expose read-only objects.
    /// int(CEF_CALLBACK* is_read_only)(struct _cef_command_line_t* self);
    public var is_read_only: CFunc<(self: CPointer<_cef_command_line_t>) -> Int32> = CFunc<(CPointer<_cef_command_line_t>) -> Int32>(
        CPointer<Int8>())
    ///
    /// Returns a writable copy of this object.
    /// struct _cef_command_line_t*(CEF_CALLBACK* copy)(struct _cef_command_line_t* self);
    public var copy: CFunc<(self: CPointer<_cef_command_line_t>) -> CPointer<_cef_command_line_t>> = CFunc<(CPointer<_cef_command_line_t>) -> CPointer<_cef_command_line_t>>(
        CPointer<Int8>())
    ///
    /// Initialize the command line with the specified |argc| and |argv| values.
    /// The first argument must be the name of the program. This function is only
    /// supported on non-Windows platforms.
    /// void(CEF_CALLBACK* init_from_argv)(struct _cef_command_line_t* self,int argc,const char* const* argv);
    public var init_from_argv: CFunc<(self: CPointer<_cef_command_line_t>, argc: Int32, argv: CPointer<CPointer<UInt8>>) -> Unit> = CFunc<(CPointer<_cef_command_line_t>,
            Int32, CPointer<CPointer<UInt8>>) -> Unit>(CPointer<Int8>())
    ///
    /// Initialize the command line with the string returned by calling
    /// GetCommandLineW(). This function is only supported on Windows.
    ///void(CEF_CALLBACK* init_from_string)(struct _cef_command_line_t* self,const cef_string_t* command_line);
    public var init_from_string: CFunc<(self: CPointer<_cef_command_line_t>, command_line: CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_command_line_t>,
            CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
    ///
    /// Reset the command-line switches and arguments but leave the program
    /// component unchanged.
    ///void(CEF_CALLBACK* reset)(struct _cef_command_line_t* self);
    public var reset: CFunc<(self: CPointer<_cef_command_line_t>) -> Unit> = CFunc<(CPointer<_cef_command_line_t>) -> Unit>(
        CPointer<Int8>())
    ///
    /// Retrieve the original command line string as a vector of strings. The argv
    /// array: `{ program, [(--|-|/)switch[=value]]*, [--], [argument]* }`
    /// void(CEF_CALLBACK* get_argv)(struct _cef_command_line_t* self,cef_string_list_t argv);
    public var get_argv: CFunc<(self: CPointer<_cef_command_line_t>, argv: cef_string_list_t) -> Unit> = CFunc<(CPointer<_cef_command_line_t>,
            cef_string_list_t) -> Unit>(CPointer<Int8>())
    ///
    /// Constructs and returns the represented command line string. Use this
    /// function cautiously because quoting behavior is unclear.
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    //cef_string_userfree_t(CEF_CALLBACK* get_command_line_string)(struct _cef_command_line_t* self);

    ///
    /// Get the program part of the command line string (the first item).
    ///
    // The resulting string must be freed by calling cef_string_userfree_free().
    //cef_string_userfree_t(CEF_CALLBACK* get_program)(struct _cef_command_line_t* self);
    public var get_program: CFunc<(self: CPointer<_cef_command_line_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_command_line_t>) -> cef_string_userfree_t>(
        CPointer<Int8>())
    ///
    /// Set the program part of the command line string (the first item).
    ///void(CEF_CALLBACK* set_program)(struct _cef_command_line_t* self,const cef_string_t* program);
    public var set_program: CFunc<(self: CPointer<_cef_command_line_t>, program: CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_command_line_t>,
            CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
    /// Returns true (1) if the command line has switches.
    //int(CEF_CALLBACK* has_switches)(struct _cef_command_line_t* self);
    public var has_switches: CFunc<(self: CPointer<_cef_command_line_t>) -> Int32> = CFunc<(CPointer<_cef_command_line_t>) -> Int32>(
        CPointer<Int8>())
    // Returns true (1) if the command line contains the given switch.
    // int(CEF_CALLBACK* has_switch)(struct _cef_command_line_t* self, const cef_string_t* name);
    public var has_switch: CFunc<(self: CPointer<_cef_command_line_t>, name: CPointer<cef_string_t>) -> Int32> = CFunc<(CPointer<_cef_command_line_t>,
            CPointer<cef_string_t>) -> Int32>(CPointer<Int8>())
    /// Returns the value associated with the given switch. If the switch has no
    /// value or isn't present this function returns the NULL string.
    // The resulting string must be freed by calling cef_string_userfree_free().
    //cef_string_userfree_t(CEF_CALLBACK* get_switch_value)( struct _cef_command_line_t* self, const cef_string_t* name);
    public var get_switch_value: CFunc<(self: CPointer<_cef_command_line_t>, name: CPointer<cef_string_t>) -> cef_string_userfree_t> = CFunc<(CPointer<_cef_command_line_t>,
            CPointer<cef_string_t>) -> cef_string_userfree_t>(CPointer<Int8>())
    /// Returns the map of switch names and values. If a switch has no value an
    /// NULL string is returned.
    // typedef struct _cef_string_map_t* cef_string_map_t;
    // void(CEF_CALLBACK* get_switches)(struct _cef_command_line_t* self,cef_string_map_t switches);
    public var get_switches: CFunc<(self: CPointer<_cef_command_line_t>, switches: cef_string_map_t) -> Unit> = CFunc<(CPointer<_cef_command_line_t>,
            cef_string_map_t) -> Unit>(CPointer<Int8>())
    /// Add a switch to the end of the command line.
    // void(CEF_CALLBACK* append_switch)(struct _cef_command_line_t* self,const cef_string_t* name);
    public var append_switch: CFunc<(self: CPointer<_cef_command_line_t>, name: CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_command_line_t>,
            CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
    /// Add a switch with the specified value to the end of the command line. If
    /// the switch has no value pass an NULL value string.
    // void(CEF_CALLBACK* append_switch_with_value)(struct _cef_command_line_t* self, const cef_string_t* name, const cef_string_t* value);
    public var append_switch_with_value: CFunc<(self: CPointer<_cef_command_line_t>, name: CPointer<cef_string_t>, value: CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_command_line_t>,
            CPointer<cef_string_t>, CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
    /// True if there are remaining command line arguments.
    // int(CEF_CALLBACK* has_arguments)(struct _cef_command_line_t* self);
    public var has_arguments: CFunc<(self: CPointer<_cef_command_line_t>) -> Int32> = CFunc<(CPointer<_cef_command_line_t>) -> Int32>(
        CPointer<Int8>())
    /// Get the remaining command line arguments.
    // void(CEF_CALLBACK* get_arguments)(struct _cef_command_line_t* self,cef_string_list_t arguments);
    public var get_arguments: CFunc<(self: CPointer<_cef_command_line_t>, arguments: cef_string_list_t) -> Unit> = CFunc<(CPointer<_cef_command_line_t>,
            cef_string_list_t) -> Unit>(CPointer<Int8>())
    /// Add an argument to the end of the command line.
    // void(CEF_CALLBACK* append_argument)(struct _cef_command_line_t* self, const cef_string_t* argument);
    public var append_argument: CFunc<(self: CPointer<_cef_command_line_t>, argument: CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_command_line_t>,
            CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
    /// Insert a command before the current command. Common for debuggers, like
    /// "valgrind" or "gdb --args".
    // void(CEF_CALLBACK* prepend_wrapper)(struct _cef_command_line_t* self, const cef_string_t* wrapper);
    public var prepend_wrapper: CFunc<(self: CPointer<_cef_command_line_t>, wrapper: CPointer<cef_string_t>) -> Unit> = CFunc<(CPointer<_cef_command_line_t>,
            CPointer<cef_string_t>) -> Unit>(CPointer<Int8>())
}

public type cef_command_line_t = _cef_command_line_t
