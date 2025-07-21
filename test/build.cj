// build.cj

import std.process.*
import std.fs.*


import cef.core.CefPlatform


let CEF_RESOURCES_LIB_DIR = "../lib/cef"            // cef资源库路径
let STATRIC_RESOURCES_DIR = "../resources"          // 静态资源路径 (img, html， css, js等)
let BIN_DIR = "target/release/bin"                  // 编译输出目录 (bin)
let BIN_NAME = "main.exe"                           // 可执行程序路径  



// Case of pre/post codes for 'cjpm build'.
/* called before `cjpm build`
 * Success: return 0
 * Error: return any number except 0
 */
// func stagePreBuild(): Int64 {
//     // process before "cjpm build"
//     0
// }

/*
 * called after `cjpm build`
 */
func stagePostBuild(): Int64 {
    println("process after cjpm build")
    // 复制文件
    copy(CEF_RESOURCES_LIB_DIR, to: BIN_DIR, overwrite: true)
    println("Copy CEF resources to bin directory")
    copy(STATRIC_RESOURCES_DIR, to: BIN_DIR, overwrite: true)
    println("Copy static resources to bin directory")

    // 添加清单文件
    let embedRes = CefPlatform.embed_manifest(BIN_DIR + "/" + BIN_NAME,  BIN_DIR + "/" + "app.manifest")
    if (embedRes != 0) {
        println("Embed manifest failed, embed exec result: ${embedRes}")
        return 1
    }
    println("Embed manifest to exe success")
    0
}

// Case of pre/post codes for 'cjpm clean'.
/* called before `cjpm clean`
 * Success: return 0
 * Error: return any number except 0
 */
// func stagePreClean(): Int64 {
//     // process before "cjpm clean"
//     0
// }

/*
 * called after `cjpm clean`
 */
// func stagePostClean(): Int64 {
//     // process after "cjpm clean"
//     0
// }

// For other options, define stagePreXXX and stagePostXXX in the same way.

/*
 * Error code:
 * 0: success.
 * other: cjpm will finish running command. Check target-dir/build-script-cache/module-name/script-log for error outputs defind by user in functions.
 */

main(): Int64 {
    println("command line arguments: ${Process.current.arguments[0]}")
    match (Process.current.arguments[0]) {
        // Add operation here with format: "pre-"/"post-" + optionName
        // case "pre-build" => stagePreBuild()
        case "post-build" => stagePostBuild()
        // case "pre-clean" => stagePreClean()
        // case "post-clean" => stagePostClean()
        case _ => 0
    }
}
