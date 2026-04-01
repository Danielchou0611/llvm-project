define i32 @test_myadd(i32 %a, i32 %b) {
  %res = call i32 @llvm.riscv.myadd(i32 %a, i32 %b)
  ret i32 %res
}