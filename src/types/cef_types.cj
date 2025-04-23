package cef.types

// // cef_thread_id_t >>>>>>>>>>---------------------------------------------------------------------------

// // The main thread in the browser. This will be the same as the main
// // application thread if CefInitialize() is called with a
// // CefSettings.multi_threaded_message_loop value of false. Do not perform
// // blocking tasks on this thread. All tasks posted after
// // CefBrowserProcessHandler::OnContextInitialized() and before CefShutdown()
// // are guaranteed to run. This thread will outlive all other CEF threads.
// public const cef_thread_id_t_TID_UI: cef_thread_id_t = 0

// //
// // Used for blocking tasks like file system access where the user won't
// // notice if the task takes an arbitrarily long time to complete. All tasks
// // posted after CefBrowserProcessHandler::OnContextInitialized() and before
// // CefShutdown() are guaranteed to run.
// public const cef_thread_id_t_TID_FILE_BACKGROUND: cef_thread_id_t = 1

// //
// // Used for blocking tasks like file system access that affect UI or
// // responsiveness of future user interactions. Do not use if an immediate
// // response to a user interaction is expected. All tasks posted after
// // CefBrowserProcessHandler::OnContextInitialized() and before CefShutdown()
// // are guaranteed to run.
// // Examples:
// // - Updating the UI to reflect progress on a long task.
// // - Loading data that might be shown in the UI after a future user
// //   interaction.
// public const cef_thread_id_t_TID_FILE_USER_VISIBLE: cef_thread_id_t = 2

// //
// // Used for blocking tasks like file system access that affect UI
// // immediately after a user interaction. All tasks posted after
// // CefBrowserProcessHandler::OnContextInitialized() and before CefShutdown()
// // are guaranteed to run.
// // Example: Generating data shown in the UI immediately after a click.
// public const cef_thread_id_t_TID_FILE_USER_BLOCKING: cef_thread_id_t = 3

// //
// // Used to launch and terminate browser processes.
// public const cef_thread_id_t_TID_PROCESS_LAUNCHER: cef_thread_id_t = 4

// //
// // Used to process IPC and network messages. Do not perform blocking tasks on
// // this thread. All tasks posted after
// // CefBrowserProcessHandler::OnContextInitialized() and before CefShutdown()
// // are guaranteed to run.
// public const cef_thread_id_t_TID_IO: cef_thread_id_t = 5

// //
// // The main thread in the renderer. Used for all WebKit and V8 interaction.
// // Tasks may be posted to this thread after
// // CefRenderProcessHandler::OnWebKitInitialized but are not guaranteed to
// // run before sub-process termination (sub-processes may be killed at any
// // time without warning).
// public const cef_thread_id_t_TID_RENDERER: cef_thread_id_t = 6


