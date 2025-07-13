package cef.core

import stdx.log.*
import std.env.*
import std.collection.*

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


// 版本api校验, 0 表示不兼容， 1 兼容
//  int hash_api();
foreign func hash_api(): Int32

public class App {
    private static let log = getGlobalLogger(("name", "App"))
    // private let config: AppConfig

    // private static var browser_app: BrowserApp = BrowserApp(CPointer<browser_app>())
    // private static var renderer_app: RendererApp = RendererApp(CPointer<renderer_app>())
    private static var browserList = ArrayList<BrowserApp>()
    private static var rendererList = ArrayList<RendererApp>()
    private static var utilityList = ArrayList<UtilityApp>()
    private static var gpuList = ArrayList<GpuApp>()
    private static var otherList = ArrayList<OtherApp>()
    // private static var other_app: OtherApp = OtherApp(CPointer<other_app>())
    private static var app_t: CPointer<cef_app_t> = CPointer<cef_app_t>()
    private static var command_line: CommandLine = CommandLine(CPointer<cef_command_line_t>())

    // public init(config: AppConfig) {
    //     this.config = config
    // }

    public static func hashApi(): Bool{
        unsafe { 
            let hash = hash_api()
            if (hash != 0) {
                return false
            }
            return true
        }
    }

    public static func initialize(config: AppConfig) {
        try {
            // 执行子进程
            unsafe {
                command_line = CommandLine(config.args)

                let process_type = command_line.getProcessType()
                log.info("process_type: ${process_type}")
                if (process_type == 0) {
                    let browser_app = BrowserApp()
                    app_t = browser_app.getCefApp()
                    browserList.add(browser_app)
                } else if (process_type == 1) {
                    let renderer_app = RendererApp()
                    app_t = renderer_app.getCefApp()
                    rendererList.add(renderer_app)
                } else if (process_type == 2) {
                    let utility_app = UtilityApp()
                    app_t = utility_app.getCefApp()
                    utilityList.add(utility_app)
                } else if (process_type == 3) {
                    let gpu_app = GpuApp()
                    app_t = gpu_app.getCefApp()
                    gpuList.add(gpu_app)
                } else {
                    let other_app = OtherApp()
                    app_t = other_app.getCefApp()
                    otherList.add(other_app)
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
        } catch (e: Exception) {
            log.error("Error: {e}")
        }
    }

    public static func executeProcess(main_args: MainArgs, app: CPointer<cef_app_t>) {
        return unsafe { execute_process(main_args.getNativePtr(), app, CPointer<Unit>()) }
    }

    public static func initCEF(main_args: MainArgs, cef_settings: CefSettings, app: CPointer<cef_app_t>) {
        return unsafe { initialize_cef(main_args.getNativePtr(), cef_settings.getNativePtr(), app, CPointer<Unit>()) }
    }

    public static func launch(): Int32 {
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
