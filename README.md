# 鍍模板校正 SOP

操作文件入口為 main.tex。Overleaf 請選 XeLaTeX，主文件選 main.tex。工程設計筆記.md 是另交給設計負責人的資料，獨立於 SOP。

## 修改圖文

- 一個操作主題對應一個 SVG。figures/setup.svg 是建立基準，check.svg 是入瞳與取像檢查，center.svg 與 tilt.svg 分別是中心對焦與雙軸微調。
- 圖中文字、引線及機構形狀以 SVG 為共同編輯來源。圖檔變更後匯出同名向量 PDF，LaTeX 會引用這個 PDF。使用 librsvg 時可在專案根目錄執行 `rsvg-convert --format pdf --output figures/setup.pdf figures/setup.svg`，再重編 main.tex。
- 採用 Git 連線時，修改前先拉取遠端更新，完成一個步驟後將文字、SVG 與同名 PDF 一起提交。實機完成後，在原圖更新實際零件、定位面、治具與鎖固點。
- 此版本供工程試作。供應商校正報告、最終配置、工單允收值與核准量測方法由工程負責人定案。

## 在 Mac mini 編譯與檢閱

以 VS Code Remote - SSH 開啟本目錄，選取 main.tex，執行 LaTeX Workshop 的 Build LaTeX project。終端機也可以執行 `make`。建置會先將有變更的 SVG 匯出為向量 PDF，再由 MacTeX 編譯為 `build/main.pdf`。圖檔單獨修改後執行一次建置即可更新預覽。
