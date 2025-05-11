package cef.ipc

// IPC数据类型
public const IPC_Value_Type_IPC_TYPE_BOOL: IPC_Value_Type = 0
public const IPC_Value_Type_IPC_TYPE_INT: IPC_Value_Type = 1
public const IPC_Value_Type_IPC_TYPE_DOUBLE: IPC_Value_Type = 2
public const IPC_Value_Type_IPC_TYPE_STRING: IPC_Value_Type = 3

public type IPC_Value_Type = UInt32

// void* create_ipc_value_int(int value);
// void* create_ipc_value_double(double value);
// void* create_ipc_value_bool(int value);
// void* create_ipc_value_string(char* value);

// int ipc_value_get_int(void* ipc_value);
// double ipc_value_get_double(void* ipc_value);
// char* ipc_value_get_string(void* ipc_value);
// int ipc_value_get_bool(void* ipc_value);

// IPC_Value_Type ipc_value_get_type(void* ipc_value);

foreign func ipc_value_get_type(value: CPointer<Unit>): IPC_Value_Type

foreign func ipc_value_get_int(value: CPointer<Unit>): Int32

foreign func ipc_value_get_bool(value: CPointer<Unit>): Int32

foreign func ipc_value_get_double(value: CPointer<Unit>): Float64

foreign func ipc_value_get_string(value: CPointer<Unit>): CString

foreign func create_ipc_value_int(value: Int32): CPointer<Unit>

foreign func create_ipc_value_double(value: Float64): CPointer<Unit>

foreign func create_ipc_value_bool(value: Int32): CPointer<Unit>

foreign func create_ipc_value_string(value: CString): CPointer<Unit>

public class IpcValue {
    private var native: CPointer<Unit>

    public init(value: CPointer<Unit>) {
        unsafe {
            native = value
        }
    }

    public func getNativePtr(): CPointer<Unit> {
        return native
    }

    public func getType(): IPC_Value_Type {
        unsafe {
            return ipc_value_get_type(native)
        }
    }

    public func getInt(): Int32 {
        unsafe {
            return ipc_value_get_int(native)
        }
    }

    public func getBool(): Bool {
        unsafe {
            let value = ipc_value_get_bool(native)
            return value != 0
        }
    }

    public func getDouble(): Float64 {
        unsafe {
            return ipc_value_get_double(native)
        }
    }

    public func getString(): String {
        unsafe {
            let ptr = ipc_value_get_string(native)
            return ptr.toString()
        }
    }

    public static func createInt(value: Int32): IpcValue {
        let ptr = unsafe { create_ipc_value_int(value) }
        return IpcValue(ptr)
    }

    public static func createDouble(value: Float64): IpcValue {
        let ptr = unsafe { create_ipc_value_double(value) }
        return IpcValue(ptr)
    }

    public static func createBool(value: Bool): IpcValue {
        let c_value: Int32 = if (value) {
            1
        } else {
            0
        }
        let ptr = unsafe { create_ipc_value_bool(c_value) }
        return IpcValue(ptr)
    }

    public static func createString(value: String): IpcValue {
        unsafe {
            let cs = LibC.mallocCString(value)
            let ptr = create_ipc_value_string(cs)
            LibC.free(cs)
            return IpcValue(ptr)
        }
    }
}


//typedef IPC_Value *(*IPC_Main_Handler)(IPC_Value *value);
// void ipc_main_on(const char *event_name, IPC_Main_Handler handler);
foreign func ipc_main_on(event_name: CString, handler: CFunc<(CPointer<Unit>) -> CPointer<Unit>>): Unit

public class IpcMain {
    

    public static func on_js(event_name: String, handler: CFunc<(CPointer<Unit>) -> CPointer<Unit>>) {
        unsafe {
            let cs = LibC.mallocCString(event_name)
            ipc_main_on(cs, handler)
            LibC.free(cs)
        }
    }


}
