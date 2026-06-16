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
                    benefit("infinity", .apexStarBlue, "一次买断，永久使用", "无订阅、无续费，内容持续更新")
                    benefit("arrow.clockwise", .apexEmerald, "支持恢复购买", "换机登录同一 Apple 账号即可恢复")
                }
                .cardSurface()

                Text("已免费试学前 \(PurchaseManager.freeNodeCount) 关")
                    .font(.footnote).foregroundColor(.secondary)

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
            Text("一杯奶茶钱，拿下整套采分点透视").font(.subheadline).foregroundColor(.white.opacity(0.9))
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
