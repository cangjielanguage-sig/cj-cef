package cef.core

import cef.ffi.{cef_app_t, cef_render_process_handler_t}

@C
public struct _renderer_app {
    public var cef_app: cef_app_t = cef_app_t()
    public var cef_render_process_handler: cef_render_process_handler_t = cef_render_process_handler_t()
}

public type renderer_app = _renderer_app

// renderer_app *renderer_app_create()
foreign func renderer_app_create(): CPointer<renderer_app>
// cef_app_t* get_renderer_app(browser_app *app)
foreign func get_renderer_app(app: CPointer<renderer_app>): CPointer<cef_app_t>

public class RendererApp {
    private var native: CPointer<renderer_app>

    public init() {
        unsafe {
            native = renderer_app_create()
        }
    }

    public init(native: CPointer<renderer_app>) {
        this.native = native
    }

    public func getNative(): CPointer<renderer_app> {
        return native
    }

    public func getCefApp(): CPointer<cef_app_t> {
        let cef_app = unsafe{get_renderer_app(native)}
        return cef_app
    }

    ~init() {
        unsafe {
            LibC.free(native)
        }
    }
}
