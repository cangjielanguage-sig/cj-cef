package cef.core

import cef.ffi.{cef_string_utf16_t, cef_string_utf8_t, cef_string_userfree_t, cef_size_t}

// cef_size_t-----------------------------------------------------------
public class CefSize {
    private var native: CPointer<cef_size_t>

    public init(width: Int32, height: Int32) {
        native = unsafe { LibC.malloc<cef_size_t>() }
        unsafe {
            var size_t = cef_size_t()
            size_t.width = width
            size_t.height = height
            native.write(size_t)
        }
    }

    public func getNativePtr(): CPointer<cef_size_t> {
        return native
    }

    ~init() {
        unsafe {
            LibC.free(native)
        }
    }
}
