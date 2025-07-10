package cef.core

import stdx.log.*
import cef.ffi.{cef_window_t, cef_window_delegate_t, cef_browser_view_t, cef_panel_t, cef_view_t, cef_string_t}
import cef.config.AppConfig

foreign func window_create_top_level(delegate: CPointer<cef_window_delegate_t>): CPointer<cef_window_t>
// void set_window_child_view(cef_window_t *window, cef_browser_view_t *browser_view)
foreign func set_window_child_view(window: CPointer<cef_window_t>, browser_view: CPointer<cef_browser_view_t>): Unit
// void set_window_title(cef_window_t *window, const char* title)
foreign func set_window_title(window: CPointer<cef_window_t>, title: CString): Unit
// void set_window_position(cef_window_t *window, int x, int y)
foreign func set_window_position(window: CPointer<cef_window_t>, x: Int32, y: Int32): Unit
// void set_window_icon_png(cef_window_t *window, const char* file_path)
foreign func set_window_icon_png(window: CPointer<cef_window_t>, file_path: CString): Unit

public class Window {
    static let logger = getGlobalLogger(("name", "Window"))
    private var native: CPointer<cef_window_t>
    private var config: AppConfig
    private var browser_view: BrowserView

    public init(config: AppConfig, browser_view: BrowserView) {
        this.config = config
        this.browser_view = browser_view
        unsafe {
            native = window_create_top_level(CPointer<cef_window_delegate_t>())
        }
        setSize(this.config.window_config.width, this.config.window_config.height)

        addChildView(browser_view)
        show()

        if (config.browser_config.isLocalFileValue) {
            browser_view.loadHtml(config.browser_config.urlValue)
        } else {
            browser_view.loadURL(config.browser_config.urlValue)
        }

        setIcon(config.window_config.icon)
        setTitle(config.window_config.title)
    }

    public func setSize(width: Int32, height: Int32) {
        unsafe {
            let size_ptr = CefSize(width, height).getNativePtr()
            var window_t = native.read()
            window_t.center_window(native, size_ptr)
            native.write(window_t)
        }
    }

    public func addChildView(browser_view: BrowserView) {
        unsafe {
            set_window_child_view(native, browser_view.getNativePtr())
        }
    }

    public func setTitle(title: String) {
        unsafe {
            let s = LibC.mallocCString(title)
            set_window_title(native, s)
            LibC.free(s)
        }
    }

    public func setPosition(x: Int32, y: Int32) {
        unsafe {
            set_window_position(native, x, y)
        }
    }

    public func setIcon(file_path: String) {
        unsafe {
            let s = LibC.mallocCString(file_path)
            set_window_icon_png(native, s)
            LibC.free(s)
        }
    }

     public func show() {
        unsafe {
            var window_t = native.read()
            window_t.show(native)
            native.write(window_t)
        }
    }

    public func hide() {
        unsafe {
            var window_t = native.read()
            window_t.hide(native)
            native.write(window_t)
        }
    }

    public func close() {
        unsafe {
            var window_t = native.read()
            window_t.close(native)
            native.write(window_t)
        }
    }

    public func maximize() {
        unsafe {
            var window_t = native.read()
            window_t.maximize(native)
            native.write(window_t)
        }
    }

    public func minimize() {
        unsafe {
            var window_t = native.read()
            window_t.minimize(native)
            native.write(window_t)
        }
    }

    public func restore() {
        unsafe {
            var window_t = native.read()
            window_t.restore(native)
            native.write(window_t)
        }
    }

    public func set_fullscreen(fullscreen: Bool) { 
        unsafe {
            let fullscreen_c: Int32 = if (fullscreen) { 1 } else { 0 }
            var window_t = native.read()
            window_t.set_fullscreen(native, fullscreen_c)
            native.write(window_t)
        }
    }

    public func is_maximized(): Bool {
        unsafe {
            return native.read().is_maximized(native) != 0
        }
    }

    public func is_minimized(): Bool {
        unsafe {
            return native.read().is_minimized(native) != 0
        }
    }

    public func is_fullscreen(): Bool {
        unsafe {
            return native.read().is_fullscreen(native) != 0
        }
    }

    public func getNativePtr(): CPointer<cef_window_t> {
        return native
    }

    ~init() {
        unsafe {
            logger.info("free window")
            LibC.free(native)
        }
    }
}

public class WindowDelegate {
    static let logger = getGlobalLogger(("name", "WindowDelegate"))
    private var native: CPointer<cef_window_delegate_t>
    public init() {
        unsafe {
            // 创建window_delegate
            native = LibC.malloc<cef_window_delegate_t>()

            var delegate_t = native.read()
            delegate_t.on_window_created = {
                self, window => logger.info("on_window_created")
            }
            delegate_t.on_window_closing = {
                self, window => logger.info("on_window_closing")
            }
            delegate_t.on_window_destroyed = {
                self, window => logger.info("on_window_destroyed")
            }
            delegate_t.on_window_activation_changed = {
                self, window, active => logger.info("on_window_activation_changed")
            }
            delegate_t.on_window_bounds_changed = {
                self, window, new_bounds => logger.info("on_window_bounds_changed")
            }
            delegate_t.on_window_fullscreen_transition = {
                self, window, fullscreen => logger.info("on_window_fullscreen_transition")
            }
            // delegate_t.get_initial_bounds = { self, window =>
            //     logger.info("on_window_destroyed")
            // 	var ct  = cef_rect_t()
            // 	return cef_rect_t
            // }
        }
    }

    public func getNative(): CPointer<cef_window_delegate_t> {
        return native
    }

    public func getNativePtr(): CPointer<cef_window_delegate_t> {
        return native
    }

    ~init() {
        // 释放window_delegate
        logger.info("free window_delegate")
        unsafe { LibC.free(native) }
    }
}
