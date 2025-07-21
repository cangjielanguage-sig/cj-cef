package cef.core



/**
 * @brief 将清单文件嵌入到可执行文件中
 * 
 * @param executablePath 目标可执行文件路径
 * @param manifestPath   清单文件路径
 * @param resourceId     资源ID (应用程序通常用1，DLL用2)
 * @return int           操作结果状态码     返回0表示成功，非0表示失败（返回错误码）。
 */
// int EmbedManifest(const char* executablePath,  const char* manifestPath,  int resourceId);
foreign func EmbedManifest(executablePath: CString, manifestPath: CString, resourceId: Int32): Int32

public class CefPlatform {
    public static func embed_manifest(executablePath: String, manifestPath: String, resourceId!: Int32 = 1): Int32 {
        unsafe {
            let c_executablePath = LibC.mallocCString(executablePath)
            let c_manifestPath = LibC.mallocCString(manifestPath)
            let ret = EmbedManifest(c_executablePath, c_manifestPath, resourceId)
            LibC.free(c_executablePath)
            LibC.free(c_manifestPath)
            return ret
        }
    }
}