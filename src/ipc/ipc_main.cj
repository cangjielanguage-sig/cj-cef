package cef.ipc

import std.collection.*

// js 调用函数
let jsCallRegistryMap = HashMap<String, (args: IpcEvent) -> Option<IpcValue>>()             // 需要返回值， 包含js 调用函数
// js 回调函数
let jsCallbackRegistryMap = HashMap<String, (args: IpcEvent) -> Unit>()

// typedef IPC_Value *(*on_main_process_message_handler)(char *event_name, int call_type, IPC_Value *args);
// 注册js调用消息分发器
//  void set_main_process_message_handeler(on_main_process_message_handler on_handler);
/**
 * js 调用统一接口, 根据函数名称和掉哟个类型来分发函数， 此函数需要实现
 * event_name: 调用函数名
 * call_type: js调用{ 0， 不需要返回； 1: 需要返回 }， js 回调：{2， 不需要返回}
 * args: 返回参数
 */
foreign func set_main_process_message_handeler(
    on_handler: CFunc<(event_name: CString, call_type: Int32, args: CPointer<Unit>) -> CPointer<Unit>>): Unit

// js调用消息分发器
@C
func on_main_process_message_handler_impl(event_name: CString, call_type: Int32, args: CPointer<Unit>): CPointer<Unit> {
    let callType: CallType = match (call_type) {
        case 0 => CallType.CALLNOBACK
        case 1 => CallType.CALLTOBACK
        case 2 => CallType.CALLBACK
        case _ => CallType.CALLNOBACK    
    }

    let value = if (args.isNotNull()) {Some(IpcValue(args))} else {None<IpcValue>}
    let ipc_event = IpcEvent(event_name.toString(), callType, value)

    if (call_type == 0) {  // js 调用，无需返回
        jsCallRegistryMap[event_name.toString()](ipc_event)
    } else if (call_type == 1) {
        let res = jsCallRegistryMap[event_name.toString()](ipc_event)
        match (res) {
            case Some(value) => return value.getNativePtr()
            case None => return CPointer<Unit>()
        }
    } else if (call_type == 2) {
        jsCallbackRegistryMap[event_name.toString()](ipc_event)
    }
    return CPointer<Unit>()
}

public class IpcMain {
    public static func register_handler() {
        unsafe {
            set_main_process_message_handeler(on_main_process_message_handler_impl)
        }
    }

    // 注册被js调用函数
    public static func on(event_name: String, on_handler: (args: IpcEvent) -> Option<IpcValue>) {
        jsCallRegistryMap.add(event_name, on_handler)
    }

    // 注册回调
    public static func send(event_name: String, callback: (args: IpcEvent) -> Unit) {
        jsCallbackRegistryMap.add(event_name, callback)
    }
}
