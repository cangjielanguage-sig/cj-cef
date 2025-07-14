package cef.config

public class WindowConfig {
    public var width: Int32 = 800
    public var height: Int32 = 600
    public var title: String = "CangjieCEF"
    public var icon: String = "icon/icon.png"
    public var is_frameless = false

    public var popup_window_width: Int32 = 800
    public var popup_window_height: Int32 = 600
    public var popup_window_title: String = "CangjieCEF"
    public var popup_window_icon: String = "icon/icon.png"

    public func setWidth(width: Int32): WindowConfig {
        this.width = width
        return this
    }

    public func setHeight(height: Int32): WindowConfig {
        this.height = height
        return this
    }

    public func setTitle(title: String): WindowConfig {
        this.title = title
        return this
    }

    public func setIcon(icon: String): WindowConfig {
        this.icon = icon
        return this
    }

    public func setPopupWindowWidth(width: Int32): WindowConfig {
        this.popup_window_width = width
        return this
    }

    public func setPopupWindowHeight(height: Int32): WindowConfig {
        this.popup_window_height = height
        return this
    }

    public func setPopupWindowTitle(title: String): WindowConfig {
        this.popup_window_title = title
        return this
    }

    public func setPopupWindowIcon(icon: String): WindowConfig {
        this.popup_window_icon = icon
        return this
    }

    public func set_is_frameless(is_frameless: Bool) {
        this.is_frameless = is_frameless
        return this
    }

}