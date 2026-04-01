# LLVM RISC-V Custom Instruction Extension

本專案基於 LLVM 官方倉庫開發，主要目標是在 **RISC-V 後端** 實作自定義指令集擴充。

## 📌 開發目標
- [x] 在 RISC-V 後端定義新指令的編碼 (Encoding)
- [x] 實作指令的 Pattern Matching (SelectionDAG / GlobalISel)
- [ ] 支援 Assembler / Disassembler
- [ ] 通過 `llvm-mc` 驗證二進位編碼

## 📂 關鍵檔案清單 (Key Files Modified)
本專案主要修改了以下路徑：

- **指令定義**: `llvm/lib/Target/RISCV/RISCVInstrInfo.td` (新增指令格式與操作碼)
- **暫存器定義**: `llvm/lib/Target/RISCV/RISCVRegisterInfo.td` (如有更動)
- **測試文件**: `llvm/test/CodeGen/RISCV/` (放置自定義的 `.ll` 測試檔)

## 🛠 編譯指引 (Build Instructions)
建議使用 **Ninja** 以獲得最快的編譯速度：

```bash
# 建立編譯目錄
mkdir -p build && cd build

# 執行 CMake 配置
cmake -G Ninja -DCMAKE_BUILD_TYPE=Debug \
  -DLLVM_TARGETS_TO_BUILD="RISCV" \
  -DLLVM_ENABLE_PROJECTS="clang" \
  -DLLVM_OPTIMIZED_TABLEGEN=ON \
  ../llvm

# 開始編譯
ninja -j$(nproc)