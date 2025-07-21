package cef.core

import stdx.log.*
import cef.ffi.{cef_client_t, cef_life_span_handler_t, cef_browser_t, cef_base_ref_counted_t}

// page_handler* create_page_handler();
foreign func create_page_handler(): CPointer<page_handler>

@C
public struct _page_handler {
    public var cef_life_span_handler: CPointer<cef_life_span_handler_t> = CPointer<cef_life_span_handler_t>()
    public var cef_client: CPointer<cef_client_t> = CPointer<cef_client_t>()
    public var browser_size: Int32 = 0
}

public type page_handler = _page_handler

public class PageHandler {
    // static let logger = getGlobalLogger(("name", "PageHandler"))
    private var native: CPointer<page_handler>

    public init() {
        unsafe {
            native = create_page_handler()
        }
    }

    public func getNativePtr(): CPointer<page_handler> {
        return native
    }

    ~init() {
        unsafe {
            LibC.free(native)
        }
    }
}
