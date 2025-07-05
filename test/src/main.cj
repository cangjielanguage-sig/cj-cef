package cef_test

import stdx.log.*
import stdx.logger.*
import std.env.*
import std.console.Console
import std.sync.*
import std.collection.*


import cef.core.*
import cef.config.*
import cef.ipc.*
import cef.define.*


let logger = getGlobalLogger(("name", "main"))


main(args: Array<String>): Int32 {
    let tl = SimpleLogger(Console.stdOut)
    tl.level = LogLevel.TRACE
    setGlobalLogger(tl)

    var config = AppConfig()
        .browserConfig {
            config =>
            // config.setURL("http://www.baidu.com")
            config.setHTML("html/index.html")
        }
        .windowConfig {
            config => config
                .setWidth(800)
                .setHeight(600)
                .setTitle("CangjieCEF")
                .setPopupWindowHeight(600)
                .setPopupWindowWidth(800)
                .setPopupWindowIcon("icon/icon.png")
                .setPopupWindowTitle("CangjieCEFPoupWindow")
        }

    let app = App(config)
    app.initialize()

    let browser_view = BrowserView(config)
    var window = Window(config, browser_view)

    // 注册js调用函数
    IpcMain.on("example_event", {ipc_value => 
        logger.info("string event received")
        logger.info("IpcValue: ${ipc_value.getString()}")

        return Some(IpcValue.createString("hello js string"))
        // return None 
    })


    // 注册js调用函数
    IpcMain.on("example_event_int", {ipcValue =>
        logger.info("int event received")
        logger.info("IpcValue int : ${ipcValue.getInt()}")

        // 调用js
        var param: IpcValue = IpcValue.createString("hello js")
        let brow = browser_view
        browser_view.ipcMainSend("call_js", param, {ipcValue =>
            logger.info("call_js return")
            logger.info(" call_js Value: ${ipcValue.getInt()}")
        })

        return Some(IpcValue.createInt(8989899))
    })
    


    app.launch()
    
    return 0
}
