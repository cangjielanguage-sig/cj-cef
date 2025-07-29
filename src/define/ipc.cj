macro package cef.define

import std.ast.*
import cef.ipc.*

// 进程通信宏，简化ipc的调用
public macro IpcMainOn(input: Tokens): Tokens {
    let varDecl = VarDecl(input)
    // let funcDecl = FuncDecl(input)

    // 获取函数名
    let funcName: Token = varDecl.identifier
    // 解析参数，获取类型和个数
    let funcDecl = varDecl.expr as LambdaExpr
    var funcParams = ArrayList<FuncParam>()
    match (funcDecl) {
        case Some(lambdaFun) => funcParams = lambdaFun.funcParams
        case None => diagReport(DiagReportLevel.ERROR, varDecl.expr.toTokens(), "变量值必须为Lambda", "这不是一个Lambda")
    }

    let argExpr = if (funcParams.size == 1) {
        let typeStr = funcParams[0].paramType.toTokens().toString()
        match (typeStr) {
            case "Int32" => quote(value.getInt())
            case "Bool" => quote(value.getBool())
            case "Float64" => quote(value.getDouble())
            case "String" => quote(value.getString())
            case _ => quote()
        }
    } else if (funcParams.size > 1) {
        let args = ArrayList<Token>()
        for (i in 0..funcParams.size) {
            let typeStr = funcParams[i].paramType.toTokens().toString()
            let expr: Tokens = match (typeStr) {
                case "Int32" => quote(value.getElement($i).getInt())
                case "Bool" => quote(value.getElement($i).getBool())
                case "Float64" => quote(value.getElement($i).getDouble())
                case "String" => quote(value.getElement($i).getString())
                case _ => quote()
            }
            for (tk in expr) {
                args.add(tk)
            }

            if (i < funcParams.size - 1) {
                args.add(Token(TokenKind.COMMA))
            }
        }
        Tokens(args)
    } else {
        quote()
    }

    let decl = quote(
        IpcMain.on(
            $(funcName.toTokens().toString()),
            {
                ipc_event =>
                    // 解析ipcValue, 
                    let value = ipc_event.data
                    // 调用input
                    let result = $(funcName)($(argExpr))
                    match (result) {
                        case i: Int64 => Some(IpcValue.createInt(Int32(i)))
                        case b: Bool => Some(IpcValue.createBool(b))
                        case f: Float64 => Some(IpcValue.createDouble(f))
                        case s: String => Some(IpcValue.createString(s))
                        case _ => None<IpcValue>
                    }
            }
        )
    )

    let execFunName = Token(TokenKind.IDENTIFIER, funcName.toTokens().toString() + "_exec")

    let declExec = quote(
        $(input)
        let $(execFunName) =  { =>
            $(decl)
        }()
    )

    return declExec
}

// [browser, 100: Int32, 200: Int32, test: String]
public macro IpcMainSend(attrTokens: Tokens, input: Tokens): Tokens {
    // 解析lambda
    let varDecl = VarDecl(input)
    let varNameToken = varDecl.identifier
    let funcDecl: Expr = varDecl.expr

    if (!(funcDecl is LambdaExpr)) {
        diagReport(DiagReportLevel.ERROR, funcDecl.toTokens(), "宏参数必须是Lambda表达式", "这不是一个Lambda")
        return Tokens()
    }

    let lambdaExpr = funcDecl as LambdaExpr
    var funcParams = ArrayList<FuncParam>()
    match (lambdaExpr) {
        case Some(lambdaFun) => funcParams = lambdaFun.funcParams
        case None =>
            diagReport(DiagReportLevel.ERROR, funcDecl.toTokens(), "变量值必须为Lambda", "这不是一个Lambda")
            return Tokens()
    }

    let argExpr = if (funcParams.size == 1) {
        let typeStr = funcParams[0].paramType.toTokens().toString()
        match (typeStr) {
            case "Int32" => quote(value.getInt())
            case "Bool" => quote(value.getBool())
            case "Float64" => quote(value.getDouble())
            case "String" => quote(value.getString())
            case _ => quote()
        }
    } else if (funcParams.size > 1) {
        let args = ArrayList<Token>()
        for (i in 0..funcParams.size) {
            let typeStr = funcParams[i].paramType.toTokens().toString()
            let expr: Tokens = match (typeStr) {
                case "Int32" => quote(value.getElement($i).getInt())
                case "Bool" => quote(value.getElement($i).getBool())
                case "Float64" => quote(value.getElement($i).getDouble())
                case "String" => quote(value.getElement($i).getString())
                case _ => quote()
            }
            for (tk in expr) {
                args.add(tk)
            }

            if (i < funcParams.size - 1) {
                args.add(Token(TokenKind.COMMA))
            }
        }
        Tokens(args)
    } else {
        quote()
    }

    // 解析属性， 属性个数必须大于1
    if (attrTokens.size < 1) {
        diagReport(DiagReportLevel.ERROR, funcDecl.toTokens(), "必须传入宏属性, 且第一个为browser_view 实例",
            "须传入宏属性")
        return Tokens()
    }
    var browserViewToken: Token = attrTokens[0]
    var i = 2
    let paramList = ArrayList<Tokens>()
    while (i < attrTokens.size) {
        let token_t = attrTokens.get(i)
        if (token_t.kind != TokenKind.COMMA) {
            let args_token = if (attrTokens.get(i + 2).kind == TokenKind.INT32) {
                quote(IpcValue.createInt($token_t))
            } else if (attrTokens.get(i + 2).kind == TokenKind.BOOLEAN) {
                quote(IpcValue.createBool($token_t))
            } else if (attrTokens.get(i + 2).kind == TokenKind.FLOAT64) {
                quote(IpcValue.createDouble($token_t))
            } else if (attrTokens.get(i + 2).toTokens().toString() == "String") {
                quote(IpcValue.createString($(token_t)))
            } else {
                quote()
            }
            paramList.add(args_token)
        }
        i = i + 4
    }
    var ipcValueVarDeclName = Token()
    let incrs = ArrayList<Node>()
    let argsTokens = if (paramList.size == 1) {
        let ipcValueVarDecl = VarDecl(quote(var ipcValueList = $(paramList[0])))
        incrs.add(ipcValueVarDecl)
        ipcValueVarDeclName = ipcValueVarDecl.identifier
    } else if (paramList.size > 1) {
        let ipcValueVarDecl = VarDecl(quote(var ipcValueList = IpcValue.createList()))
        incrs.add(ipcValueVarDecl)
        ipcValueVarDeclName = ipcValueVarDecl.identifier
        for (i in 0..paramList.size) {
            incrs.add(parseExpr(quote($ipcValueVarDeclName.listAddElement($(paramList[i])))))
        }
    } else {
        let ipcValueVarDecl = VarDecl(quote(var ipcValueList = IpcValue()))
        incrs.add(ipcValueVarDecl)
        ipcValueVarDeclName = ipcValueVarDecl.identifier
    }

    let decl = quote(
        $incrs

        $browserViewToken.ipcMainSend(
            $(varNameToken.toTokens().toString()),
                data: $ipcValueVarDeclName,
                callback: {
                    ipc_event =>
                        // 解析ipcValue, 
                        let value = ipc_event.data
                        // 调用input
                        $(varNameToken)($(argExpr))
                }
            )
    )
    let declExec = quote(
        $(input)
        $(decl)
    )
    println(declExec.toString())
    return declExec
}
