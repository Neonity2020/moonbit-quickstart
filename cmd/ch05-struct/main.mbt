// struct 字段用名字访问；`mut` 字段可被重新赋值。
///|
struct Point {
  x : Int32
  y : Int32
}

///|
/// 习惯构造函数写成 `Type::new`，用单独的 `fn Type::名字` 声明（没有 impl 块）。
fn Point::new(x : Int32, y : Int32) -> Point {
  // 字面量简写：变量名与字段同名时可省略 `x: x`。
  Point::{ x, y, }
}

///|
/// 方法同样用 `fn Type::方法(self : Type, ...)` 声明，调用时用点语法。
fn Point::manhattan(self : Point) -> Int32 {
  self.x.abs() + self.y.abs()
}

///|
fn Point::describe(self : Point) -> String {
  "(\{self.x}, \{self.y})"
}

///|
fn main {
  let origin = Point::{ x: 0, y: 0, }
  let p = Point::new(3, -4)

  println(origin.describe())
  println(p.describe())
  println("p.x = \{p.x}")
  println("manhattan = \{p.manhattan()}")
}
