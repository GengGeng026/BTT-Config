# BetterTouchTool (BTT) 深度配置日誌

本倉庫自動備份並記錄了本地 BTT 的各類快捷鍵、手勢與自動化腳本。

## 核心配置說明

- **主要工具**: `blueutil` (藍牙控制)

## 快捷鍵與腳本列表

### ⌘⇧⌥⌃-1 - 未命名觸發點
- **Action**

### ⌘⇧⌥⌃-1 - 未命名觸發點
- **Action**

### ⌘⇧⌥⌃-1 - 未命名觸發點
- **Action**

### ⌘⇧⌥⌃-1 - 未命名觸發點
- **Action**

### Up - 8912960
- **Action**: `/Applications/Logseq.app`
- **Action**

### Down - 8912960
- **Show/Hide App**: `/Applications/Logseq.app`

### ⌘⇧⌥⌃-1 - 未命名觸發點
- **Action**

### ⌘⇧⌥⌃-1 - 未命名觸發點
- **Action**

### ⌘⇧⌥⌃-1 - 未命名觸發點
- **Action**

### ⌘⇧⌥⌃-1 - 未命名觸發點

### ⌘⇧⌥⌃-1 - 未命名觸發點
- **Action**

### Up - 8650753
- **Action**

### Down - 8650753
- **Action**

### ⌘⇧⌥⌃-1 - 未命名觸發點
- **Action**

### 42 - 0
- **Action**

### ⌘⇧⌥⌃-1 - 未命名觸發點
- **Action**

### 1006 - 0
- **Action**

### ⌘⇧⌥⌃-1 - 未命名觸發點
- **Action**

### Up - 8519684
- **Action**

### Down - 8519684
- **Action**

### Hyper/Media - ON Bluetooth
- **Action**

### Hyper/Media - OFF Bluetooth
- **Action**

### Hyper/Media - ON/OFF Bluetooth
- **Action**

### Hyper/Media - 262145
- **Async Script**: [查看腳本](scripts/script_194.sh)
- **HUD Overlay**: `{"BTTActionHUDBlur":true,"BTTActionHUDBackground":"0.000000, 0.000000, 0.000000, 0.000000","BTTIconConfigImageHeight":100,"BTTActionHUDPosition":0,"BTTActionHUDDetail":"","BTTActionHUDDuration":0.89999997615814209,"BTTActionHUDDisplayToUse":0,"BTTIconConfigImageWidth":100,"BTTActionHUDSlideDirection":0,"BTTActionHUDHideWhenOtherHUDAppears":false,"BTTActionHUDWidth":220,"BTTActionHUDAttributedTitle":"{\\rtf1\\ansi\\ansicpg1252\\cocoartf2709\n\\cocoatextscaling0\\cocoaplatform0{\\fonttbl\\f0\\fswiss\\fcharset0 Helvetica-Bold;}\n{\\colortbl;\\red255\\green255\\blue255;\\red0\\green0\\blue0;}\n{\\*\\expandedcolortbl;;\\cssrgb\\c0\\c0\\c0\\c84706\\cname labelColor;}\n\\pard\\tx560\\tx1120\\tx1680\\tx2240\\tx2800\\tx3360\\tx3920\\tx4480\\tx5040\\tx5600\\tx6160\\tx6720\\pardirnatural\\qc\\partightenfactor0\n\n\\f0\\b\\fs80 \\cf2 \\{bt_status\\}\\\n}","BTTActionHUDBorderWidth":0,"BTTActionHUDTitle":"","BTTActionHUDHeight":220}`

### Hyper/Media - 262145
- **Async Script**: [查看腳本](scripts/script_197.sh)
- **HUD Overlay**: `{"BTTActionHUDBlur":true,"BTTActionHUDBackground":"0.000000, 0.000000, 0.000000, 0.000000","BTTIconConfigImage":null,"BTTIconConfigImageHeight":100,"BTTActionHUDPosition":0,"BTTActionHUDDetail":"","BTTActionHUDDuration":0.89999997615814209,"BTTActionHUDDisplayToUse":0,"BTTIconConfigImageWidth":100,"BTTIconConfigSFSymbolName":"","BTTActionHUDSlideDirection":0,"BTTActionHUDHideWhenOtherHUDAppears":false,"BTTActionHUDWidth":220,"BTTActionHUDAttributedTitle":"{\\rtf1\\ansi\\ansicpg1252\\cocoartf2709\n\\cocoatextscaling0\\cocoaplatform0{\\fonttbl\\f0\\fswiss\\fcharset0 Helvetica-Bold;}\n{\\colortbl;\\red255\\green255\\blue255;\\red0\\green0\\blue0;}\n{\\*\\expandedcolortbl;;\\cssrgb\\c0\\c0\\c0\\c84706\\cname labelColor;}\n\\pard\\tx560\\tx1120\\tx1680\\tx2240\\tx2800\\tx3360\\tx3920\\tx4480\\tx5040\\tx5600\\tx6160\\tx6720\\pardirnatural\\qc\\partightenfactor0\n\n\\f0\\b\\fs80 \\cf2 \\{bt_status\\}}","BTTActionHUDBorderWidth":0,"BTTActionHUDTitle":"","BTTIconConfigIconType":1,"BTTActionHUDHeight":220}`

### F8 - Keyboard Shortcut

### F8 - Keyboard Shortcut

### F8 - Keyboard Shortcut

### F8 - Keyboard Shortcut

### F8 - Keyboard Shortcut

### Hyper/Media - 262145
- **Async Script**: `# 取得 blueutil 的路徑
if [ -f "/opt/homebrew/bin/blueutil" ]; then
  BLUEUTIL_PATH="/opt/homebrew/bin/blueutil"
elif [ -f "/usr/local/bin/blueutil" ]; then
  BLUEUTIL_PATH="/usr/local/bin/blueutil"
else
  echo "錯誤：找不到 blueutil"
  exit 1
fi

# 切換藍牙狀態
$BLUEUTIL_PATH -p toggle
sleep 0.5

# 獲取新狀態
NEW_STATUS=$($BLUEUTIL_PATH -p)

# 根據新狀態，"echo" 出結果文字
if [ "$NEW_STATUS" = "1" ]; then
  echo "藍牙 ON"
else
  echo "藍牙 OFF"
fi`

## 🛠️ 常見問題與最佳實踐 (Troubleshooting)

### 左 Shift 單鍵切換語言 (防連點與雙擊設定)
當在 BTT 中使用「單一修飾鍵」 (如左 Shift) 作為切換中英文的快捷鍵時，經常會遇到「連點」、「偶爾失效」或「自動雙擊」的問題。這是因為單修飾鍵如果在還沒放開時就觸發，極容易被系統判定為多次觸發或與系統原生快捷鍵疊加衝突。

**✅ 完美的防彈跳濾波設定 (Anti-bounce) 調整方法：**
1. **棄用雙快捷鍵組合**：建議將 Action 直接改為系統原生的 **`Change Input Source`** (切換輸入法)，避免 BTT 模擬送出 `Ctrl + Space` 時，與手指實際壓著的 Shift 鍵結合成 `Ctrl + Shift + Space` 導致失效。
2. 進入該左 Shift 觸發點的 **「進階設定 (Advanced Configuration - 齒輪圖示)」**：
   - **放開才開槍 (Key Up)**：在動作表格中，確認有一行是 **`Modifier Up`** (放開按鍵)，並且將其右側的 **`Required` (必須)** 打勾。
   - **防連點冷卻時間**：將左下方滑桿 **`Trigger only if no further keyboard input is recognized for:`** (只有在確認沒有後續按鍵時才觸發) 往右拖曳，設定為 **`0.1` 到 `0.15` seconds**。這能完美過濾手抖或實體鍵盤回彈時的雙重微小電訊號。
