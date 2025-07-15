package cef.core

import stdx.log.*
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
    url: CString,
    settings: CPointer<cef_browser_settings_t>,
    extra_info: CPointer<cef_dictionary_value_t>,
    request_context: CPointer<cef_request_context_t>,
    delegate: CPointer<browser_view_delegate>
): CPointer<cef_browser_view_t>
// void load_url(cef_browser_view_t *browser_view, char *url)
foreign func load_url(browser_view: CPointer<cef_browser_view_t>, url: CString): Unit
// void load_file(cef_browser_view_t *browser_view, const char *html);
foreign func load_file(browser_view: CPointer<cef_browser_view_t>, html: CString): Unit
// 发送消息给渲染进程, 调用js， request_id 0， 返回， 1， 无返回
// void ipc_main_send(cef_browser_view_t *browser_view, const char *event_name, void  *value, int request_id);
foreign func ipc_main_send(
    browser: CPointer<cef_browser_view_t>,
    event_name: CString,
    value: CPointer<Unit>,
    request_id: Int32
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

            let c_url = LibC.mallocCString(config.browser_config.urlValue)

            native = browser_view_create(page_handler.getNativePtr(), c_url, config.browser_settings.getNative(),
                CPointer<cef_dictionary_value_t>(), CPointer<cef_request_context_t>(), view_delegate.getNativePtr())

            LibC.free(c_url)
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
    public func ipcMainSend(channel: String, data!: Option<IpcValue> = None, callback!: Option<(args: IpcEvent) -> Unit> = None) {
        unsafe 
        {
            let cs_channel = LibC.mallocCString(channel)
            var returnFlag: Int32 = 0
            match (callback) {
                case Some(callback_v) => 
                    IpcMain.send(channel, callback_v)
                    returnFlag = 1
                    // ipc_main_send(this.native, cs_channel, data.getNativePtr(), 1)
                case None =>
                    returnFlag = 0
                    // ipc_main_send(this.native, cs_channel, data.getNativePtr(), 0)
            }

            match (data) {
                case Some(dataValue) =>
                    ipc_main_send(this.native, cs_channel, dataValue.getNativePtr(), returnFlag)
                case None =>
                    ipc_main_send(this.native, cs_channel, CPointer<Unit>(), returnFlag)
            }
            LibC.free(cs_channel)
        }
    }

    ~init() {
        unsafe {
            logger.info("free browser view")
            LibC.free(native)
        }
    }
}
