package cef.ffi

// typedef cef_string_userfree_utf16_t cef_string_userfree_t;
// typedef cef_string_utf16_t* cef_string_userfree_utf16_t;
public type cef_string_userfree_t = CPointer<cef_string_utf16_t>

@C
public struct _cef_string_utf8_t {
    public var str: CPointer<UInt8> = CPointer<UInt8>()
    public var length: UIntNative = 0
    public var dtor: CFunc<(str: CPointer<UInt8>) -> Unit> = CFunc<(CPointer<UInt8>) -> Unit>(CPointer<Int8>())
}

public type cef_string_utf8_t = _cef_string_utf8_t

@C
public struct _cef_string_utf16_t {
    public var str: CPointer<UInt16> = CPointer<UInt16>()
    public var length: UIntNative = 0
    public var dtor: CFunc<(str: CPointer<UInt16>) -> Unit> = {str: CPointer<UInt16> => 
        if (str.isNotNull()) {
            unsafe {LibC.free(str)}
        }
    }
    // public var dtor: CFunc<(str: CPointer<UInt16>) -> Unit> = CFunc<(CPointer<UInt16>) -> Unit>(CPointer<Int8>())
}

public type cef_string_utf16_t = _cef_string_utf16_t
public type cef_string_t = cef_string_utf16_t


// 从char* 构造cef_string
foreign func cef_string_utf8_to_utf16(
    src: CPointer<UInt8>,
    src_len: UIntNative,
    output: CPointer<cef_string_utf16_t>): Int32


// 从char16_t* 转化为char*
foreign func cef_string_utf16_to_utf8(
    src: CPointer<UInt16>,
    src_len: UIntNative,
    output: CPointer<cef_string_utf8_t>): Int32
