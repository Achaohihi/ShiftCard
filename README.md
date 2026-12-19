![打卡小計｜拍下打卡紙，早晚班分開算](docs/cover.svg)

# 打卡小計 · ShiftCard

**Android 8.0 以上　·　離線辨識　·　繁體中文　·　超 製作**

拍照或從相簿匯入四欄打卡紙，自動分辨正反面。點開日期，四個打卡時間會與照片逐格對齊，方便核對。

## 下載 v1.3.1

| 安裝檔 | 適用裝置 |
| --- | --- |
| **[下載 ARM64 版](https://github.com/Achaohihi/ShiftCard/releases/download/v1.3.1/ShiftCard-v1.3.1-arm64.apk)** | 大部分近年的 Android 手機，建議先選這個版本 |
| [下載通用版](https://github.com/Achaohihi/ShiftCard/releases/download/v1.3.1/ShiftCard-v1.3.1-universal.apk) | 較舊的手機、x86 裝置，或 ARM64 版不相容時 |

[版本紀錄與檔案校驗](https://github.com/Achaohihi/ShiftCard/releases)　·　[回報問題](https://github.com/Achaohihi/ShiftCard/issues)

**本次更新**　早晚班的工時現在會寫成 **5+5 小時**，保留兩段數字，計算方式不變。手機桌面名稱統一為「打卡小計」。

## 三步看懂一張卡

1. **匯入**　拍下完整的一張卡，保留日期欄和四個打卡欄。正面對應 1～15 日，反面對應 16～31 日。
2. **核對**　點開日期，把時間和下方原圖逐格比對。程式會嘗試修正打錯格的時間，遇到壓線、反光或淡字時請特別核對。
3. **彙整**　匯入同一人的另一面即可查看全月合計。換人前先複製明細，再按「下一張」清除紀錄。

## 工時怎麼算？

預設按半小時計算。上班取最近的整點或半點，正好相差 15 分鐘時往後取。下班往前取，每班扣 30 分鐘休息。

| 班別 | 實際打卡 | 計算時段 | 扣休息後 |
| --- | --- | --- | --- |
| 早班 | 09:28–15:02 | 09:30–15:00 | 5 小時 |
| 晚班 | 16:27–22:15 | 16:30–22:00 | 5 小時 |

當日顯示 **5+5 小時**，全月合計增加 **10 小時**。缺卡的班段不計入合計。遲到分鐘依最近半小時推估，請以實際排班核對。需要逐分鐘計算時，可在「更多」切換。

## 隱私與更新

打卡照片在手機上辨識。App 在本機保留目前的打卡格影像和明細。回報問題時，請遮住姓名及其他個人資料。

v1.1 至 v1.3 可直接更新。v1.0 的套件名稱不同，資料不會自動轉移。

<details>
<summary><strong>開發者資訊與建置方式</strong></summary>

原始專案曾遺失，這份重建版整合了從舊 APK 還原的 Smali 程式和後續新增的 Java 程式。沒有完整的早期 Java 原始碼或模型訓練資料。

- `src/` 包含新版介面、辨識重試、格線處理和字形比對。
- `app/` 包含 Android 資源、Smali、辨識模型和 ONNX Runtime 函式庫。
- `tools/compile-only.jar` 由早期 APK 轉換而來，只供編譯時參照。執行時使用 app 內的實作。
- `tests/` 包含工時計算與錯格對齊的回歸測試。未收錄使用者照片。
- `SHA256SUMS` 列出 v1.3.1 發行檔的雜湊值。

通用版分三段存放在 packages。於 Linux 或 WSL 執行 `bash assemble.sh` 可合併出 `ShiftCard-v1.3.1-universal.apk`，自動比對 SHA-256，並解出建置所需的四個 ONNX Runtime 函式庫。建置腳本會自動完成這一步。

使用 Linux x86_64 或 WSL，準備 Java 21、Bash、curl、zip、unzip 及 sha256sum，執行以下指令。首次建置需連網下載工具，腳本會比對 tools/checksums。

```bash
bash build.sh
```

預設在 out 產生未簽署 APK。若要自行簽署，將 SHIFT_KEYSTORE 與 SHIFT_PASS_FILE 設為專案外的金鑰庫及密碼檔路徑再執行。自行簽署的版本無法直接更新官方簽章的安裝包。發行私鑰和密碼不在儲存庫內。

第三方元件的授權和聲明收錄於 app/assets。

</details>
