package cef.core

import cef.ffi.{cef_app_t, cef_browser_process_handler_t}

@C
public struct _browser_app {
    public var cef_app: cef_app_t = cef_app_t()
    public var browser_process_handler: cef_browser_process_handler_t = cef_browser_process_handler_t()
}

public type browser_app = _browser_app

// browser_app* browser_app_create()
foreign func browser_app_create(): CPointer<browser_app>
// cef_app_t* get_browser_app(browser_app *app);
foreign func get_browser_app(app: CPointer<browser_app>): CPointer<cef_app_t>

public class BrowserApp {
    private var native: CPointer<browser_app>

    public init() {
        unsafe {
            native = browser_app_create()
        }
    }

    public init(native: CPointer<browser_app>) {
        this.native = native
    }

      public func getCefApp(): CPointer<cef_app_t> {
        let cef_app = unsafe {get_browser_app(native)}
        return cef_app
    }


    public func getNative(): CPointer<browser_app> {
        return native
    }

    ~init() {
        unsafe {
            LibC.free(native)
        }
    }
}