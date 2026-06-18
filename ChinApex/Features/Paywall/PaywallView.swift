import SwiftUI

// MARK: - 完整版付费墙（一次买断 ¥22）

struct PaywallView: View {
    @ObservedObject private var purchase = PurchaseManager.shared
    @Environment(\.dismiss) private var dismiss

    private var price: String { purchase.product?.displayPrice ?? "¥22" }

    var body: some View {
        ScrollView {
            VStack(spacing: Spacing.lg) {
                hero
                VStack(alignment: .leading, spacing: Spacing.md) {
                    benefit("crown.fill", .apexGold, "登科之路全 \(MainLineData.nodes.count) 关", "字词→阅读→文言→诗歌→作文，完整主线")
                    benefit("eye.fill", .apexLava, "采分殿堂全部透视战例", "逐题拆采分点 + 阅卷人批注")
                    benefit("list.bullet.rectangle.fill", .apexStarBlue, "阅读题组 \(ReadingQuestionSetData.all.count) 篇完整训练", "一篇材料连续 3 问，定位出处再组织答案")
                    benefit("square.and.pencil", .stageSenior, "作文工坊完整精讲", "\(CompositionData.all.count) 道材料作文 + \(CompositionUpgradeData.all.count) 张升格卡 + 素材骨架")
                    benefit("text.magnifyingglass", .apexMystery, "文言与诗歌专项全开", "\(ClassicalData.words.count) 个实虚词、\(ClassicalData.sentences.count) 句对译、\(SceneStoryData.all.count) 篇诗境")
                    benefit("infinity", .apexStarBlue, "一次买断，永久使用", "无订阅、无续费，内容持续更新")
                    benefit("arrow.clockwise", .apexEmerald, "支持恢复购买", "换机登录同一 Apple 账号即可恢复")
                }
                .cardSurface()

                Text("免费已开放：登科之路前 \(PurchaseManager.freeNodeCount) 关、采分殿堂前 \(PurchaseManager.freeCaseCount) 战例、诗境前 \(PurchaseManager.freeSceneCount) 篇、文言对译前 \(PurchaseManager.freeClassicalSentenceCount) 句、完整题组前 \(PurchaseManager.freeReadingSetCount) 篇、作文精讲前 \(PurchaseManager.freeCompositionPromptCount) 道。默写星图、术语模板、原文定位与错题复习继续免费。")
                    .font(.footnote).foregroundColor(.secondary)
                    .fixedSize(horizontal: false, vertical: true)

                Button { Task { await purchase.purchase() } } label: {
                    HStack {
                        if purchase.isPurchasing { ProgressView().tint(.white) }
                        else { Image(systemName: "lock.open.fill") }
                        Text(purchase.isPurchasing ? "处理中…" : "立即解锁  \(price)").fontWeight(.bold)
                    }
                    .foregroundColor(.white).frame(maxWidth: .infinity).padding(Spacing.lg)
                    .background(Color.apexLava).cornerRadius(Radius.inner)
                }
                .buttonStyle(.plain)
                .disabled(purchase.isPurchasing)

                Button { Task { await purchase.restore() } } label: {
                    Text("恢复购买").font(.footnote).underline().foregroundColor(.secondary)
                }
                .disabled(purchase.isPurchasing)

                if let err = purchase.errorMessage {
                    Text(err).font(.caption).foregroundColor(.apexDanger).multilineTextAlignment(.center)
                }

                Text("购买通过 Apple 账户完成，换机后可在「恢复购买」找回。")
                    .font(.system(size: 10)).foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
            }
            .padding(Spacing.xl)
            .readableWidth(520)
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .task { if purchase.product == nil { await purchase.loadProduct() } }
        .onChange(of: purchase.isUnlocked) { if $0 { dismiss() } }
    }

    private var hero: some View {
        VStack(spacing: Spacing.sm) {
            Image(systemName: "scroll.fill").font(.system(size: 44)).foregroundColor(.white)
            Text("解锁完整版").font(.system(size: 24, weight: .black, design: .serif)).foregroundColor(.white)
            Text("主线、采分、阅读、作文、文言、诗歌一次全开").font(.subheadline).foregroundColor(.white.opacity(0.9))
        }
        .frame(maxWidth: .infinity).padding(.vertical, Spacing.xxl)
        .background(LinearGradient(colors: [.apexLava, .apexMystery], startPoint: .topLeading, endPoint: .bottomTrailing))
        .cornerRadius(Radius.hero)
    }

    private func benefit(_ icon: String, _ color: Color, _ title: String, _ desc: String) -> some View {
        HStack(alignment: .top, spacing: Spacing.md) {
            Image(systemName: icon).foregroundColor(color).frame(width: 28)
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(.subheadline).fontWeight(.semibold)
                Text(desc).font(.caption).foregroundColor(.secondary)
            }
            Spacer()
        }
    }
}
