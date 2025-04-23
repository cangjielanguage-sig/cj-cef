package cef.core

import cef.ffi.{cef_string_utf16_t, cef_string_utf8_t, cef_string_userfree_t}

// cef_string_t-----------------------------------------------------------
// 从char* 构造cef_string
foreign func string_utf8_to_utf16(
    src: CPointer<UInt8>,
    src_len: UIntNative,
    output: CPointer<cef_string_utf16_t>
): Int32

// 从char16_t* 转化为char*
foreign func string_utf16_to_utf8(
    src: CPointer<UInt16>,
    src_len: UIntNative,
    output: CPointer<cef_string_utf8_t>
): Int32

public type  cef_string_userfree_utf8_t = CPointer<cef_string_utf8_t>
public type  cef_string_userfree_utf16_t = CPointer<cef_string_utf16_t>

// CEF_C_WRAPPER_EXPORT void string_userfree_utf8_free(cef_string_userfree_utf8_t str);
foreign func string_userfree_utf8_free(str: cef_string_userfree_utf8_t): Unit
// CEF_C_WRAPPER_EXPORT void string_userfree_utf16_free(cef_string_userfree_utf16_t str);
foreign func string_userfree_utf16_free(str: cef_string_userfree_utf16_t): Unit

// 结构体操作类
public class CefString {
    private var native: CPointer<cef_string_utf16_t>
    private var released: Bool = true

    public init(value: String) {
        native = fromCangjieToNative(value)
    }

    public init(ptr: CPointer<cef_string_utf16_t>, released!: Bool = false) {
        native = ptr
        this.released = released // 标记为外部管理内存
    }

    private static func fromCangjieToNative(s: String): CPointer<cef_string_utf16_t> {
        var out = unsafe { LibC.malloc<cef_string_utf16_t>() }
        unsafe {
            var ptr = unsafe { LibC.mallocCString(s) }
            // public func getChars(): CPointer<UInt8>
            string_utf8_to_utf16(ptr.getChars(), UIntNative(ptr.size()), out)
            LibC.free(ptr)
        }
        return out
    }

    private static func fromNativeToCangjie(native: CPointer<cef_string_utf16_t>): CString {
        unsafe {
            println("fromNativeToCangjie")
            let s: cef_string_utf16_t = native.read()
            var utf8_ptr = LibC.malloc<cef_string_utf8_t>()
            string_utf16_to_utf8(s.str, UIntNative(s.length), utf8_ptr)
            let utf8_t = utf8_ptr.read()
            let cs = CString(utf8_t.str)
            string_userfree_utf8_free(utf8_ptr)
            return cs
        }
    }

    public func getCangjieCString(): CString {
        return fromNativeToCangjie(native)
    }

    public func getNativePtr(): CPointer<cef_string_utf16_t> {
        return native
    }

    ~init() {
        println("CefStringUTF16Wrapper deinit")
        if (released && native.isNotNull()) {
            unsafe {
                let s: cef_string_utf16_t = this.native.read()
                var func_del = s.dtor
                func_del(s.str)
                LibC.free(native)
            }
        }
    }
}