#include "browser_view_delegate.h"

int CEF_CALLBACK on_popup_browser_view_created(struct _cef_browser_view_delegate_t *self,
                                               struct _cef_browser_view_t *browser_view,
                                               struct _cef_browser_view_t *popup_browser_view, int is_devtools) {
    LOG_DEBUG("start");
    browser_view_delegate *view_delegate = (browser_view_delegate *)self;

    cef_window_t *window = cef_window_create_top_level(NULL);
    // 设置窗口大小
    cef_size_t size = {800, 600};
    if (view_delegate->height == 0 || view_delegate->width == 0) {
        size.height = 600;
        size.width = 800;
    }
    // print_log("info", "browser_view_delegate.c", "on_popup_browser_view_created", "start 2");
    window->center_window(window, &size);
    window->base.add_child_view(&window->base, &popup_browser_view->base);
    window->show(window);

    // 设置窗口图标
    if (view_delegate->icon_png_path != NULL) {
        set_icon_png(window, view_delegate->icon_png_path);
    }
    // 设置窗口标题
    if (view_delegate->title != NULL) {
        set_title(window, view_delegate->title);
    }
    LOG_DEBUG("end");
    return 1;
}

// 初始化 browser_view_delegate_ref_t
browser_view_delegate *create_browser_view_delegate_t(int width, int height, char *icon_png_path, char *title) {
    browser_view_delegate *view_delegate = (browser_view_delegate *)calloc(1, sizeof(browser_view_delegate));
    view_delegate->cef_browser_view_delegate.base.base.size = sizeof(cef_browser_view_delegate_t);

    view_delegate->cef_browser_view_delegate.on_popup_browser_view_created = on_popup_browser_view_created;
    view_delegate->height = height;
    view_delegate->width = width;
    view_delegate->icon_png_path = strdup(icon_png_path);
    view_delegate->title = strdup(title);
    // printf("create_browser_view_delegate_ref 2222...................\n");
    return view_delegate;
}
