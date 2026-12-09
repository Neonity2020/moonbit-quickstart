///|
/// 方式一：无错误类型版——签名写 `raise` 表示可能抛任意 Error，
/// `fail("...")` 是内置的抛错构造子。
fn div_brief(x : Int32, y : Int32) -> Int32 raise {
  if y == 0 {
    fail("division by zero")
  }
  x / y
}

///|
/// 方式二：自定义错误类型（suberror）。构造子带一个 String 消息。
suberror DivError {
  DivError(String)
}

///|
fn div_typed(x : Int32, y : Int32) -> Int32 raise DivError {
  if y == 0 {
    raise DivError("division by zero")
  }
  x / y
}

///|
fn main {
  // try ... catch 处理可能抛错的调用；没抛错时走 noraise 分支。
  try div_brief(42, 0) catch {
    e => println("caught brief: \{e}")
  } noraise {
    v => println("ok: \{v}")
  }

  try div_brief(42, 2) catch {
    e => println("caught brief: \{e}")
  } noraise {
    v => println("ok: \{v}")
  }

  // catch 后面可以按构造子模式匹配，只处理关心的那类错误。
  try div_typed(10, 0) catch {
    DivError(msg) => println("caught typed: \{msg}")
  } noraise {
    v => println("ok: \{v}")
  }

  // 也可以把抛错表达式包在 Ok(...) 里，用表达式级 catch 转成 Result 值
  // （适合在测试/边界收敛错误）。
  let res : Result[Int32, DivError] = Ok(div_typed(10, 3)) catch {
    error => Err(error)
  }
  match res {
    Ok(v) => println("result ok: \{v}")
    Err(DivError(m)) => println("result err: \{m}")
  }
}
