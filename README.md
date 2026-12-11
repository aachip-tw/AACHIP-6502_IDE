# AACHIP-6502_IDE
整合C &amp; ASM 6502_IDE 讓你學習6502沒煩惱
AACHIP 6502 IDE
版本： v1.0

教學說明  https://youtu.be/eghIVEA-5Cs
最新下載版本 https://github.com/aachip-tw/AACHIP-6502_IDE/releases/tag/V1.0
官方網站： www.aachip.com.tw

一款適用於 Windows x64 的整合開發環境（IDE），可用於編輯與建置 6502 C 語言及組合語言程式、檢視產生的組合語言與記憶體內容，並在內建模擬器或相容的 FPGA 硬體上執行程式。

功能特色
在原始碼編輯器中編輯 C（.c）與 6502 組合語言（.asm），並可透過模式按鈕在 C 與 ASM 之間切換。

編譯 C 語言或組譯 ASM 程式。下方的反組譯（Disassembly）視窗會顯示產生的位址與指令清單。

儲存目前在編輯器中開啟的原始碼。

除錯時支援執行、暫停、重設、單步執行以及設定中斷點。

檢視暫存器、C 語言變數、程式記憶體與 SRAM。

可選擇軟體模擬或 FTDI 硬體執行，並可切換 FPGA 內部記憶體或外部記憶體（標準 6502，64 KB）配置檔。

*硬體需使用本公司專用的FT2232H FT4232H JTAG 支援連接 FT232H、FT2232H A/B 及 FT4232H A/B 等 FTDI 通道，並可於 USB 設定中檢查裝置授權狀態。

CPU 可以使用本公司專用的CYCLONE IV CPU_1 EMULATOR FPGA 設計上，可透過 $E000–$E003 存取 FPGA GPIO 連接埠 P0–P3。

提供獨立運作的 Windows x64 執行檔與 Inno Setup 安裝程式。

下載與安裝
請使用位於 6502ide_v1.0_Setup.exe 的  安裝套件。程式會安裝至 C:\AACHIP\6502_IDE，無需系統管理員權限，並會建立「開始」功能表捷徑。所選的安裝資料夾必須具備目前 Windows 使用者的寫入權限；安裝過程中亦可選擇建立桌面捷徑。

系統需求
軟體模擬
Windows x64 作業系統。

執行已發佈的獨立執行檔無需額外安裝 。

FPGA 硬體功能
相容的 AACHIP FPGA 開發板及對應的 FPGA 設計。

已安裝 FTDI 驅動程式 / D2XX 執行階段，並已連接支援的 FTDI 通道。

用於 FPGA 燒錄與 JTAG 操作的 Quartus 燒錄工具（Programmer）。本專案目前預設於 C:\altera\13.1 或系統環境變數 PATH 中尋找 Quartus 13.1。

需使用本公司專有的JTAG 與本機授權金鑰，以通過硬體授權驗證流程。

當缺少所需的驅動程式、開發板、授權或 Quartus 工具時，硬體相關操作將無法使用，但軟體模擬功能仍可獨立運作。

快速入門
啟動 AACHIP 6502 IDE，此時 C/ASM 原始碼編輯器與反組譯檢視區皆為空白。

開啟 .c 或 .asm 檔案，或切換原始碼編輯器模式並自行撰寫程式碼。

點擊 編譯 C / Build C 或 組譯 ASM / Assemble。建置前會先清除程式記憶體；若已連接 FPGA，IDE 亦會透過 FTDI Port B 清除 FPGA 的程式記憶體。

在輸出（Output）視窗檢視編譯器／組譯器訊息，並於反組譯（Disassembly）視窗檢視指令清單。

選擇 Simulation（模擬） 以軟體執行，或設定 FTDI 裝置並選擇 FTDI Hardware（FTDI 硬體）。

使用以下快捷鍵進行控制：執行（F5）、暫停（F6）、重設（F8）、中斷點（F9）、ASM 單步執行（F10）或 C 單步執行（F11）。

範例程式
C 語言範例：examples/c

組合語言範例：examples/asm

P0 EOR 迴圈範例：examples/asm/ex11_p0_eor_loop.asm

P0 範例程式在不使用軟體延遲迴圈的情況下切換輸出狀態。實際輸出速度取決於 FPGA 時脈、CPU 架構實作、匯流排時序以及 I/O 寫入時序；因此觀察到的 GPIO 狀態切換頻率並不等同於 CPU 的指令執行速率。

硬體與記憶體說明
IDE 中的 External Memory (Std 6502) 選項對應標準 6502 的 64 KB 記憶體配置。

FPGA Internal Memory (16KB) 選項則使用所選 FPGA 設計的內部記憶體介面。請確認燒錄至開發板的位元流（Bitstream）與所選的硬體配置檔相符。

支援設計的 GPIO 記憶體映射位址為：P0=$E000、P1=$E001、P2=$E002、P3=$E003。

FPGA GPIO 介面採用 8 位元連接埠。連接外部負載前，請務必確認開發板腳位定義與外部電氣連接規格。



商標聲明與免責條款：
Z80® 與 Zilog® 為 Zilog, Inc.（Littelfuse, Inc. 旗下公司）之註冊商標。
65C02™ 與 W65C02S® 為 The Western Design Center, Inc. (WDC) 之商標或註冊商標。

本整合開發環境（IDE）及相關工具為獨立開發之產品，與 Zilog, Inc.、Littelfuse, Inc. 或 The Western Design Center, Inc. 均無隸屬、授權或贊助關係。文中所提及之其他產品名稱與商標均分屬其各自所有者，僅用於說明硬體架構相容性之用途。
