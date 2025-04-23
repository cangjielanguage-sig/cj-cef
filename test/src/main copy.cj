package cef_test

// import log.*
// import logger.*
// import std.console.Console
// import cef.boot.Bootstrap
// import cef.config.*
// import cef.ffi.*

// foreign func browser_app_create(): CPointer<browser_view>
// // cef_settings_t* init_settings_t()
// foreign func init_settings_t(): CPointer<cef_settings_t>

// foreign func initialize_cef(
//     args: CPointer<Unit>,
//     settings: CPointer<cef_settings_t>,
//     application: CPointer<cef_app_t>
// ): Int32

// foreign func execute_process(
//     args: CPointer<Unit>,
//     application: CPointer<cef_app_t>,
//     windows_sandbox_info: CPointer<Unit>
// ): Int32

// foreign func init_main_args(argc: Int32, argv: CPointer<CString>): CPointer<Unit>

// unsafe main(args: Array<String>): Int32 {
//     let tl = SimpleLogger(Console.stdOut)
//     tl.level = LogLevel.TRACE
//     setGlobalLogger(tl)

//     var config = AppConfig().browser_config {
//         bc => bc.url = "http://www.baidu.com"
//     }

//     var main_args = CPointer<Unit>()

//     let argc = Int32(args.size)
//     unsafe {
//         let p = unsafe { LibC.malloc<CString>(count: args.size) }
//         for ((i, str) in args.iterator().enumerate()) {
//             let s = LibC.mallocCString(str)
//             (p + i).write(s)
//         }

//         main_args = init_main_args(argc, p)

//         // 析构c端参数
//         for (i in 0..args.size) {
//             let s = (p + i).read()
//             LibC.free(s)
//         }
//         LibC.free(p)
//     }
//     let browser_view_p = browser_app_create()

//     let pres = execute_process(main_args, CPointer<cef_app_t>(), CPointer<Unit>())
//     println("execute_process res ${pres}")
//     if (pres >= 0) {
//         return 0
//     }

//     // println("handler size ${pro.base.size}")
//     println("app size ${browser_view_p.read().cef_app.base.size}")
//     var settings_ptr = LibC.malloc<cef_settings_t>()
//     settings_ptr.write(config.settings)

//     // var settings = init_settings_t()
//     // var setting_t: cef_settings_t = settings.read()
//     // setting_t.log_severity = 1 // 设置为详细日志
//     // setting_t.no_sandbox = 2 // 关闭子进程沙盒
//     // settings.write(setting_t)
//     println("cef_string size ${sizeOf<cef_string_t>()}")
//     println("cef_setting_size ${sizeOf<cef_settings_t>()}")
//     var settings = LibC.malloc<cef_settings_t>()
//     var setting_t: cef_settings_t = settings.read()
//     setting_t.size = sizeOf<cef_settings_t>()
//     settings.write(setting_t)

//     let res = initialize_cef(main_args, settings, CPointer<cef_app_t>(browser_view_p))
//     println("initialize_cef res ${res}")
//     if (res == 0) {
//         println("Failed to initialize CEF")
//         LibC.free(settings_ptr)
//         return 0
//     }

//     Bootstrap(config).launch()

//     return 0
// }
