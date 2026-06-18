import SwiftUI

// MARK: - 作文工坊（审题 → 立意 → 范文 → 升格量表，全离线）

struct CompositionWorkshopView: View {
    @ObservedObject private var purchase = PurchaseManager.shared
    @State private var showPaywall = false

    var body: some View {
        ScrollView {
            VStack(spacing: Spacing.lg) {
                Text("先自己审题立意，再对照参考角度与升格量表找差距。")
                    .font(.subheadline).foregroundColor(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)

                NavigationLink { CompositionAssemblyView() } label: {
                    workshopEntryCard(
                        icon: "rectangle.3.group.bubble.left.fill",
                        color: .apexStarBlue,
                        title: "考场组装法 · 从零件到成文",
                        desc: "\(CompositionAssemblyData.all.count) 套作文实战模板，把审题、素材、骨架、语言串成完整文章",
                        locked: false
                    )
                }
                .buttonStyle(.plain)

                // 升格训练入口（拆零件练：别练整篇，练可练的点）
                if purchase.isCompositionWorkshopPremiumLocked() {
                    Button { showPaywall = true } label: {
                        workshopEntryCard(
                            icon: "arrow.up.forward.square.fill",
                            color: .apexLava,
                            title: "升格训练 · 拆零件练",
                            desc: "审题/开头/分论点/论据/结尾/语言，共 \(CompositionUpgradeData.all.count) 张前后对照卡",
                            locked: true
                        )
                    }
                    .buttonStyle(.plain)
                } else {
                    NavigationLink { UpgradeTrainingView() } label: {
                        workshopEntryCard(
                            icon: "arrow.up.forward.square.fill",
                            color: .apexLava,
                            title: "升格训练 · 拆零件练",
                            desc: "审题/开头/分论点/论据/结尾/语言，共 \(CompositionUpgradeData.all.count) 张前后对照卡",
                            locked: false
                        )
                    }
                    .buttonStyle(.plain)
                }

                // 精选素材 + 范文骨架入口
                if purchase.isCompositionWorkshopPremiumLocked() {
                    Button { showPaywall = true } label: {
                        workshopEntryCard(
                            icon: "tray.full.fill",
                            color: .apexEmerald,
                            title: "精选素材 · 范文骨架",
                            desc: "\(EssayMaterialData.figures.count) 个人物×多侧面贴标签用 + 判断句骨架",
                            locked: true
                        )
                    }
                    .buttonStyle(.plain)
                } else {
                    NavigationLink { EssayMaterialView() } label: {
                        workshopEntryCard(
                            icon: "tray.full.fill",
                            color: .apexEmerald,
                            title: "精选素材 · 范文骨架",
                            desc: "\(EssayMaterialData.figures.count) 个人物×多侧面贴标签用 + 判断句骨架",
                            locked: false
                        )
                    }
                    .buttonStyle(.plain)
                }

                SectionHeader(title: "审题立意 · 范文 · 量表", systemImage: "doc.text", accent: .stageSenior)
                ForEach(Array(CompositionData.all.enumerated()), id: \.element.id) { index, p in
                    let locked = purchase.isCompositionPromptPremiumLocked(index: index)
                    if locked {
                        Button { showPaywall = true } label: { promptCard(p, locked: true) }
                            .buttonStyle(.plain)
                    } else {
                        NavigationLink { CompositionDetailView(prompt: p) } label: { promptCard(p, locked: false) }
                            .buttonStyle(.plain)
                    }
                }
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("作文工坊")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showPaywall) { PaywallView() }
    }

    private func workshopEntryCard(icon: String, color: Color, title: String, desc: String, locked: Bool) -> some View {
        HStack(spacing: Spacing.md) {
            Image(systemName: locked ? "lock.fill" : icon)
                .font(.title2).foregroundColor(locked ? .apexGold : color)
            VStack(alignment: .leading, spacing: 2) {
                HStack(spacing: Spacing.xs) {
                    Text(title).font(AppFont.cardTitle)
                    if locked { TagChip(text: "完整版", color: .apexGold) }
                }
                Text(desc)
                    .font(.caption).foregroundColor(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Spacer()
            Image(systemName: locked ? "crown.fill" : "chevron.right")
                .font(.caption).foregroundColor(locked ? .apexGold : .secondary)
        }
        .cardSurface(padding: Spacing.lg)
        .overlay(RoundedRectangle(cornerRadius: Radius.card).stroke(color.opacity(0.4), lineWidth: 1))
        .opacity(locked ? 0.92 : 1)
    }

    private func promptCard(_ p: CompositionPrompt, locked: Bool) -> some View {
        VStack(alignment: .leading, spacing: Spacing.xs) {
            HStack(spacing: Spacing.xs) {
                TagChip(text: p.type, color: .stageSenior)
                if locked { TagChip(text: "完整版", color: .apexGold) }
            }
            Text(p.material).font(.subheadline).foregroundColor(.primary).lineLimit(3)
                .fixedSize(horizontal: false, vertical: true)
            HStack {
                Spacer()
                Text("审题立意 · 范文 · 升格量表").font(.caption).foregroundColor(.secondary)
                Image(systemName: locked ? "crown.fill" : "chevron.right")
                    .font(.caption).foregroundColor(locked ? .apexGold : .secondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
        .opacity(locked ? 0.92 : 1)
    }
}

// MARK: - 作文考场组装法

struct CompositionAssemblyView: View {
    @State private var selectedID = CompositionAssemblyData.all.first?.id ?? ""

    private var selectedCard: CompositionAssemblyCard {
        CompositionAssemblyData.all.first { $0.id == selectedID } ?? CompositionAssemblyData.all[0]
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                Text("作文不是只背素材，而是把审题、分论点、素材、分析和升格句组装成一篇能踩分的文章。")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .fixedSize(horizontal: false, vertical: true)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: Spacing.sm) {
                        ForEach(CompositionAssemblyData.all) { card in
                            let on = card.id == selectedID
                            Button { selectedID = card.id } label: {
                                Text(card.title)
                                    .font(.subheadline.weight(on ? .bold : .regular))
                                    .foregroundColor(on ? .white : .primary)
                                    .lineLimit(1)
                                    .padding(.horizontal, 14)
                                    .padding(.vertical, 9)
                                    .background(on ? Color.apexLava : Color.apexCardSurface)
                                    .clipShape(RoundedRectangle(cornerRadius: Radius.chip))
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }

                assemblyCard(selectedCard)
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("考场组装法")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func assemblyCard(_ card: CompositionAssemblyCard) -> some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            SectionHeader(title: card.title, systemImage: "rectangle.3.group.bubble.left.fill", accent: .apexStarBlue)

            VStack(alignment: .leading, spacing: 6) {
                Label("何时用", systemImage: "scope")
                    .font(.caption.bold())
                    .foregroundColor(.apexStarBlue)
                Text(card.examSignal)
                    .font(.subheadline)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Divider()

            VStack(alignment: .leading, spacing: Spacing.sm) {
                Label("考场步骤", systemImage: "list.number")
                    .font(.caption.bold())
                    .foregroundColor(.apexLava)
                ForEach(Array(card.steps.enumerated()), id: \.offset) { idx, step in
                    HStack(alignment: .top, spacing: Spacing.sm) {
                        Text("\(idx + 1)")
                            .font(AppFont.chip)
                            .foregroundColor(.white)
                            .frame(width: 22, height: 22)
                            .background(Color.apexLava)
                            .clipShape(Circle())
                        Text(step)
                            .font(.subheadline)
                            .foregroundColor(.primary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
            }

            block("可套句式", icon: "quote.opening", color: .apexEmerald) {
                ForEach(Array(card.sentenceFrames.enumerated()), id: \.offset) { _, frame in
                    Text("“\(frame)”")
                        .font(.subheadline)
                        .foregroundColor(.primary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }

            block("扣分坑", icon: "exclamationmark.triangle", color: .apexDanger) {
                ForEach(Array(card.commonPitfalls.enumerated()), id: \.offset) { _, pitfall in
                    Label(pitfall, systemImage: "xmark.octagon")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }

            block("快速示范", icon: "wand.and.stars", color: .apexGold) {
                Text(card.quickExample)
                    .font(.subheadline)
                    .foregroundColor(.primary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
    }

    private func block<Content: View>(_ title: String, icon: String, color: Color, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Label(title, systemImage: icon)
                .font(.caption.bold())
                .foregroundColor(color)
            content()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(Spacing.md)
        .background(color.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: Radius.inner))
    }
}

// MARK: - 升格训练（拆零件：before → after 前后对照卡）

struct UpgradeTrainingView: View {
    @State private var selectedPart = CompositionUpgradeData.parts.first ?? "审题立意"
    @State private var query = ""

    private var cards: [UpgradeCard] { CompositionUpgradeData.cards(in: selectedPart) }
    private var filteredCards: [UpgradeCard] {
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return cards }
        return cards.filter { card in
            card.scenario.localizedCaseInsensitiveContains(trimmed)
            || card.before.localizedCaseInsensitiveContains(trimmed)
            || card.after.localizedCaseInsensitiveContains(trimmed)
            || card.why.localizedCaseInsensitiveContains(trimmed)
            || card.pattern.localizedCaseInsensitiveContains(trimmed)
        }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                upgradeSummary

                // 零件选择
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: Spacing.sm) {
                        ForEach(CompositionUpgradeData.parts, id: \.self) { part in
                            let on = part == selectedPart
                            Button { selectedPart = part } label: {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(part)
                                        .font(.subheadline.weight(on ? .bold : .regular))
                                    Text("\(CompositionUpgradeData.cards(in: part).count) 张")
                                        .font(AppFont.chip)
                                }
                                .foregroundColor(on ? .white : .primary)
                                .padding(.horizontal, 14).padding(.vertical, 8)
                                .background(on ? Color.apexLava : Color.apexCardSurface)
                                .clipShape(RoundedRectangle(cornerRadius: Radius.chip))
                            }.buttonStyle(.plain)
                        }
                    }
                }

                TextField("搜主题、病文、升格句、可套句式", text: $query)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .padding(Spacing.md)
                    .background(Color.apexCardSurface)
                    .clipShape(RoundedRectangle(cornerRadius: Radius.inner))

                SectionHeader(title: "\(selectedPart) · \(filteredCards.count) / \(cards.count) 张",
                              systemImage: "arrow.up.forward.square.fill",
                              accent: .apexLava)

                if filteredCards.isEmpty {
                    emptyUpgradeSearchCard
                } else {
                    ForEach(filteredCards) { card in upgradeCard(card) }
                }
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("升格训练")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var upgradeSummary: some View {
        HStack(spacing: Spacing.md) {
            summaryStat("\(CompositionUpgradeData.all.count)", "升格卡", .apexLava)
            summaryStat("\(CompositionUpgradeData.parts.count)", "零件", .apexEmerald)
            summaryStat("\(cards.count)", selectedPart, .apexGold)
        }
        .cardSurface()
    }

    private func summaryStat(_ value: String, _ label: String, _ color: Color) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(value)
                .font(AppFont.bigStat(22))
                .foregroundColor(color)
            Text(label)
                .font(AppFont.chip)
                .foregroundColor(.secondary)
                .lineLimit(1)
                .minimumScaleFactor(0.75)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var emptyUpgradeSearchCard: some View {
        VStack(spacing: Spacing.sm) {
            Image(systemName: "magnifyingglass")
                .font(.title2)
                .foregroundColor(.secondary)
            Text("没有匹配的升格卡")
                .font(.headline)
            Text("换一个主题词、句式或零件再搜。")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .cardSurface()
    }

    private func upgradeCard(_ c: UpgradeCard) -> some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            if !c.scenario.isEmpty {
                Text(c.scenario).font(.caption).foregroundColor(.secondary)
            }
            // before
            VStack(alignment: .leading, spacing: 4) {
                Label("平庸版", systemImage: "xmark.circle.fill")
                    .font(.caption.bold()).foregroundColor(.apexDanger)
                Text(c.before).font(.subheadline).foregroundColor(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            // after
            VStack(alignment: .leading, spacing: 4) {
                Label("升格版", systemImage: "checkmark.seal.fill")
                    .font(.caption.bold()).foregroundColor(.apexEmerald)
                Text(c.after).font(.body).foregroundColor(.primary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Divider()
            Text(c.why).font(.caption).foregroundColor(.secondary)
                .fixedSize(horizontal: false, vertical: true)
            Label(c.pattern, systemImage: "wand.and.stars")
                .font(.caption).foregroundColor(.apexLava)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
    }
}

struct CompositionDetailView: View {
    let prompt: CompositionPrompt
    @State private var myAngle = ""
    @State private var checked: Set<String> = []

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                block("作文材料", icon: "doc.plaintext") {
                    Text(prompt.material).font(.body).fixedSize(horizontal: false, vertical: true)
                }

                block("第一步 · 我的立意", icon: "pencil") {
                    TextField("写下你审题后的立意…", text: $myAngle, axis: .vertical)
                        .lineLimit(2...4).textFieldStyle(.roundedBorder)
                }

                block("审题要点（抓关键词）", icon: "key") {
                    ForEach(Array(prompt.interpretKeys.enumerated()), id: \.offset) { _, k in
                        Label(k, systemImage: "checkmark.circle").font(.subheadline).foregroundColor(.secondary)
                    }
                }

                block("参考立意角度", icon: "lightbulb") {
                    ForEach(Array(prompt.validAngles.enumerated()), id: \.offset) { i, a in
                        Text("\(i+1). \(a)").font(.subheadline).foregroundColor(.primary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }

                block("跑题红线", icon: "exclamationmark.triangle") {
                    ForEach(Array(prompt.offTopicRedlines.enumerated()), id: \.offset) { _, r in
                        Label(r, systemImage: "xmark.octagon").font(.caption).foregroundColor(.apexDanger)
                    }
                }

                ForEach(prompt.models) { m in modelCard(m) }

                block("升格自评量表", icon: "checklist") {
                    ForEach(prompt.rubric) { item in rubricRow(item) }
                    let total = prompt.rubric.filter { checked.contains($0.id) }.reduce(0) { $0 + $1.maxScore }
                    Text("勾选达标维度，预估上限：\(total) / 60 分")
                        .font(.caption.bold()).foregroundColor(.apexLava).padding(.top, 4)
                }
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("作文精讲")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func block<Content: View>(_ title: String, icon: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            SectionHeader(title: title, systemImage: icon, accent: .apexLava)
            content()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
    }

    private func modelCard(_ m: ModelEssay) -> some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            HStack {
                Text(m.title).font(AppFont.cardTitle)
                TagChip(text: m.level, color: .apexGold)
            }
            Text(m.excerpt).font(.subheadline).foregroundColor(.secondary)
                .fixedSize(horizontal: false, vertical: true)
            Text("亮点").font(.caption.bold()).foregroundColor(.secondary)
            ForEach(Array(m.highlights.enumerated()), id: \.offset) { _, h in
                Label(h, systemImage: "sparkle").font(.caption).foregroundColor(.apexEmerald)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
    }

    private func rubricRow(_ item: RubricItem) -> some View {
        let on = checked.contains(item.id)
        return Button {
            if on { checked.remove(item.id) } else { checked.insert(item.id) }
        } label: {
            HStack(alignment: .top, spacing: Spacing.sm) {
                Image(systemName: on ? "checkmark.square.fill" : "square").foregroundColor(on ? .apexEmerald : .secondary)
                VStack(alignment: .leading, spacing: 1) {
                    Text("\(item.dimension)（\(item.maxScore)分）").font(.subheadline)
                    Text(item.descriptor).font(.caption).foregroundColor(.secondary)
                }
                Spacer()
            }
        }
        .buttonStyle(.plain)
    }
}
