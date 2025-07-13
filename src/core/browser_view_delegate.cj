package cef.core

import stdx.log.*
import std.env.*
import cef.ffi.cef_browser_view_delegate_t

// browser_view_delegate *create_browser_view_delegate(int width, int height, char *icon_png_path, char *title)
foreign func create_browser_view_delegate(width: Int32, height: Int32, icon_png_path: CString, title: CString, is_popup_frameless: Int32): CPointer<browser_view_delegate>

@C
public struct _browser_view_delegate {
    public var cef_browser_view_delegate: cef_browser_view_delegate_t
    public var popup_widt: Int32
    public var popup_heigh: Int32
    public var popup_icon_png_path: CString
    public var popup_title: CString
    public var is_popup_frameles: Int32

    public init(width: Int32, height: Int32, icon_png_path: CString, title: CString, is_popup_frameles: Int32) {
        this.cef_browser_view_delegate = cef_browser_view_delegate_t()
        this.popup_widt = width
        this.popup_heigh = height
        this.popup_icon_png_path = icon_png_path
        this.popup_title = title
        this.is_popup_frameles = is_popup_frameles
    }
}

public type browser_view_delegate = _browser_view_delegate

// 浏览览器视图的委托
public class BrowserViewDelegate {
    static let logger = getGlobalLogger(("name", "BrowserViewDelegate"))
    private var native: CPointer<browser_view_delegate>

    public init(width: Int32, height: Int32, icon_png_path: String, title!: String = "") {
        unsafe {
            let icon_cs = LibC.mallocCString(icon_png_path)
            let title_cs = LibC.mallocCString(title)
            native = create_browser_view_delegate(width, height, icon_cs, title_cs, 0)
            LibC.free(icon_cs)
            LibC.free(title_cs)
        }
    }

    public func getNativePtr(): CPointer<browser_view_delegate> {
        return native
    }

    ~init() {
        unsafe {
            logger.info("free browser view delegate")
            LibC.free(native)
        }
    }
}
