package cef_test.ipc

import log.*
import logger.*

import cef.core.BrowserView
import cef.ipc.*
import cef.define.*

public class IpcTest {
    private browser_view: BrowserView

    public init(browser_view: BrowserView) {
        this.browser_view = browser_view
    }

    @IpcMainOn
    func handle_example_event(event: CPointer<Unit>) {
        logger.info("Example event received")
        let ipc_value = IpcValue(event)
        logger.info("IpcValue: {0}", ipc_value.getString())

        return IpcValue.create("hello world")
    }
}
