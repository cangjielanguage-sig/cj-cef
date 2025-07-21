package cef.core

import stdx.log.*

import cef.ffi.{cef_window_delegate_t, cef_browser_view_t}

@C
public struct _window_delegate {
    public var cef_window_delegate: cef_window_delegate_t = cef_window_delegate_t()
    public var browser_view: CPointer<cef_browser_view_t> = CPointer<cef_browser_view_t>()
    public var width: Int32 = 800;
    public var height: Int32 = 600;
    public var iocn_png_path: CString = CString(CPointer<UInt8>())
    public var title: CString = CString(CPointer<UInt8>())
    public var is_frameless: Int32 = 0
    public var is_devtools: Int32 = 0
}

public type window_delegate = _window_delegate

// window_delegate *create_window_delegate(cef_browser_view_t *browser_view, int width, int heigth, char *icon_png_path, char *title, 
//                                                 int is_frameless, int is_devtools);

foreign func create_window_delegate(browser_view: CPointer<cef_browser_view_t>, width: Int32, height: Int32,
    iocn_png_path: CString, title: CString, is_frameless: Int32, is_devtools: Int32): CPointer<window_delegate>

public class WindowDelegate {
    // static let logger = getGlobalLogger(("name", "WindowDelegate"))
    private var native: CPointer<window_delegate>
    public init(browser_view: BrowserView, width: Int32, height: Int32, iocn_png_path: String, title: String,
        is_frameless: Bool, is_devtools: Bool) {
        unsafe {
            // 创建window_delegate
            let c_title = LibC.mallocCString(title)
            let c_ocn_png_path = LibC.mallocCString(iocn_png_path)

            let frameless: Int32 = if (is_frameless) {
                1
            } else {
                0
            }

            let devtools: Int32 = if (is_devtools) {
                1
            } else {
                0
            }

            native = create_window_delegate(browser_view.getNativePtr(), width, height, c_ocn_png_path, c_title, frameless, devtools)

            LibC.free(c_ocn_png_path)
            LibC.free(c_title)
        }
    }

    public func getNativePtr(): CPointer<window_delegate> {
        return native
    }

    ~init() {
    }
}
