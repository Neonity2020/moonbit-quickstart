///|
/// 类型可以省略，编译器会推断。函数体是表达式，最后一个表达式即返回值（无分号）。
fn add(a : Int32, b : Int32) -> Int32 {
  a + b
}

///|
/// 字符串插值用 `\{表达式}`（注意是反斜杠加花括号，不是 `${}`）。
fn greet(name : String) -> String {
  "Hello, \{name}!"
}

///|
fn main {
  // `let` 绑定默认不可变，加 `mut` 才能赋值。
  let answer = 42
  let mut counter = 0
  counter += 1

  // 需要时也可以显式标注类型。
  let pi : Double = 3.14159

  println("answer = \{answer}")
  println("counter = \{counter}")
  println("pi = \{pi}")
  println(greet("MoonBit"))
  println("add(20, 22) = \{add(20, 22)}")

  // 元组用圆括号，按 .0/.1 取元素。
  let pair = (1, "one")
  println("pair = (\{pair.0}, \{pair.1})")

  // 给数字/字符串拼接时用 to_string()，或在插值里直接嵌入。
  println("next = " + (answer + 1).to_string())
}
