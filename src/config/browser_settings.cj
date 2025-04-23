package cef.config

import cef.ffi.cef_browser_settings_t

// cef_browser_settings_t* init_browser_settings()
foreign func init_browser_settings(): CPointer<cef_browser_settings_t>

public class BrowserSettings {
    private var native: CPointer<cef_browser_settings_t>

    public init() {
        unsafe {
            native = init_browser_settings()
        }
    }

    public func getNative(): CPointer<cef_browser_settings_t> {
        return native
    }

    ~init() {
        unsafe {
            LibC.free(native)
        }
    }
}
