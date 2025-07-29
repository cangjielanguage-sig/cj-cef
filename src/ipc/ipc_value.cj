package cef.ipc


// IPC数据类型
public const IPC_Value_Type_BOOL: IPC_Value_Type = 0
public const IPC_Value_Type_INT: IPC_Value_Type = 1
public const IPC_Value_Type_DOUBLE: IPC_Value_Type = 2
public const IPC_Value_Type_STRING: IPC_Value_Type = 3
public const IPC_Value_Type_LIST: IPC_Value_Type = 4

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

foreign func create_ipc_value_binary(data: CPointer<UInt8>, size: Int32): CPointer<Unit>

// void* create_ipc_value_list();
// void* ipc_value_list_add_element(IPC_Value* list, IPC_Value* element);
// int ipc_value_get_element_count(IPC_Value *value);
// void* ipc_value_get_element(IPC_Value *value, int index);
foreign func create_ipc_value_list(): CPointer<Unit>
foreign func ipc_value_list_add_element(list: CPointer<Unit>, element: CPointer<Unit>): CPointer<Unit>
foreign func ipc_value_get_element_count(value: CPointer<Unit>): Int32
foreign func ipc_value_get_element(value: CPointer<Unit>, index: Int32): CPointer<Unit>

public class IpcValue {
    private var native: CPointer<Unit>

    public init() {
        unsafe {
            native = CPointer<Unit>()
        }
    }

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

    public func isNotNull(): Bool {
        unsafe {
            return native.isNotNull()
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

    public static func createBinary(data: Array<Byte>): IpcValue {
        unsafe {
            let len = data.size
            // var ptr = LibC.malloc<UInt8>(count: len)
            var cptrHandle: CPointerHandle<UInt8> = acquireArrayRawData(data)
            var cptr: CPointer<UInt8> = cptrHandle.pointer

            let ptr = create_ipc_value_binary(cptr, Int32(len));

            releaseArrayRawData(cptrHandle)

            return IpcValue(ptr)
        }
    }

    public static func createList(): IpcValue {
        unsafe {
            return IpcValue(create_ipc_value_list())
        }
    }

    public func listAddElement(value: IpcValue): IpcValue {
        unsafe {
            return IpcValue(ipc_value_list_add_element(native, value.getNativePtr()))
        }
    }

    public func getElementCount(): Int32 {
        unsafe {
            return ipc_value_get_element_count(native)
        }
    }

    public func getElement(index: Int32): IpcValue {
        unsafe {
            return IpcValue(ipc_value_get_element(native, index))
        }
    }

    public func listAddInt(value: Int32) {
        listAddElement(createInt(value))
    }

    public func listAddFloat(value: Float64) {
        listAddElement(createDouble(value))
    }

    public func listAddString(value: String) {
        listAddElement(createString(value))
    }

    public func listAddBool(value: Bool) {
        listAddElement(createBool(value))
    }
   
}


public enum CallType {
    | CALLTOBACK | CALLNOBACK | CALLBACK        // js调用需要返回，js调用不需要返回， js回调
}


public class IpcEvent {
    public var eventName: String
    public var callType:  CallType
    public var data: IpcValue

    public init(eventName: String, callType: CallType, data: IpcValue) {
        this.eventName = eventName
        this.callType = callType
        this.data = data
    }
}

