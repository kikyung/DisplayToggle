# DisplayToggle

[English](../../README.md) | [한국어](README.ko.md) | [日本語](README.ja.md) | [简体中文](README.zh-Hans.md) | **繁體中文** | [Deutsch](README.de.md) | [Español](README.es.md) | [Français](README.fr.md)

不需拔除線材，就能在 macOS 選單列中關閉並重新開啟外接顯示器。關閉的顯示器會保留在選單中，其他顯示器的解析度、更新頻率和排列也會盡量維持不變。

## 功能

- 在選單列中逐一關閉或開啟顯示器。
- 已關閉的顯示器會保留在選單中，可隨時重新開啟。
- 維持其他顯示器的解析度、更新頻率和排列。
- 不會關閉最後一台開啟中的顯示器，並能自動還原已關閉的顯示器。
- 選單支援 8 種語言：英文、韓文、日文、簡體中文、繁體中文、德文、西班牙文和法文。

## 系統需求

- macOS 13 或以上版本
- 搭載 Apple 晶片或 Intel 處理器的 Mac（通用建置）

## 安裝

### 下載 DMG

1. 從 [Releases](https://github.com/kikyung/DisplayToggle/releases) 下載最新的 `DisplayToggle-<版本>.dmg`。
2. 打開 DMG，將 **DisplayToggle** 拖到 **應用程式** 檔案夾。
3. 從 **應用程式** 打開 DisplayToggle。選單列中會出現顯示器圖像。此 App 不會顯示 Dock 圖像。

每個版本都附有 `.sha256` 檔案。可以用以下指令驗證下載的檔案：

```sh
shasum -a 256 -c DisplayToggle-<版本>.dmg.sha256
```

### 第一次打開

此 App 尚未經過公證（notarization），因此 macOS 會阻擋第一次打開。請以下列任一方式允許一次：

- **macOS 15 或以上版本：** 出現警告後，打開 **系統設定 → 隱私權與安全性**，向下捲動，按一下 DisplayToggle 訊息旁的 **強制打開**。
- **macOS 14 或以前版本：** 在 **應用程式** 中按右鍵點一下此 App，然後選擇 **打開**。
- **終端機：** 移除隔離（quarantine）屬性。

  ```sh
  xattr -dr com.apple.quarantine /Applications/DisplayToggle.app
  ```

之後即可正常打開。

### 從原始碼建置

需要 Xcode 或 Xcode Command Line Tools 提供的 Swift 工具鏈。

```sh
git clone https://github.com/kikyung/DisplayToggle.git
cd DisplayToggle
./build.sh
open -R DisplayToggle.app
```

Finder 會選取建置好的 App。將它移到 **應用程式** 後再打開。建置腳本會對 App 套件進行臨時（ad hoc）簽署。自行建置的 App 在同一台 Mac 上打開時不會出現 Gatekeeper 警告。

## 使用方式

按一下選單列中的顯示器圖像。

| 選單項目 | 動作 |
| --- | --- |
| 顯示器名稱 | 開啟或關閉該顯示器。勾號表示已開啟。 |
| 全部開啟 | 嘗試重新開啟 DisplayToggle 關閉的所有顯示器。 |
| 關於 DisplayToggle | 顯示版本。 |
| GitHub | 打開此儲存庫。 |
| 請我喝杯咖啡 | 打開贊助頁面。 |
| 結束 | 先嘗試重新開啟已關閉的顯示器，然後結束。 |

若有對應的翻譯，選單會依照系統語言顯示；否則顯示英文。

### 顯示器還原

- 在建立選單時以及關閉螢幕之前，DisplayToggle 都會確認還有其他螢幕處於開啟狀態。闔上螢幕的內建顯示器不算開啟。
- 若設定變更後沒有任何開啟的螢幕，DisplayToggle 會嘗試重新開啟它關閉的顯示器。App 啟動時也會嘗試還原。
- 若找不到某台顯示器，請重新連接後選擇 **全部開啟**。還原失敗的顯示器仍會保留在還原清單中。

## 相容性

DisplayToggle 使用 CoreGraphics 的一個私有函式。macOS 更新可能會變更或移除它；若該函式無法使用，選單會停用關閉顯示器的功能。由於使用私有 API，此 App 無法透過 Mac App Store 發佈。

部分顯示器在關閉後會從 macOS 的線上顯示器列表中消失。DisplayToggle 會在關閉前儲存於目前登入階段中還原所需的資訊；若無法儲存，就不會關閉該顯示器。

## 隱私權

此 App 不使用網路。它會將顯示器名稱、UUID、排列資訊和還原清單儲存在本機的 `~/Library/Application Support/DisplayToggle/displays.json`。

## 開發

```sh
swift test
./build.sh
./DisplayToggle.app/Contents/MacOS/DisplayToggle --list
```

`--list` 會在不變更設定的情況下列出可用的顯示器及其開啟狀態。測試使用模擬的顯示器後端，因此請在你支援的硬體上手動檢查螢幕開關與排列還原。

### 專案結構

| 路徑 | 內容 |
| --- | --- |
| `Sources/DisplayToggle` | AppKit 選單與在地化程式碼 |
| `Sources/DisplayToggleCore` | 顯示器後端、安全規則與還原邏輯 |
| `Resources` | 選單翻譯與 App 圖像 |
| `build.sh` | 建置通用的 `DisplayToggle.app` |
| `release.sh` | 產生發佈用的 DMG 及其檢查碼 |

### 新增語言

將 `Resources/en.lproj` 複製為新的語言檔案夾，只翻譯值，保留鍵與格式預留位置。執行 `swift test` 確認翻譯鍵是否齊全，執行 `./build.sh` 將翻譯打包進 App。README 的翻譯請新增到 `docs/readme/`，並在每個 README 頂端的語言列表中加上連結。

### 發佈

```sh
./release.sh 0.1.2                          # 在本機產生 dist/DisplayToggle-0.1.2.dmg
git tag v0.1.2 && git push origin v0.1.2   # 由 GitHub Actions 建置並發佈 DMG
```

推送 `v*` 標籤後，工作流程會執行測試、建置通用 DMG，並將它與 `.sha256` 檔案一起附加到 GitHub Release。手動執行工作流程時，只會將 DMG 上傳為工作流程成品。

設定 `SIGN_IDENTITY`（Developer ID Application）與 `NOTARY_PROFILE`（以 `xcrun notarytool store-credentials` 儲存的描述檔）後，會對 DMG 簽署並公證。未設定時使用臨時簽署建置。

## 支持

如果 DisplayToggle 對你有幫助，歡迎[請我喝杯咖啡](https://buymeacoffee.com/kikyung)。

## 授權

採用 [MIT 授權](../../LICENSE)。若要回報安全漏洞，請參閱[安全政策](../../SECURITY.md)。
