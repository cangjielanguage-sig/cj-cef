package cef.config

import cef.ffi.cef_settings_t

// CEF_C_WRAPPER_EXPORT cef_settings_t* init_settings_t();
foreign func init_settings_t(): CPointer<cef_settings_t>

public class CefSettings {
    private var native: CPointer<cef_settings_t>

    public init() {
        unsafe {
            native = init_settings_t()
        }
    }

    public func getNativePtr(): CPointer<cef_settings_t> {
        return native
    }

    ~init() {
        unsafe {
            LibC.free(native)
        }
    }
}
