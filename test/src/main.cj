package cef_test

import stdx.log.*
import stdx.logger.*
import std.env.*
import std.console.Console
import std.sync.*
import std.collection.*
import std.time.MonoTime
import cef.core.*
import cef.core.App
import cef.config.*
import cef.ipc.*
import cef.define.*

let logger = getGlobalLogger(("name", "main"))
let tl = SimpleLogger(Console.stdOut)

main(args: Array<String>): Int32 {
    tl.level = LogLevel.TRACE
    setGlobalLogger(tl)

    let hash = App.hashApi()
    if (hash) {
        logger.error("App hash: false");
        return -1;
    }

    let config = AppConfig()
        .browserConfig {
            config =>
            // config.setURL("http://www.baidu.com")
            config.setHTML("html/index.html")
        }
        .windowConfig {
            config => config
                .setWidth(800)
                .setHeight(600)
                .setIcon("icon/icon1.png")
                .setTitle("CangjieCEF")
                .setPopupWindowHeight(600)
                .setPopupWindowWidth(800)
                .setPopupWindowIcon("icon/icon1.png")
                .setPopupWindowTitle("CangjieCEFPoupWindow")
        }

    App.initialize(config)

    let browser_view = BrowserView(config)
    let window = Window(config, browser_view)

    // 注册js调用函数
    @IpcMainOn
    let example_event = {
        param: String =>
        println("example_event: ${param}")

        // 调用js
        @IpcMainSend[browser_view, 100: Int32, "test12345": String, false: Bool]
        let call_js4 = {
            parm1: Bool, parm2: Int32, parm3: String =>
            println("call_js4 param1: ${parm1}")
            println("call_js4 param2: ${parm2}")
            println("call_js4 param3: ${parm3}")
        }

        // @IpcMainSend[browser_view]
        // let call_js5 = { =>
        //     println("call_js5 ")
        // }

        return "hello world cangjie"
    }

    // 注册js调用函数
    // @IpcMainOn
    // let send_test_list = {
    //     param1: Bool, param2: Int32, param3: Float64, param4: String =>
    //     println("send_test_list param1: ${param1}")
    //     println("send_test_list param2: ${param2}")
    //     println("send_test_list param3: ${param3}")
    //     println("send_test_list param4: ${param4}")
    //     return "hello world cangjie"
    // }

    // // 无参数，无返回值调用
    // @IpcMainOn
    // let example_event_no = {
    //     =>
    //     println("example_event_no")
    // }

    // // 无参，有返回值
    // @IpcMainOn
    // let example_event2 = { =>
    //     println("example_event_no param back")
    //     return 9000
    // }

    App.launch()

    return 0
}
