import SwiftUI

// MARK: - 作文工坊（审题 → 立意 → 范文 → 升格量表，全离线）

struct CompositionWorkshopView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: Spacing.lg) {
                Text("先自己审题立意，再对照参考角度与升格量表找差距。")
                    .font(.subheadline).foregroundColor(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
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
