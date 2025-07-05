// #include "cef_c_wrapper.h"


// // 单独注册进程通信回调。

// // #pragma comment(linker, "/subsystem:windows /entry:mainCRTStartup")

// cef_browser_view_t *g_browseer;

// IPC_Value *handle_example_event(IPC_Value *value) {
//     format_output_log("info", __FILE__, __LINE__, __FUNCTION__, "call ");
//     IPC_Value_Type type = value->type;
//     format_output_log("info", __FILE__, __LINE__, __FUNCTION__, "call value type is %d", type);

//     format_output_log("info", __FILE__, __LINE__, __FUNCTION__, "call value type is %s", value->value.String);

//     IPC_Value *response = (IPC_Value *)malloc(sizeof(IPC_Value));
//     ipc_value_set_string(response, "hello world");

//     format_output_log("info", __FILE__, __LINE__, __FUNCTION__, "call value return");
//     return response;
// }

// // js回调
// void ipc_renderer_callback(IPC_Value *value) {
//     format_output_log("info", __FILE__, __LINE__, __FUNCTION__, "ipc_renderer_callback %d", value->value.Int);
// }

// IPC_Value *handle_example_event_int(IPC_Value *value) {
//     format_output_log("info", __FILE__, __LINE__, __FUNCTION__, "call ");
//     IPC_Value_Type type = value->type;
//     format_output_log("info", __FILE__, __LINE__, __FUNCTION__, "call value type is %d", type);

//     format_output_log("info", __FILE__, __LINE__, __FUNCTION__, "call value is %d", value->value.Int);

//     // 调用js测试
//     IPC_Value *param = (IPC_Value *)malloc(sizeof(IPC_Value));
//     ipc_value_set_string(param, "hello js");
//     cef_browser_t *browser = g_browseer->get_browser(g_browseer);
//     _ipc_main_send(browser, "call_js", param, ipc_renderer_callback);

//     IPC_Value *response = (IPC_Value *)malloc(sizeof(IPC_Value));
//     response->type = IPC_TYPE_INT;
//     response->value.Int = 888;
//     format_output_log("info", __FILE__, __LINE__, __FUNCTION__, "call value return");
//     return response;
// }

// int main(int argc, char *argv[]) {
//     // 初始化主参数
//     void *args = init_main_args(argc, argv);

//     browser_app *browser = NULL;
//     renderer_app *renderer = NULL;
//     other_app *other = NULL;
//     cef_app_t *app_t = NULL;

//     // 初始化命令行参数，获取进程类型
//     cef_command_line_t *command_line = command_line_create();
//     command_line_init(command_line, argc, argv);

//     int process_type = command_line_process_type(command_line);
//     if (process_type == 0) {
//         // 初始化browser app
//         browser = browser_app_create();
//         app_t = &browser->cef_app;
//     } else if (process_type == 1) {
//         // printf("render process ------------------------------------------+++++++++++++++++++++++++++");
//         renderer = renderer_app_create();
//         app_t = &renderer->cef_app;
//     } else {
//         // printf("other process ------------------------------------------+++++++++++++++++++++++++++++");
//         other = other_app_create();
//         app_t = &other->cef_app;
//     }

//     // 执行子进程， 主进程启动后，执行到此方法时，此方法会立即返回 -1
//     int exit_code = execute_process(args, app_t, NULL);
//     printf("execute_process code %d\n", exit_code);
//     if (exit_code >= 0) {
//         free(args);
//         return exit_code;
//     }

//     // 初始化cef 设置
//     cef_settings_t *settings = init_settings_t();

//     // 初始化cef
//     int res = initialize_cef(args, settings, &browser->cef_app, NULL);
//     if (res == 0) {
//         printf("initialize_cef faild\n");
//         return 0;
//     }

//     // 初始化browser_settings
//     cef_browser_settings_t *browser_settings = init_browser_settings();

//     // 创建窗口
//     cef_window_t *window = window_create_top_level(NULL);
//     cef_size_t size = {800, 600};
//     window->center_window(window, &size);
//     printf("cef_window_t create success-----------------");
//     browser_view_delegate *view_delegate;
//     page_handler *page;
//     cef_browser_view_t *browser_view;

//     view_delegate = create_browser_view_delegate(800, 600, "icon/icon.png", NULL);
//     printf("view_delegate create success-----------------\n");
//     page = create_page_handler();

//     browser_view = browser_view_create(page, browser_settings, NULL, NULL, view_delegate);
//     g_browseer = browser_view;
//     printf("browser_view ref count-----------------%d\n",
//            browser_view->base.base.has_at_least_one_ref(&browser_view->base.base));
//     // window_delegate_ref_t *window_delegate = create_window_delegate_ref(browser_view, -1, -1, 800, 600);
//     // window_delegate->ref_count.add_ref(&window_delegate->ref_count);
//     // cef_window_t *window = window_create_top_level(&window_delegate->cef_window_delegate);
//     // printf("browser_view create success-----------------\n");
//     // window->base.add_child_view(&window->base, &browser_view->base);
//     set_window_child_view(window, browser_view);
//     window->show(window);

//     set_window_title(window, "cef_c_wrapper");
//     set_window_icon_png(window, "icon/icon.png");

//     // 加载url
//     // load_url(browser_view, "http://www.baidu.com");

//     // 加载html
//     cef_scheme_handler_factory_t *scheme_factory = create_http_scheme_factory();
//     register_scheme_http(scheme_factory);
//     load_file(browser_view, "html/index.html");

//     // 注册事件处理
//     _ipc_main_on("example_event", handle_example_event);
//     _ipc_main_on("example_event_int", handle_example_event_int);

//     run_message_loop();


//     printf("log: shutdown_cef11...................\n");

//     // 清理资源
//     free(args);
//     free(settings);
//     free(browser);
//     free(renderer);
//     free(other);
//     window->base.base.base.release(&window->base.base.base);
//     browser_view->base.base.release(&browser_view->base.base);
//     free(view_delegate);
//     free(page);
//     free(command_line);
//     free(scheme_factory);

//     shutdown_cef();
//     return 0;
// }
