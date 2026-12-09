///|
test "add" {
  assert_eq(@calc.add(1, 2), 3)
  assert_eq(@calc.add(-1, 1), 0)
}

///|
test "clamp" {
  assert_eq(@calc.clamp(5, 0, 3), 3)
  assert_eq(@calc.clamp(-2, 0, 3), 0)
  assert_eq(@calc.clamp(2, 0, 3), 2)
}
