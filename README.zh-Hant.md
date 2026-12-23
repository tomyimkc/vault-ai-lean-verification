# Vault AI Lean 規則庫 — 驗證資料包

[English](README.md) · [简体中文](README.zh-Hans.md)

本儲存庫是內置於 **Vault AI**（Hokma 核碼，hokma.build）的 Lean 規則庫的公開驗證資料包。
它的用途，是讓客戶的工程師可以核對產品頁上的說法，而無須取得規則庫本身。

## 內容

| 路徑 | 內容 |
| --- | --- |
| `REPORT.md` | 驗證報告：範圍、方法、結果、已修正項目、仍未解決項目、不作聲明的事項。另有繁體中文及簡體中文版本。 |
| `SHA256SUMS` | App 內八項產物的 SHA-256，記錄於 2026 年 12 月 23 日。 |
| `TOOLCHAIN.md` | Lean 版本及安裝方法。 |
| `sample/HokmaSample.lean` | 24 條法例規則中的兩條（最低工資、查閱資料要求），連同定義及邊界定理。 |
| `sample/check.sh` | 一條指令，用 Lean 核心重新核對樣本內所有定理。 |
| `LICENSE` | 僅供評估的授權。 |

## 不包括在內

沒有規則目錄、沒有完整源碼、沒有已編譯的函式庫、沒有測試向量、沒有應用程式碼。
178 條工程規則及其餘 22 條法例規則不在本儲存庫內。

## 重新核對樣本

```sh
sh sample/check.sh                 # 需要 PATH 上有 Lean 4.36.0
LEAN=/path/to/lean sh sample/check.sh
```

預期輸出以這一行結尾：

```text
OK: every theorem in HokmaSample.lean was checked by the Lean kernel; no sorry.
```

## 授權

僅供評估：你可以閱讀、複製及執行本儲存庫，以評估 Hokma 核碼 / Vault AI。不得作其他用途。見 `LICENSE`。

## 聯絡

HKMAC AI · enterprise@hokma.build · https://hokma.build/lean/
