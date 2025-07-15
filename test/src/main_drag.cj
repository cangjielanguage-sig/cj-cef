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
//             config.setHTML("html/drag_test.html")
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
//                 .set_is_frameless(true)
//         }
//     // let app = App(config)

//     App.initialize(config)

//     let browser_view = BrowserView(config)
//     let window = Window(config, browser_view)

//     // 注册js调用函数
//     IpcMain.on(
//         "close_window",
//         {
//             ipc_value =>
//             logger.info("close event received")
//             // logger.info("IpcValue: ${ipc_value.getString()}")
//             window.close()
//             return None 
//         }
//     )

   

//     App.launch()

//     return 0
// }
