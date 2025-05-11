package cef_test

import log.*
import logger.*
import std.env.*
import std.console.Console
import cef.core.*
import cef.config.*
import cef.ipc.*
import cef.define.*

let logger = getGlobalLogger(("name", "main"))

@C
func handle_example_event(event: CPointer<Unit>): CPointer<Unit> {
    logger.info("Example event received")
    let ipc_value = IpcValue(event)
    logger.info("IpcValue: ${ipc_value.getString()}")

    let return_value = IpcValue.createString("hello world")
    return return_value.getNativePtr()
}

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

    var browser_view = BrowserView(config)
    var window = Window(config, browser_view)

    IpcMain.on_js("example_event", handle_example_event)

    app.launch()

    return 0
}
