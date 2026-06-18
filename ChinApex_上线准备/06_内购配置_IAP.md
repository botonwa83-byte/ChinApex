# 内购配置（In-App Purchase）

> 位置：App Store Connect → 你的 App → Monetization → In-App Purchases。
> 代码中的产品 ID 写死为 `com.chinapex.app.full_unlock`，后台必须完全一致，否则 StoreKit 取不到商品。

---

## 商品参数

| 字段 | 值 |
|------|-----|
| 类型 | 非消耗型 / Non-Consumable |
| 产品 ID | `com.chinapex.app.full_unlock` |
| 参考名称（仅后台可见） | ChinApex Full Unlock |
| 价格 | ¥22（按 ASC 实际价格档选择最接近档位；代码内 `¥22` 只是兜底文案） |
| 清除以供销售 | 是 |

## 本地化（简体中文）

| 字段 | 建议值 |
|------|--------|
| 显示名称 | 完整版解锁 |
| 描述 | 一次买断，解锁登科之路全部 15 关、采分殿堂、完整阅读题组、作文工坊、文言对译进阶与诗歌专项内容。无订阅、无续费，支持换机恢复购买。 |

## 免费 / 付费边界（与代码一致）

源码位置：`ChinApex/Core/Engine/PurchaseManager.swift`

| 项目 | 免费档 |
|------|--------|
| 登科之路 | 前 4 关 |
| 采分殿堂 | 前 2 道战例 |
| 诗境穿越 | 前 4 篇 |
| 文言对译 | 前 6 句 |
| 完整阅读题组 | 前 6 篇 |
| 作文精讲 | 前 6 道 |
| 默写星图 / 术语模板 / 原文定位 / 错题复习 | 免费 |

## 审核所需

- 内购截图：上传一张展示“完整版解锁”的付费墙截图。
- 审核备注：说明到达付费墙路径（见 `05_审核备注_ReviewNotes.md`）。
- 首次提交 App + 新内购时，必须在 App 版本页底部的 “App 内购买项目” 区域勾选本内购，随版本一起提交。

## 与代码的一致性核对

- `PurchaseManager.productID = "com.chinapex.app.full_unlock"` ✅
- `.storekit` 文件中产品 ID：`com.chinapex.app.full_unlock` ✅
- StoreKit 2 购买流程：`Product.products` → `purchase()` → verified transaction → `finish()` → unlock ✅
- 恢复购买：`AppStore.sync()` + `Transaction.currentEntitlements` ✅
- 启动核验：`refreshEntitlements()` ✅

## 本地联调

- 仓库内置 `ChinApex.storekit`，Scheme 已挂 StoreKit 配置。
- 用 Xcode Run 时，点击“立即解锁”应弹出 StoreKit 测试购买弹窗。
- 命令行 `simctl launch` 方式通常不会加载 StoreKit 配置，价格可能显示兜底 `¥22`。
- 上架前仍需真机 / TestFlight / Sandbox Apple ID 完整测试购买和恢复。
