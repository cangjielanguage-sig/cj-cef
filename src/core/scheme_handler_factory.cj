package cef.core

import cef.ffi.cef_scheme_handler_factory_t

// cef_scheme_handler_factory_t* create_http_scheme_factory();
foreign func create_http_scheme_factory(): CPointer<cef_scheme_handler_factory_t>
// register_scheme_http(cef_scheme_handler_factory_t *factory)
foreign func register_scheme_http(factory: CPointer<cef_scheme_handler_factory_t>): Unit

public class CefSchemeHandlerFactory {
    private var native: CPointer<cef_scheme_handler_factory_t>

    public init() {
        unsafe {
            native = create_http_scheme_factory()
        }
    }

    // 注册自定义http协议, 加载本地html
    public func registerSchemeHttp() {
        unsafe {
            register_scheme_http(native)
        }
    }

    public func getNativePtr(): CPointer<cef_scheme_handler_factory_t> {
        return native
    }

    ~init() {
        unsafe {
            LibC.free(native)
        }
    }
}
