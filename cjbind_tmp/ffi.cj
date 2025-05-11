// cjbind 0.1.16 生成，请勿编辑, DO NOT EDIT

package cjbind_ffi

public const IPC_Value_Type_IPC_TYPE_BOOL: IPC_Value_Type = 0
public const IPC_Value_Type_IPC_TYPE_INT: IPC_Value_Type = 1
public const IPC_Value_Type_IPC_TYPE_DOUBLE: IPC_Value_Type = 2
public const IPC_Value_Type_IPC_TYPE_STRING: IPC_Value_Type = 3

public type IPC_Value_Type = UInt32

@C
public struct _cjbind_ty_1 {
    let _cjbind_opaque_blob: UInt64

    public init() {
        this._cjbind_opaque_blob = unsafe { zeroValue<UInt64>() }
    }
}

@When[debug]
let _ = {
    =>
    let size = sizeOf<_cjbind_ty_1>()
    if (size != 8) {
        throw Exception("Size of _cjbind_ty_1 is not 8 but ${size} bytes")
    }
    let align = alignOf<_cjbind_ty_1>()
    if (align != 8) {
        throw Exception("Alignment of _cjbind_ty_1 is not 8 but ${align} bytes")
    }
}

@C
public struct IPC_Value {
    public let type_: IPC_Value_Type
    public let __cjbind_anon_1: _cjbind_ty_1
    public let value: _cjbind_ty_1
    public let __cjbind_anon_2: _cjbind_ty_1

    public init(type_: IPC_Value_Type, __cjbind_anon_1: _cjbind_ty_1, value: _cjbind_ty_1, __cjbind_anon_2: _cjbind_ty_1) {
        this.type_ = type_
        this.__cjbind_anon_1 = __cjbind_anon_1
        this.value = value
        this.__cjbind_anon_2 = __cjbind_anon_2
    }
}

@When[debug]
let _ = {
    =>
    let size = sizeOf<IPC_Value>()
    if (size != 16) {
        throw Exception("Size of IPC_Value is not 16 but ${size} bytes")
    }
    let align = alignOf<IPC_Value>()
    if (align != 8) {
        throw Exception("Alignment of IPC_Value is not 8 but ${align} bytes")
    }
}
