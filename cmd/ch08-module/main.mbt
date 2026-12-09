///|
fn main {
  // 包内符号用「@包别名.函数名」访问；calc 库里标了 pub 的才可见。
  println("@calc.add(2, 3) = \{@calc.add(2, 3)}")
  println("@calc.clamp(9, 0, 5) = \{@calc.clamp(9, 0, 5)}")
}
