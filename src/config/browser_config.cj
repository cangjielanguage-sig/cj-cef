package cef.config


public class BrowserConfig {
    private var url: String = "about:blank"
    private var isLocalFile: Bool = false

    public func setURL(url: String) {
        this.url = url
        this.isLocalFile = false
    }

    public func setHTML(html: String) {
        this.url = html
        this.isLocalFile = true
    }

    public prop urlValue: String {
        get() { url}
    }

    public prop isLocalFileValue: Bool {
        get() { isLocalFile}
    }
}