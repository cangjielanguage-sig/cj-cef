package cef.config

import cef.ffi.{cef_main_args_t, cef_settings_t, cef_browser_settings_t}

// 应用配置， 包含浏览器，窗口， 插件等配置，  
public class AppConfig {
    public var args: Array<String>
    // cef 设置
    public var main_args: MainArgs
    public var cef_settings: CefSettings               
    public var browser_settings: BrowserSettings

    // 自定义配置
    public var window_config: WindowConfig
    public var browser_config: BrowserConfig

    public init(args: Array<String>) {
        this.args = args
        main_args = MainArgs(args)
        cef_settings = CefSettings()
        browser_settings = BrowserSettings()

        window_config = WindowConfig()
        browser_config = BrowserConfig()


    }

    public func browserConfig(block: (BrowserConfig) -> Unit): AppConfig {
        block(this.browser_config)
        this
    }

    public func windowConfig(block: (WindowConfig) -> Unit): AppConfig {
        block(this.window_config)
        this
    }
}
