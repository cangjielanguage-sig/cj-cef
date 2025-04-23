package cef.boot

import log.*
import std.env.*
import cef.ffi.*
import cef.core.*
import cef.config.*

// int initialize_cef(void *args, struct _cef_settings_t *settings, cef_app_t *application, void *windows_sandbox_info)
foreign func initialize_cef(
    args: CPointer<Unit>,
    settings: CPointer<cef_settings_t>,
    application: CPointer<cef_app_t>,
    windows_sandbox_info: CPointer<Unit>
): Int32

// int  execute_process(void* args,cef_app_t* application,void* windows_sandbox_info)
foreign func execute_process(
    args: CPointer<Unit>,
    application: CPointer<cef_app_t>,
    windows_sandbox_info: CPointer<Unit>
): Int32

foreign func run_message_loop(): Unit

foreign func shutdown_cef(): Unit


// cef_settings_t* init_settings_t()
foreign func init_settings_t(): CPointer<cef_settings_t>

public class Bootstrap {
    private static let log = getGlobalLogger(("name", "Bootstrap"))
    private let config: AppConfig

    public init(config: AppConfig) {
        this.config = config
    }

    public func launch(): Int32 {
        // 执行子进程
        unsafe {
           var main_args = MainArgs()

           var browser_app: BrowserApp
           var renderer_app: RendererApp
           var other_app: OtherApp
           var app_t: CPointer<cef_app_t>

           var command_line = CommandLine(config.args)

           let process_type = command_line.getProcessType()
            log.info("process_type: {process_type}")
           if (process_type == 0) {
                browser_app = BrowserApp()
                app_t = browser_app.getCefApp()
           } else if (process_type == 1) {
                renderer_app = RendererApp()
                app_t = renderer_app.getCefApp()
           } else {
                other_app = OtherApp()
                app_t = other_app.getCefApp()
           }

            // 执行子进程
           let exit_code = execute_process(config.main_args.getNativePtr(), app_t, CPointer<Unit>())

           if (exit_code >= 0) {
                log.info("Child process started successfully")
                return exit_code
            }

            let init_res = initialize_cef(config.main_args.getNativePtr(), config.cef_settings.getNativePtr(), app_t, CPointer<Unit>())
            if (init_res == 0) {
                log.error("Failed to initialize CEF")
                return -1;
            }

            // 创建窗口
            let window = Window()
            window.setSize(config.window_config.width, config.window_config.height)

            let view_delegate = BrowserViewDelegate(config.window_config.popup_window_width, config.window_config.popup_window_height, 
                config.window_config.popup_window_icon, title: config.window_config.popup_window_title)
            let page_handler = PageHandler()

            let browser_view = BrowserView(page_handler, config.browser_settings, view_delegate)

            window.addChildView(browser_view)
            window.show()

            if (config.browser_config.isLocalFileValue) {
                browser_view.loadHtml(config.browser_config.urlValue)
            } else {
                browser_view.loadURL(config.browser_config.urlValue)
            }

            window.setIcon(config.window_config.icon)
            window.setTitle(config.window_config.title)

            run_message_loop()
            shutdown_cef()
        }
        return 0
    }
}
