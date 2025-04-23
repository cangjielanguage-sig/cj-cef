package cef_test

import log.*
import logger.*
import std.env.*
import std.console.Console

import cef.boot.Bootstrap
import cef.config.AppConfig

main(args: Array<String>): Int32 {
    let tl = SimpleLogger(Console.stdOut)
    tl.level = LogLevel.TRACE
    setGlobalLogger(tl)

    let logger = getGlobalLogger(("name", "main"))

    var config = AppConfig()
        .browserConfig {config => 
            config.setURL("http://www.baidu.com")
            // config.setHTML("html/index.html")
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

    Bootstrap(config).launch()

    return 0
}
