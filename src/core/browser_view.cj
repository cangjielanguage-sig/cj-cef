package cef.core

import log.*
import std.env.*
import cef.ffi.*
import cef.config.*
import cef.ipc.*

// cef_browser_view_t *browser_view_create(page_handler *page,
//                                                              const struct _cef_browser_settings_t *settings,
//                                                              struct _cef_dictionary_value_t *extra_info,
//                                                              struct _cef_request_context_t *request_context,
//                                                              browser_view_delegate *delegate)
foreign func browser_view_create(
    page: CPointer<page_handler>,
    settings: CPointer<cef_browser_settings_t>,
    extra_info: CPointer<cef_dictionary_value_t>,
    request_context: CPointer<cef_request_context_t>,
    delegate: CPointer<browser_view_delegate>
): CPointer<cef_browser_view_t>
// void load_url(cef_browser_view_t *browser_view, char *url)
foreign func load_url(browser_view: CPointer<cef_browser_view_t>, url: CString): Unit
// void load_file(cef_browser_view_t *browser_view, const char *html);
foreign func load_file(browser_view: CPointer<cef_browser_view_t>, html: CString): Unit
// void ipc_main_send(cef_browser_t *browser, const char *event_name, IPC_Value *value, void (*callback)(IPC_Value *value));
foreign func ipc_main_send(
    browser: CPointer<cef_browser_view_t>,
    event_name: CString,
    value: CPointer<Unit>,
    callback: CFunc<(CPointer<Unit>) -> Unit>
): Unit

public class BrowserView {
    static let logger = getGlobalLogger(("name", "BrowserView"))
    private var native: CPointer<cef_browser_view_t>
    private var config: AppConfig
    private var view_delegate: BrowserViewDelegate
    private var page_handler: PageHandler

    // public init(page_handler: PageHandler, browser_settings: BrowserSettings, view_delegate: BrowserViewDelegate) {
    //     unsafe {
    //         native = browser_view_create(page_handler.getNativePtr(), browser_settings.getNative(),
    //             CPointer<cef_dictionary_value_t>(), CPointer<cef_request_context_t>(), view_delegate.getNativePtr())
    //     }
    // }

     public init(config: AppConfig) {
        this.config = config
        unsafe {
            view_delegate = BrowserViewDelegate(config.window_config.popup_window_width, config.window_config.popup_window_height, 
                config.window_config.popup_window_icon, title: config.window_config.popup_window_title)
            page_handler = PageHandler()

            native = browser_view_create(page_handler.getNativePtr(), config.browser_settings.getNative(),
                CPointer<cef_dictionary_value_t>(), CPointer<cef_request_context_t>(), view_delegate.getNativePtr())
        }
    }

    public func loadURL(url: String) {
        unsafe {
            let url_cs = LibC.mallocCString(url)
            load_url(native, url_cs)
            LibC.free(url_cs)
        }
    }

    // 路径相对于可执行程序路径
    public func loadHtml(html: String) {
        unsafe {
            CefSchemeHandlerFactory().registerSchemeHttp()
            let html_cs = LibC.mallocCString(html)
            load_file(native, html_cs)
            LibC.free(html_cs)
        }
    }

    public func getNativePtr(): CPointer<cef_browser_view_t> {
        return native
    }

    // 调用js 函数
    public func ipcMainSend(channel: String, data: IpcValue, callback!: CFunc<(CPointer<Unit>) -> Unit> = CFunc<(CPointer<Unit>) -> Unit>(CPointer<Unit>())) {
        unsafe {
            let cs_channel = LibC.mallocCString(channel)
            ipc_main_send(this.native, cs_channel, data.getNativePtr(), callback)
        }
    }

    ~init() {
        unsafe {
            LibC.free(native)
        }
    }
}
