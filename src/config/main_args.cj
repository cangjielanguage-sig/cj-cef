package cef.config

//  void* init_main_args(int argc, char* argv[])
foreign func init_main_args(argc: Int32, argv: CPointer<CString>): CPointer<Unit>

public class MainArgs {
    private var native: CPointer<Unit>

    public init(args: Array<String>) {
        // 初始化主参数
        let argc = Int32(args.size)
        unsafe {
            let p = unsafe { LibC.malloc<CString>(count: args.size) }
            for ((i, str) in args.iterator().enumerate()) {
                let s = LibC.mallocCString(str)
                (p + i).write(s)
            }

            native = init_main_args(argc, p)

            // 析构c端参数
            for (i in 0..args.size) {
                let s = (p + i).read()
                LibC.free(s)
            }
            LibC.free(p)
        }
    }

    public func getNativePtr(): CPointer<Unit> {
        return native
    }

    ~init() {
        unsafe {
            LibC.free(native)
        }
    }

}