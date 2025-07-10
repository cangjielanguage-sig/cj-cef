package cef_test

// import stdx.log.*
// import stdx.logger.*
// import std.env.*
// import std.console.Console
// import std.sync.*
// import std.collection.*
// import cef.core.*
// import cef.config.*
// import cef.ipc.*
// import cef.define.*
// import cef.ffi.{cef_app_t, cef_browser_process_handler_t}

// let logger = getGlobalLogger(("name", "main"))

// main(args: Array<String>): Int32 {
//     let tl = SimpleLogger(Console.stdOut)
//     tl.level = LogLevel.TRACE
//     setGlobalLogger(tl)


//     var config = AppConfig()
//         .browserConfig {
//             config =>
//             // config.setURL("http://www.baidu.com")
//             config.setHTML("html/index.html")
//         }
//         .windowConfig {
//             config => config
//                 .setWidth(800)
//                 .setHeight(600)
//                 .setTitle("CangjieCEF")
//                 .setPopupWindowHeight(600)
//                 .setPopupWindowWidth(800)
//                 .setPopupWindowIcon("icon/icon.png")
//                 .setPopupWindowTitle("CangjieCEFPoupWindow")
//         }
//     var browser_app: BrowserApp
//     var renderer_app: RendererApp
//     var other_app: OtherApp
//     var app_t: CPointer<cef_app_t>

//     var command_line = CommandLine(config.args)

//     let process_type: Int32 = command_line.getProcessType()
//     logger.info("process_type:  ${process_type}")
//     if (process_type == 0) {
//         browser_app = BrowserApp()
//         app_t = browser_app.getCefApp()
//     } else if (process_type == 1) {
//         renderer_app = RendererApp()
//         app_t = renderer_app.getCefApp()
//     } else {
//         other_app = OtherApp()
//         app_t = other_app.getCefApp()
//     }



//     // let app = App(config)

//     // 执行子进程
//     let exit_code = App.executeProcess(config.main_args, app_t)

//     if (exit_code >= 0) {
//         logger.info("Child process started successfully")
//         return exit_code
//     }

//     let init_res = App.initCEF(config.main_args, config.cef_settings, app_t)
//     if (init_res == 0) {
//         logger.error("Failed to initialize CEF")
//         return -1
//     }

//     // 注册js调用分发器
//     IpcMain.register_handler()

//     let browser_view = BrowserView(config)
//     let window = Window(config, browser_view)

//     // 注册js调用函数
//     IpcMain.on(
//         "example_event",
//         {
//             ipc_value =>
//             logger.info("string event received")
//             logger.info("IpcValue: ${ipc_value.getString()}")

//             return Some(IpcValue.createString("hello js string"))
//             // return None 
//         }
//     )

//     // 注册js调用函数
//     IpcMain.on(
//         "example_event_int",
//         {
//             ipcValue =>
//             logger.info("int event received")
//             logger.info("IpcValue int : ${ipcValue.getInt()}")

//             // 调用js
//             var param: IpcValue = IpcValue.createString("hello js")
//             let brow = browser_view
//             browser_view.ipcMainSend(
//                 "call_js",
//                 param,
//                 {
//                     ipcValue =>
//                     logger.info("call_js return")
//                     logger.info(" call_js Value: ${ipcValue.getInt()}")
//                     window.maximize()
//                 }
//             )

//             return Some(IpcValue.createInt(8989899))
//         }
//     )

//     // run_message_loop()
//     // logger.info("Message loop started")
//     // shutdown_cef()
//     App.launch()

//     return 0
// }
