package cef.core

import cef.ffi.cef_app_t

@C
public struct _utility_app {
    public var cef_app: cef_app_t = cef_app_t()
}

public type utility_app = _utility_app

// other_app *other_app_create()
// foreign func other_app_create(): CPointer<other_app>
// // cef_app_t* get_other_app(browser_app *app)
// foreign func get_other_app(app: CPointer<other_app>): CPointer<cef_app_t>

public class UtilityApp {
    private var native: CPointer<other_app>

    public init() {
        unsafe {
            native = other_app_create()
        }
    }

    public init(native: CPointer<other_app>) {
        this.native = native
    }

    public func getNative(): CPointer<other_app> {
        return native
    }

    public func getCefApp(): CPointer<cef_app_t> {
        let cef_app = unsafe {get_other_app(native)}        
        return cef_app
    }

    ~init() {
        unsafe {
            LibC.free(native)
        }
    }
}