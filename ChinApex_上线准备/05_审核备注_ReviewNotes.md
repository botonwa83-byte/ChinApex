# 审核备注（App Review Information）

> 位置：App Store Connect → App 版本 → “App 审核信息” → 备注（Notes）。
> 目的：让审核员顺利测试内购与主要功能，减少 Metadata Rejected。

---

## 联系人信息（必填）

- 名字 / 姓氏：（填你的真实姓名）
- 电话：（可被联系到的号码）
- 邮箱：botonwa83@gmail.com

## 登录账号

本应用无需注册或登录，无需 demo 账号即可体验免费内容和进入付费墙。

## 审核备注（建议英文+中文，复制到 Notes 框）

```text
ChinApex is an offline Chinese language study app for middle/high school students. No account or login is required.

IN-APP PURCHASE
- There is one non-consumable IAP: "Full Version Unlock" (product ID: com.chinapex.app.full_unlock), a one-time purchase, no subscription.
- Free content includes: the first 4 main-path levels, the first 2 scoring-point cases, the first 4 poem-scene stories, the first 6 classical translation exercises, the first 6 complete reading sets, and the first 6 composition prompts. Dictation atlas, term templates, evidence locating, smart review and mistake book remain free.
- To reach the paywall: open the first tab "登科之路" and tap the unlock banner at the top, or open the "更多 (More)" tab and tap "解锁完整版 (Unlock Full Version)".
- A "Restore Purchase (恢复购买)" button is provided on the paywall.
- The app uses StoreKit 2 and verifies entitlements via Transaction.currentEntitlements on launch.

PRIVACY
- The app collects no user data, requests no system permissions, and contains no third-party ad/analytics SDKs. All learning progress is stored locally on the device via UserDefaults.

CONTENT
- The app focuses on Chinese language learning: reading comprehension, classical Chinese, poetry, dictation, composition and language usage. It does not fabricate exam-paper sources.

Thank you for the review.
```

```text
中文版：
ChinApex 是面向初高中学生的离线语文学习 App，无需注册或登录即可使用。

内购：仅一个非消耗型内购“完整版解锁”（com.chinapex.app.full_unlock），一次性买断，非订阅。
免费内容：登科之路前 4 关、采分殿堂前 2 道战例、诗境前 4 篇、文言对译前 6 句、完整阅读题组前 6 篇、作文精讲前 6 道。默写星图、术语模板、原文定位、智能复习和错题本永久免费。
到达付费墙路径：底部“登科之路”首页顶部解锁入口，或底部“更多”标签 → 点“解锁完整版”。付费墙含“恢复购买”按钮。
隐私：不收集任何用户数据、不申请任何系统权限、无第三方 SDK，学习进度仅存本地。
```

## 常见拒因预防

- **3.1.1 内购**：付费功能必须走 IAP。当前代码使用 StoreKit 2；不要在 App 内引导站外支付。
- **Guideline 2.1 缺信息**：首次提交必须在版本页勾选内购随版本一起提交，否则审核可能无法测试购买。
- **隐私政策**：隐私政策 URL 必须可访问，且 App Privacy 问卷要与实际一致。
- **购买恢复**：非消耗型内购必须可恢复购买。当前付费墙已有“恢复购买”按钮。
- **教育内容**：如审核问及内容来源，可说明 App 不冒充真题年份，题目为原创或通行题型训练，重点是采分点自评。

## 后台 URL（启用 GitHub Pages 后填写）

- 支持网址：`https://botonwa83-byte.github.io/chinapex/support.html`
- 隐私政策网址：`https://botonwa83-byte.github.io/chinapex/privacy.html`
- 营销网址（选填）：`https://botonwa83-byte.github.io/chinapex/`
