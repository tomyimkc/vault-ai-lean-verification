# Vault AI Lean 规则库 — 验证资料包

[English](README.md) · [繁體中文](README.zh-Hant.md)

本储存库是内置于 **Vault AI**（Hokma 核码，hokma.build）的 Lean 规则库的公开验证资料包。
它的用途，是让客户的工程师可以核对产品页上的说法，而无须取得规则库本身。

## 内容

| 路径 | 内容 |
| --- | --- |
| `REPORT.md` | 验证报告：范围、方法、结果、已修正项目、仍未解决项目、不作声明的事项。另有繁体中文及简体中文版本。 |
| `SHA256SUMS` | App 内八项产物的 SHA-256，记录于 2026 年 12 月 23 日。 |
| `TOOLCHAIN.md` | Lean 版本及安装方法。 |
| `sample/HokmaSample.lean` | 24 条法例规则中的两条（最低工资、查阅资料要求），连同定义及边界定理。 |
| `sample/check.sh` | 一条指令，用 Lean 核心重新核对样本内所有定理。 |
| `LICENSE` | 仅供评估的授权。 |

## 不包括在内

没有规则目录、没有完整源码、没有已编译的函数库、没有测试向量、没有应用程序码。
178 条工程规则及其余 22 条法例规则不在本储存库内。

## 重新核对样本

```sh
sh sample/check.sh                 # 需要 PATH 上有 Lean 4.36.0
LEAN=/path/to/lean sh sample/check.sh
```

预期输出以这一行结尾：

```text
OK: every theorem in HokmaSample.lean was checked by the Lean kernel; no sorry.
```

## 授权

仅供评估：你可以阅读、复制及执行本储存库，以评估 Hokma 核码 / Vault AI。不得作其他用途。见 `LICENSE`。

## 联络

HKMAC AI · enterprise@hokma.build · https://hokma.build/lean/
