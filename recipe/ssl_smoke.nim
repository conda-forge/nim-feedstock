import std/net

let ctx = newContext(verifyMode = CVerifyNone)
ctx.destroyContext()
