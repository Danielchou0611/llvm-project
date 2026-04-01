define i32 @test_myadd(i32 %a, i32 %b) {
  %res = add i32 %a, %b
  ret i32 %res
}

define i32 @test_addshift(i32 %a, i32 %b) {
  %tmp = add i32 %a, %b
  %res = shl i32 %tmp, 2
  ret i32 %res
}

define i32 @test_addimm(i32 %a) {
  %res = add i32 %a, 100
  ret i32 %res
}
