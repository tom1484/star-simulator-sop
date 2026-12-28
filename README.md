# 鍍模板校正台

| 我要做什麼 | 從哪裡開始 |
|---|---|
| 看操作流程 | Mac mini 專案內的 `build/main.pdf`。第 1–2 頁準備與選點，第 3–4 頁對焦及調平。第 5–6 頁暫停輸出，內容保留在 main.tex。 |
| 設計治具、選 RC 或估算公差 | [工程設計筆記](工程設計筆記.md)。先看已決定的校正方式、可選方案與待定條件，再看公式和試算。 |
| 把一輪掃描換成兩軸角度，或判讀最後的對稱性 | [全點掃 Z 與 X/Y 調整判讀](focus-analysis.md)。先看三種 Z 的例子，再看九孔試算。 |

## 在 Mac mini 編譯與檢閱

以 VS Code Remote - SSH 開啟 `~/Git/star-simulator-sop`。在 [main.tex](main.tex) 執行 LaTeX Workshop 的 Build LaTeX project，或在專案根目錄執行 `make`。建置會把改過的 SVG 轉為同名向量 PDF，再用 MacTeX 的 XeLaTeX 編譯成 `build/main.pdf`。第一次開啟專案時，先建置一次即可看 PDF。

## 編修原圖

[安裝與固定](figures/setup.svg)、[點位及入瞳](figures/check.svg)、[中心對焦](figures/center.svg) 和 [雙軸調整](figures/tilt.svg) 各自對應 SOP 中的一張圖。修改 SVG 後重新建置，將 SVG 與同名向量 PDF 一起提交。
