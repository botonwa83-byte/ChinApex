import SwiftUI

// MARK: - 登科之路（主线脊梁 + 首页仪表盘）

struct AscentPathView: View {
    @ObservedObject private var progress = ProgressManager.shared
    @ObservedObject private var purchase = PurchaseManager.shared
    @State private var showPaywall = false

    private var nodes: [LearningNode] { MainLineData.nodes }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: Spacing.lg) {
                    dashboard
                    if !purchase.isUnlocked { unlockBanner }
                    ForEach(nodes) { node in
                        nodeLink(node)
                    }
                }
                .padding(Spacing.xl)
                .readableWidth()
            }
            .background(Color.apexBackground.ignoresSafeArea())
            .navigationTitle("登科之路")
            .sheet(isPresented: $showPaywall) { PaywallView() }
        }
    }

    // MARK: 仪表盘

    private var dashboard: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            Text("从字词根基到全卷压轴 · 15 关")
                .font(.system(size: 20, weight: .black, design: .serif))
            HStack(spacing: Spacing.md) {
                stat("\(progress.completedNodeCount)/\(nodes.count)", "已通关", .apexEmerald)
                stat("\(progress.streak)", "连续天数", .apexLava)
                stat("\(Int(progress.overallAccuracy * 100))%", "正确率", .apexStarBlue)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
    }

    private func stat(_ value: String, _ label: String, _ color: Color) -> some View {
        VStack(spacing: 2) {
            Text(value).font(.system(size: 22, weight: .bold, design: .rounded)).foregroundColor(color)
            Text(label).font(.caption2).foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
    }

    private var unlockBanner: some View {
        Button { showPaywall = true } label: {
            HStack(spacing: Spacing.md) {
                Image(systemName: "crown.fill").font(.title3).foregroundColor(.apexGold)
                VStack(alignment: .leading, spacing: 2) {
                    Text("解锁完整版").font(.headline).foregroundColor(.primary)
                    Text("免费试学前 \(PurchaseManager.freeNodeCount) 关 · 一次买断全 \(nodes.count) 关")
                        .font(.caption).foregroundColor(.secondary)
                }
                Spacer()
                Text(purchase.product?.displayPrice ?? "¥22")
                    .font(.subheadline).fontWeight(.bold).foregroundColor(.apexLava)
            }
            .cardSurface(padding: Spacing.lg)
        }
        .buttonStyle(.plain)
    }

    // MARK: 节点

    @ViewBuilder
    private func nodeLink(_ node: LearningNode) -> some View {
        if purchase.isNodePremiumLocked(node) {
            Button { showPaywall = true } label: { nodeRow(node, locked: true) }
                .buttonStyle(.plain)
        } else {
            NavigationLink { NodeDetailView(node: node) } label: { nodeRow(node, locked: false) }
                .buttonStyle(.plain)
        }
    }

    private func nodeRow(_ node: LearningNode, locked: Bool) -> some View {
        let completed = progress.isNodeCompleted(node)
        let prog = progress.nodeProgress(node)
        return HStack(spacing: Spacing.md) {
            ZStack {
                Circle().fill(node.stage.color.opacity(locked ? 0.25 : 1)).frame(width: 32, height: 32)
                if locked {
                    Image(systemName: "lock.fill").font(.caption).foregroundColor(.white)
                } else if completed {
                    Image(systemName: "checkmark").font(.caption.bold()).foregroundColor(.white)
                } else {
                    Text("\(node.order)").font(.system(size: 14, weight: .bold, design: .rounded)).foregroundColor(.white)
                }
            }
            VStack(alignment: .leading, spacing: 4) {
                Text(node.title).font(AppFont.cardTitle).foregroundColor(.primary)
                Text(node.tagline).font(.caption).foregroundColor(.secondary).lineLimit(1)
                HStack(spacing: 6) {
                    TagChip(text: node.stage.shortTitle, color: node.stage.color)
                    if node.bossCaseId != nil { TagChip(text: "采分点透视", color: .apexGold) }
                    if !node.problemIds.isEmpty && !locked {
                        Text("\(Int(prog * 100))%").font(AppFont.chip).foregroundColor(.secondary)
                    }
                }
            }
            Spacer()
            Image(systemName: "chevron.right").font(.caption).foregroundColor(.secondary)
        }
        .cardSurface(padding: Spacing.lg)
    }
}
