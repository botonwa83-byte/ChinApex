# ChinApex 上线准备包

生成于 2026-06-18，对应版本 1.1.0(2)，Bundle ID `com.chinapex.app`。

## 文件导览

| 文件 | 用途 |
|------|------|
| `00_上线总检查清单.md` | 从这里开始：阻断项、后台待办、已验证项 |
| `01_App Store商品信息.md` | 名称、副标题、关键词、描述、更新说明，可直接复制 |
| `02_隐私政策_PrivacyPolicy.md` | 隐私政策正文，需托管成 ASC 可访问 URL |
| `03_用户协议_EULA.md` | 用户协议正文 |
| `04_App隐私问卷答案.md` | App Privacy 问卷答案，结论：不收集数据 |
| `05_审核备注_ReviewNotes.md` | 审核备注，中英双语，含内购测试路径 |
| `06_内购配置_IAP.md` | ASC 内购参数，产品 ID 与代码一致性核对 |
| `07_年龄分级问卷.md` | 年龄分级逐项答案，建议 4+ |
| `08_截图与素材清单.md` | 截图尺寸、建议取景、内购截图要求 |
| `09_GitHub_Pages_托管说明.md` | privacy / terms / support 静态页托管说明 |
| `docs/` | 可直接托管的隐私政策、用户协议、技术支持 HTML |
| `素材/` | 截图和图标素材占位目录 |

## 当前工程已验证

- Release 设备目标构建通过：`BUILD SUCCEEDED`
- 单元测试通过：46 tests, 0 failures
- App 图标为 1024 x 1024，`hasAlpha: no`
- StoreKit 2 购买、恢复购买、启动核验代码已实现
- IAP 入口已放到首页和更多页，购买后按 `isUnlocked` 隐藏
- 版本号：1.1.0(2)，最低 iOS 16.0，通用 App（iPhone + iPad）

## 还需上线前完成

1. 推送代码并启用 GitHub Pages，拿到隐私政策和支持 URL。
2. App Store Connect 创建非消耗型内购 `com.chinapex.app.full_unlock`，并随 App 版本一起提交。
3. 将隐私政策 / 用户协议链接接入 App 付费墙或更多页。
4. 补 `PrivacyInfo.xcprivacy`，声明 UserDefaults required reason API。
5. Archive 签名上传，填元数据、上传截图，走 TestFlight / Sandbox IAP 验证。

我没有执行 git commit / push，也没有修改 App Store Connect 后台。
