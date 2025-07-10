package cef.core

import cef.ffi.cef_command_line_t

// 创建命令行结构
// CEF_C_WRAPPER_EXPORT cef_command_line_t *command_line_create();
foreign func command_line_create(): CPointer<cef_command_line_t>
// 初始化
// CEF_C_WRAPPER_EXPORT void command_line_init(cef_command_line_t *command_line, int argc, char *argv[]);
foreign func command_line_init(command_line: CPointer<cef_command_line_t>, argc: Int32, argv: CPointer<CString>): Unit
// 判断进程类型
// mian 0
// redderer 1
// utility 2
// gpu-process 3
// other 4
// CEF_C_WRAPPER_EXPORT int command_line_process_type(cef_command_line_t *command_line);
foreign func command_line_process_type(command_line: CPointer<cef_command_line_t>): Int32

public class CommandLine {
    private var native: CPointer<cef_command_line_t>

    public init(native: CPointer<cef_command_line_t>) {
        this.native = native
    }

    public init(args: Array<String>) {
        unsafe {
            native = command_line_create()
        }
        // 初始化主参数
        let argc = Int32(args.size)
        unsafe {
            let p = unsafe { LibC.malloc<CString>(count: args.size) }
            for ((i, str) in args.iterator().enumerate()) {
                let s = LibC.mallocCString(str)
                (p + i).write(s)
            }

            command_line_init(native, argc, p)

            // 析构c端参数
            for (i in 0..args.size) {
                let s = (p + i).read()
                LibC.free(s)
            }
            LibC.free(p)
        }
    }


    public func getProcessType(): Int32 {
        let process_type = unsafe { command_line_process_type(native) }
        return process_type
    }

    public func getNative(): CPointer<cef_command_line_t> {
        return native
    }

    ~init() {
        unsafe {
            LibC.free(native)
        }
    }
}
