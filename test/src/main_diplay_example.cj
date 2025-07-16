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
//             config.setHTML("html/display_example.html")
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
//     // let app = App(config)

//     App.initialize(config)

//     let browser_view = BrowserView(config)
//     let window = Window(config, browser_view)

//     // 注册js调用函数
//     IpcMain.on(
//         "request-file-stream",
//         {
//             ipcValue =>
//             let byteArray: Array<Array<Byte>> = [
//                 "hello".toArray(),
//                 "world".toArray()
//             ]

//             for (arr in byteArray) {
//                 // 调用js
//                 var param: IpcValue = IpcValue.createBinary(arr)
//                 browser_view.ipcMainSend(
//                     "file-chunk",
//                     data: Some(param)
//                 )
//             }

//             browser_view.ipcMainSend(
//                 "file-end"
//             )

//             return None
//         }
//     )

//     App.launch()

//     return 0
// }
