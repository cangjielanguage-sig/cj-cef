macro package cef.define

import std.ast.*

// //typedef IPC_Value *(*IPC_Main_Handler)(IPC_Value *value);
// // void ipc_main_on(const char *event_name, IPC_Main_Handler handler);
// foreign func ipc_main_on(event_name: CString, handler: CFunc<(CPointer<Unit>) -> Unit>): Unit


// public macro IpcMainOn(input: Tokens): Tokens {
//     let funcDecl = FuncDecl(input)

//     let funcName = funcDecl.identifier

//     let cFunc = quote(
//         @C
//         foreign func $(funcName)($(funcDecl.funcParams)): CPointer<Unit> {
//             unsafe {
//                $(funcDecl.block)
//             }
//         }
    
//         unsafe{ 
//             ipc_main_on($(funcName), $(funcName))
//         }
//     )

//     return cFunc
// }