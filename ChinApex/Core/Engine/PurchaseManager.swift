import StoreKit
import SwiftUI

// MARK: - 完整版解锁 IAP（StoreKit 2 · 一次性买断 ¥22 · 非消耗型）
//
// 产品 ID：com.chinapex.app.full_unlock（价格在 App Store Connect 配置）
// 免费档：登科之路前 freeNodeCount 关（初中全部 + 高中前几关，含 1 个采分点透视 Boss）
//        + 各专项前若干条试学 + 默写星图 / 术语模板库 / 原文定位 / 错题本 / 智能复习永久免费。
// 解锁后：主线 15 关、采分殿堂、完整题组、作文工坊、文言对译、诗境穿越与后续更新全开。
// 本地 UserDefaults 缓存即时呈现，启动时 Transaction.currentEntitlements 核验防破解。

final class PurchaseManager: ObservableObject {
    static let shared = PurchaseManager()

    let productID = "com.chinapex.app.full_unlock"

    /// 免费档常量。改动需同步 ChinApexTests.testFreeTierPolicy。
    static let freeNodeCount = 4    // 登科之路前 4 关（初中 2 关 + 信息类阅读 + 文学类小说）
    static let freeCaseCount = 2    // 采分殿堂前 2 道透视战例
    static let freeSceneCount = 4   // 诗境穿越前 4 篇
    static let freeClassicalSentenceCount = 6   // 文言对译前 6 句
    static let freeReadingSetCount = 6  // 完整阅读题组前 6 篇，原文定位单点训练继续免费
    static let freeCompositionPromptCount = 6   // 作文精讲前 6 道，升格/素材作为完整版能力

    @Published private(set) var isUnlocked: Bool = false
    @Published private(set) var product: Product?
    @Published private(set) var isPurchasing: Bool = false
    @Published private(set) var errorMessage: String?

    private let storageKey = "chinapex_full_unlocked"

    private init() {
        isUnlocked = UserDefaults.standard.bool(forKey: storageKey)
        Task {
            await loadProduct()
            await refreshEntitlements()
        }
    }

    // MARK: 免费档判定

    func isNodePremiumLocked(_ node: LearningNode) -> Bool {
        guard !isUnlocked else { return false }
        return node.order > Self.freeNodeCount
    }

    func isProblemPremiumLocked(_ problem: ChineseProblem) -> Bool {
        guard !isUnlocked else { return false }
        guard let nid = problem.nodeId, let node = MainLineData.node(id: nid) else { return false }
        return node.order > Self.freeNodeCount
    }

    func isCasePremiumLocked(index: Int) -> Bool {
        guard !isUnlocked else { return false }
        return index >= Self.freeCaseCount
    }

    func isScenePremiumLocked(index: Int) -> Bool {
        guard !isUnlocked else { return false }
        return index >= Self.freeSceneCount
    }

    func isClassicalSentencePremiumLocked(index: Int) -> Bool {
        guard !isUnlocked else { return false }
        return index >= Self.freeClassicalSentenceCount
    }

    func isReadingSetPremiumLocked(index: Int) -> Bool {
        guard !isUnlocked else { return false }
        return index >= Self.freeReadingSetCount
    }

    func isCompositionPromptPremiumLocked(index: Int) -> Bool {
        guard !isUnlocked else { return false }
        return index >= Self.freeCompositionPromptCount
    }

    func isCompositionWorkshopPremiumLocked() -> Bool {
        guard !isUnlocked else { return false }
        return true
    }

    // MARK: StoreKit

    @MainActor
    func loadProduct() async {
        do {
            let products = try await Product.products(for: [productID])
            product = products.first
        } catch {
            // 沙盒未配置时静默失败，价格降级显示
        }
    }

    @MainActor
    func purchase() async {
        guard let product else {
            errorMessage = "获取产品信息失败，请检查网络后重试"
            return
        }
        isPurchasing = true
        errorMessage = nil
        defer { isPurchasing = false }
        do {
            let result = try await product.purchase()
            switch result {
            case .success(let verification):
                let transaction = try checkVerified(verification)
                await transaction.finish()
                unlock()
            case .userCancelled:
                break
            case .pending:
                errorMessage = "购买待处理（可能需要家长确认），完成后将自动解锁"
            @unknown default:
                break
            }
        } catch {
            errorMessage = "购买失败：\(error.localizedDescription)"
        }
    }

    @MainActor
    func restore() async {
        isPurchasing = true
        errorMessage = nil
        defer { isPurchasing = false }
        do {
            try await AppStore.sync()
            await refreshEntitlements()
            if !isUnlocked { errorMessage = "未找到购买记录" }
        } catch {
            errorMessage = "恢复失败：\(error.localizedDescription)"
        }
    }

    func refreshEntitlements() async {
        for await result in Transaction.currentEntitlements {
            if case .verified(let tx) = result,
               tx.productID == productID,
               tx.revocationDate == nil {
                await MainActor.run { unlock() }
                return
            }
        }
    }

    @MainActor
    private func unlock() {
        isUnlocked = true
        UserDefaults.standard.set(true, forKey: storageKey)
    }

    private func checkVerified<T>(_ result: VerificationResult<T>) throws -> T {
        switch result {
        case .unverified(_, let error): throw error
        case .verified(let value): return value
        }
    }
}
