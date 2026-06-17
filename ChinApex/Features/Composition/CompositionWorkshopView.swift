import SwiftUI

// MARK: - 作文工坊（审题 → 立意 → 范文 → 升格量表，全离线）

struct CompositionWorkshopView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: Spacing.lg) {
                Text("先自己审题立意，再对照参考角度与升格量表找差距。")
                    .font(.subheadline).foregroundColor(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)

                // 升格训练入口（拆零件练：别练整篇，练可练的点）
                NavigationLink { UpgradeTrainingView() } label: {
                    HStack(spacing: Spacing.md) {
                        Image(systemName: "arrow.up.forward.square.fill")
                            .font(.title2).foregroundColor(.apexLava)
                        VStack(alignment: .leading, spacing: 2) {
                            Text("升格训练 · 拆零件练").font(AppFont.cardTitle)
                            Text("审题/开头/分论点/论据/结尾/语言，共 \(CompositionUpgradeData.all.count) 张前后对照卡")
                                .font(.caption).foregroundColor(.secondary)
                        }
                        Spacer()
                        Image(systemName: "chevron.right").font(.caption).foregroundColor(.secondary)
                    }
                    .cardSurface(padding: Spacing.lg)
                    .overlay(RoundedRectangle(cornerRadius: Radius.card).stroke(Color.apexLava.opacity(0.4), lineWidth: 1))
                }.buttonStyle(.plain)

                // 精选素材 + 范文骨架入口
                NavigationLink { EssayMaterialView() } label: {
                    HStack(spacing: Spacing.md) {
                        Image(systemName: "tray.full.fill")
                            .font(.title2).foregroundColor(.apexEmerald)
                        VStack(alignment: .leading, spacing: 2) {
                            Text("精选素材 · 范文骨架").font(AppFont.cardTitle)
                            Text("\(EssayMaterialData.figures.count) 个人物×多侧面贴标签用 + 判断句骨架")
                                .font(.caption).foregroundColor(.secondary)
                        }
                        Spacer()
                        Image(systemName: "chevron.right").font(.caption).foregroundColor(.secondary)
                    }
                    .cardSurface(padding: Spacing.lg)
                    .overlay(RoundedRectangle(cornerRadius: Radius.card).stroke(Color.apexEmerald.opacity(0.4), lineWidth: 1))
                }.buttonStyle(.plain)

                SectionHeader(title: "审题立意 · 范文 · 量表", systemImage: "doc.text", accent: .stageSenior)
                ForEach(CompositionData.all) { p in
                    NavigationLink { CompositionDetailView(prompt: p) } label: { promptCard(p) }
                        .buttonStyle(.plain)
                }
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("作文工坊")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func promptCard(_ p: CompositionPrompt) -> some View {
        VStack(alignment: .leading, spacing: Spacing.xs) {
            TagChip(text: p.type, color: .stageSenior)
            Text(p.material).font(.subheadline).foregroundColor(.primary).lineLimit(3)
                .fixedSize(horizontal: false, vertical: true)
            HStack {
                Spacer()
                Text("审题立意 · 范文 · 升格量表").font(.caption).foregroundColor(.secondary)
                Image(systemName: "chevron.right").font(.caption).foregroundColor(.secondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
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
