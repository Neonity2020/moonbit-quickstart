///|
/// 枚举（代数数据类型）：每个构造子可以带不同数量、不同类型的参数。
enum Shape {
  Circle(Double)
  Rect(Double, Double)
  Dot
}

///|
/// match 必须穷尽所有情况，漏写一种构造子编译不过。
fn area(shape : Shape) -> Double {
  match shape {
    Circle(r) => 3.14159265 * r * r
    Rect(w, h) => w * h
    Dot => 0.0
  }
}

///|
fn main {
  println("circle = \{area(Circle(2.0))}")
  println("rect = \{area(Rect(3.0, 4.0))}")
  println("dot = \{area(Dot)}")

  // Option[T] 表示“可能没有”：Some(值） 或 None，替代null。
  let maybe : Int32? = Some(42)
  match maybe {
    Some(x) => println("got \{x}")
    None => println("nothing")
  }
  println("maybe.unwrap_or(0) = \{maybe.unwrap_or(0)}")

  let empty : Int32? = None
  println("empty.unwrap_or(0) = \{empty.unwrap_or(0)}")

  // Result[T, E] 表示“成功值 或 错误”：Ok(值） 或 Err(错误）。
  let ok : Result[Int32, String] = Ok(7)
  match ok {
    Ok(v) => println("ok: \{v}")
    Err(e) => println("err: \{e}")
  }
}
