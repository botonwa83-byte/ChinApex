import SwiftUI

// MARK: - 登科之路（主线脊梁 + 首页仪表盘）

struct AscentPathView: View {
    @ObservedObject private var progress = ProgressManager.shared
    @ObservedObject private var purchase = PurchaseManager.shared
    @ObservedObject private var daily = DailyPlanManager.shared
    @State private var showPaywall = false

    private var nodes: [LearningNode] { MainLineData.nodes }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: Spacing.lg) {
                    if !purchase.isUnlocked { unlockBanner }
                    dashboard
                    dailyPlanCard
                    compositionFocusSection
                    quickAccessSection
                    AdaptiveCardGrid(data: nodes, narrowColumns: 1, wideColumns: 2) { node in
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

    // MARK: 作文首页重点入口

    private var compositionFocusSection: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            SectionHeader(title: "作文提分主线", systemImage: "square.and.pencil", accent: .stageSenior)
            NavigationLink { CompositionWorkshopView() } label: {
                VStack(alignment: .leading, spacing: Spacing.md) {
                    HStack(alignment: .top, spacing: Spacing.md) {
                        Image(systemName: "pencil.and.outline")
                            .font(.title2)
                            .foregroundColor(.white)
                            .frame(width: 46, height: 46)
                            .background(Color.stageSenior)
                            .clipShape(RoundedRectangle(cornerRadius: Radius.inner))
                        VStack(alignment: .leading, spacing: 4) {
                            Text("作文工坊 · 从审题到成文")
                                .font(.headline.weight(.black))
                                .foregroundColor(.primary)
                            Text("\(CompositionData.all.count) 道母题 · \(CompositionUpgradeData.all.count) 张升格卡 · \(EssayMaterialData.figures.count) 个人物素材 · \(CompositionAssemblyData.all.count) 套组装法")
                                .font(.caption)
                                .foregroundColor(.secondary)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                        Spacer(minLength: 0)
                        Image(systemName: "chevron.right")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }

                    HStack(spacing: Spacing.sm) {
                        miniStep("审题", "抓关键词", .apexStarBlue)
                        miniStep("素材", "贴标签", .apexEmerald)
                        miniStep("升格", "二改句", .apexLava)
                        miniStep("成文", "组装法", .apexGold)
                    }
                }
                .cardSurface()
                .overlay(RoundedRectangle(cornerRadius: Radius.card).stroke(Color.stageSenior.opacity(0.35), lineWidth: 1))
            }
            .buttonStyle(.plain)
        }
    }

    private func miniStep(_ title: String, _ subtitle: String, _ color: Color) -> some View {
        VStack(spacing: 2) {
            Text(title)
                .font(.caption.bold())
                .foregroundColor(color)
                .lineLimit(1)
            Text(subtitle)
                .font(.caption2)
                .foregroundColor(.secondary)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
        }
        .frame(maxWidth: .infinity, minHeight: 44)
        .background(color.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: Radius.inner))
    }

    // MARK: 高频提分入口

    private var quickAccessSection: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            SectionHeader(title: "高频提分入口", systemImage: "bolt.fill", accent: .apexLava)
            LazyVGrid(columns: [GridItem(.flexible(), spacing: Spacing.md),
                                GridItem(.flexible(), spacing: Spacing.md)], spacing: Spacing.md) {
                NavigationLink { DictationStarView() } label: {
                    shortcutCard(icon: "sparkles",
                                 title: "默写星图",
                                 subtitle: "\(DictationData.all.count) 篇查缺补漏",
                                 color: .apexGold)
                }.buttonStyle(.plain)

                NavigationLink { EvidenceTrainingView() } label: {
                    shortcutCard(icon: "doc.text.magnifyingglass",
                                 title: "阅读题组",
                                 subtitle: "\(ReadingQuestionSetData.all.count) 篇完整材料",
                                 color: .apexStarBlue)
                }.buttonStyle(.plain)

                NavigationLink { ScoringHallView() } label: {
                    shortcutCard(icon: "eye.fill",
                                 title: "采分殿堂",
                                 subtitle: "\(MainLineData.nodes.compactMap(\.bossCaseId).count) 个阅卷战例",
                                 color: .apexLava)
                }.buttonStyle(.plain)

                NavigationLink { TermLibraryView() } label: {
                    shortcutCard(icon: "text.book.closed",
                                 title: "术语模板",
                                 subtitle: "\(TermLibraryData.all.count) 套答题公式",
                                 color: .apexEmerald)
                }.buttonStyle(.plain)
            }
        }
    }

    private func shortcutCard(icon: String, title: String, subtitle: String, color: Color) -> some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(color)
            Text(title)
                .font(AppFont.cardTitle)
                .foregroundColor(.primary)
                .lineLimit(1)
                .minimumScaleFactor(0.85)
            Text(subtitle)
                .font(.caption2)
                .foregroundColor(.secondary)
                .lineLimit(2)
        }
        .frame(maxWidth: .infinity, minHeight: 96, alignment: .topLeading)
        .cardSurface(padding: Spacing.lg)
    }

    // MARK: 今日 20 分钟微任务

    private var dailyPlanCard: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            HStack {
                Label("今日 \(daily.totalMinutes) 分钟", systemImage: "checklist")
                    .font(AppFont.cardTitle).foregroundColor(.primary)
                Spacer()
                if daily.allDone {
                    Label("已完成", systemImage: "checkmark.seal.fill")
                        .font(.caption.bold()).foregroundColor(.apexEmerald)
                } else {
                    Text("\(daily.completedCount)/\(daily.tasks.count)")
                        .font(.caption.bold()).foregroundColor(.apexLava)
                }
            }
            Text("每天就练这几样，少而精，贵在坚持。")
                .font(.caption).foregroundColor(.secondary)
            ForEach(daily.tasks) { t in dailyTaskRow(t) }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
    }

    @ViewBuilder
    private func dailyTaskRow(_ t: DailyTask) -> some View {
        let done = daily.isDone(t.id)
        NavigationLink {
            ProblemSessionView(problems: t.problems, title: t.title)
                .onDisappear { daily.markDone(t.id) }
        } label: {
            HStack(spacing: Spacing.sm) {
                Image(systemName: done ? "checkmark.circle.fill" : t.icon)
                    .font(.title3).foregroundColor(done ? .apexEmerald : .apexLava)
                    .frame(width: 26)
                VStack(alignment: .leading, spacing: 1) {
                    Text(t.title).font(.subheadline.weight(.medium))
                        .foregroundColor(.primary)
                        .strikethrough(done, color: .secondary)
                    Text(t.detail).font(.caption2).foregroundColor(.secondary).lineLimit(1)
                }
                Spacer()
                Text("\(t.minutes)′").font(.caption2).foregroundColor(.secondary)
                Image(systemName: "chevron.right").font(.caption2).foregroundColor(.secondary)
            }
            .padding(.vertical, 4)
        }
        .buttonStyle(.plain)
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
                Image(systemName: "crown.fill")
                    .font(.title3)
                    .foregroundColor(.white)
                    .frame(width: 44, height: 44)
                    .background(Color.white.opacity(0.18))
                    .clipShape(RoundedRectangle(cornerRadius: Radius.inner))
                VStack(alignment: .leading, spacing: 2) {
                    Text("解锁完整版").font(AppFont.cardTitle).foregroundColor(.white)
                    Text("全 \(nodes.count) 关 · 采分殿堂 · 阅读题组 · 作文工坊 · 文言诗歌，一次买断")
                        .font(.caption2)
                        .foregroundColor(.white.opacity(0.9))
                        .lineLimit(2)
                }
                Spacer(minLength: 0)
                Text(purchase.product?.displayPrice ?? "¥22")
                    .font(AppFont.cardTitle)
                    .foregroundColor(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(Color.white.opacity(0.22))
                    .clipShape(Capsule())
            }
            .padding(Spacing.lg)
            .background(LinearGradient(colors: [.apexGold, .apexLava], startPoint: .leading, endPoint: .trailing))
            .cornerRadius(Radius.card)
            .shadow(color: Color.apexLava.opacity(0.3), radius: 8, y: 4)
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
