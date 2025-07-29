package cef_test

// import stdx.log.*
// import stdx.logger.*
// import std.env.*
// import std.console.Console
// import std.sync.*
// import std.collection.*
// import cef.core.*
// import cef.core.App
// import cef.config.*
// import cef.ipc.*
// import cef.define.*

// let logger = getGlobalLogger(("name", "main"))
// let tl = SimpleLogger(Console.stdOut)


// @IpcMainOn
// func example_event(param: String): String {
//     println("example_event: ${param}")
//     return "hello world cangjie"
// }

// @IpcMainOn
// func send_test_list(param1: Bool, param2: Int32, param3: Float64, param4: String): String {
//     println("send_test_list param1: ${param1}")
//     println("send_test_list param2: ${param2}")
//     println("send_test_list param3: ${param3}")
//     println("send_test_list param4: ${param4}")
//     return "hello world cangjie"
// }



// main(args: Array<String>): Int32 {
//     tl.level = LogLevel.TRACE
//     setGlobalLogger(tl)

//     let hash = App.hashApi()
//     if (hash) {
//         logger.error("App hash: false");
//         return -1;
//     }

//     let config = AppConfig()
//         .browserConfig {
//             config =>
//             // config.setURL("http://www.baidu.com")
//             config.setHTML("html/index.html")
//         }
//         .windowConfig {
//             config => config
//                 .setWidth(800)
//                 .setHeight(600)
//                 .setIcon("icon/icon1.png")
//                 .setTitle("CangjieCEF")
//                 .setPopupWindowHeight(600)
//                 .setPopupWindowWidth(800)
//                 .setPopupWindowIcon("icon/icon1.png")
//                 .setPopupWindowTitle("CangjieCEFPoupWindow")
//         }

//     App.initialize(config)

//     let browser_view = BrowserView(config)
//     let window = Window(config, browser_view)

//     // 注册js调用函数
//     // IpcMain.on(
//     //     "example_event",
//     //     {
//     //         ipc_event =>
//     //         logger.info("string event received")
//     //         match (ipc_event.data) {
//     //             case Some(ipcValue) => logger.info("string event data: ${ipcValue.getString()}")
//     //             case None => logger.info("string event data: None")
//     //         }
//     //         return Some(IpcValue.createString("hello js string"))
//     //         // return None 
//     //     }
//     // )

//     // 注册js调用函数
//     // IpcMain.on(
//     //     "example_event_int",
//     //     {
//     //         ipc_event =>
//     //         logger.info("int event received")
//     //         match (ipc_event.data) {
//     //             case Some(ipcValue) => logger.info("IpcValue int : ${ipcValue.getInt()}")
//     //             case None => logger.info("int event data: None")
//     //         }
//     //         // 调用js
//     //         var param: IpcValue = IpcValue.createString("hello js")
//     //         browser_view.ipcMainSend(
//     //             "call_js",
//     //             data: param,
//     //             callback: {
//     //                 ipc_event =>
//     //                 logger.info("call_js return")
//     //                 let a = match (ipc_event.data) {
//     //                     case Some(ipcValue) => logger.info(" call_js Value: ${ipcValue.getInt()}")
//     //                     case None => logger.info(" call_js Value: None")
//     //                 }
//     //                 window.maximize()
//     //             }
//     //         )
//     //         return Some(IpcValue.createInt(8989899))
//     //     }
//     // )

//     App.launch()

//     return 0
// }
