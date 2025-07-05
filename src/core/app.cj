package cef.core

import stdx.log.*
import std.env.*
import cef.ffi.*
import cef.config.*
import cef.ipc.IpcMain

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

public class App {
    private static let log = getGlobalLogger(("name", "App"))
    private let config: AppConfig

    public init(config: AppConfig) {
        this.config = config
    }

    public func initialize() {
         // 执行子进程
        unsafe {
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
                return exit(Int64(exit_code))
            }

            let init_res = initialize_cef(config.main_args.getNativePtr(), config.cef_settings.getNativePtr(), app_t,
                CPointer<Unit>())
            if (init_res == 0) {
                log.error("Failed to initialize CEF")
                return exit(-1)
            }

            // 注册js调用分发器
            IpcMain.register_handler()
        }
    }

    public func launch(): Int32 {
        // 执行子进程
        unsafe {
            run_message_loop()
            log.info("Message loop started")
            shutdown_cef()
            log.info("Message shutdown_cef ended")
        }
        return 0
    } 


}
