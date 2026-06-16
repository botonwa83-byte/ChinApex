import SwiftUI

// MARK: - 创作种子（辅助 · 文心）：仿写 / 续写 / 扩写，敢写、会写

struct CreationSeedListView: View {
    @ObservedObject private var manager = CreationSeedManager.shared
    private var seeds: [CreationSeed] { CreationSeedData.all }

    var body: some View {
        ScrollView {
            VStack(spacing: Spacing.lg) {
                Text("先动笔写写看，再看 AI 的精彩范例与点评。从读，到写，作文的源头活水。")
                    .font(.subheadline).foregroundColor(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                ForEach(seeds) { s in
                    NavigationLink { CreationSeedDetailView(seed: s) } label: { seedRow(s) }
                        .buttonStyle(.plain)
                }
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("创作种子")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func seedRow(_ s: CreationSeed) -> some View {
        HStack(spacing: Spacing.md) {
            Image(systemName: manager.isSown(s.id) ? "leaf.fill" : "leaf")
                .font(.title2).foregroundColor(manager.isSown(s.id) ? .apexEmerald : .secondary)
            VStack(alignment: .leading, spacing: 4) {
                TagChip(text: s.kind, color: .apexEmerald)
                Text(s.material).font(.subheadline).foregroundColor(.primary)
                    .lineLimit(2).fixedSize(horizontal: false, vertical: true)
            }
            Spacer()
            Image(systemName: "chevron.right").font(.caption).foregroundColor(.secondary)
        }
        .cardSurface(padding: Spacing.lg)
    }
}

// MARK: - 写作台

struct CreationSeedDetailView: View {
    let seed: CreationSeed
    @ObservedObject private var manager = CreationSeedManager.shared
    @State private var draft = ""
    @State private var showExample = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                // 任务
                VStack(alignment: .leading, spacing: Spacing.sm) {
                    TagChip(text: seed.kind, color: .apexEmerald)
                    Text(seed.prompt).font(AppFont.cardTitle)
                }

                // 材料
                VStack(alignment: .leading, spacing: 4) {
                    Text("材料").font(.caption.bold()).foregroundColor(.secondary)
                    Text(seed.material)
                        .font(.system(size: 17, design: .serif)).foregroundColor(.primary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(Spacing.lg)
                .background(Color.secondary.opacity(0.08)).cornerRadius(Radius.inner)

                // 写前提示
                VStack(alignment: .leading, spacing: 6) {
                    Text("写前提示").font(.caption.bold()).foregroundColor(.apexStarBlue)
                    ForEach(Array(seed.tips.enumerated()), id: \.offset) { _, t in
                        Label(t, systemImage: "lightbulb")
                            .font(.caption).foregroundColor(.secondary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }

                // 试写草稿（不保存，重在敢写）
                VStack(alignment: .leading, spacing: 6) {
                    Text("我来试写").font(.caption.bold()).foregroundColor(.apexLava)
                    ZStack(alignment: .topLeading) {
                        if draft.isEmpty {
                            Text("在这里写下你的句子或段落……")
                                .font(.subheadline).foregroundColor(.secondary.opacity(0.6))
                                .padding(.top, 8).padding(.leading, 5)
                        }
                        TextEditor(text: $draft)
                            .font(.system(size: 16, design: .serif))
                            .frame(minHeight: 110)
                            .scrollContentBackgroundCompat()
                    }
                    .padding(Spacing.sm)
                    .background(Color.apexCardSurface)
                    .overlay(RoundedRectangle(cornerRadius: Radius.inner).stroke(Color.secondary.opacity(0.25), lineWidth: 1))
                    .cornerRadius(Radius.inner)
                }

                // 范例
                if showExample {
                    exampleBlock
                } else {
                    Button { reveal() } label: {
                        Label("看精彩范例", systemImage: "sparkles")
                            .font(.subheadline.weight(.semibold)).foregroundColor(.white)
                            .frame(maxWidth: .infinity).padding(.vertical, 12)
                            .background(Color.apexEmerald).cornerRadius(Radius.inner)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("写作台")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var exampleBlock: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            Label("精彩范例", systemImage: "sparkles").font(.subheadline.bold()).foregroundColor(.apexEmerald)
            Text(seed.example)
                .font(.system(size: 16, design: .serif)).foregroundColor(.primary)
                .lineSpacing(5).fixedSize(horizontal: false, vertical: true)
                .padding(Spacing.md)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.apexEmerald.opacity(0.08)).cornerRadius(Radius.inner)

            Text("点评").font(.caption.bold()).foregroundColor(.apexGold)
            Text(seed.commentary)
                .font(.subheadline).foregroundColor(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func reveal() {
        withAnimation { showExample = true }
        manager.markSown(seed.id)
    }
}

// MARK: - iOS16 兼容：隐藏 TextEditor 默认背景

private extension View {
    @ViewBuilder func scrollContentBackgroundCompat() -> some View {
        if #available(iOS 16.0, *) { self.scrollContentBackground(.hidden) } else { self }
    }
}
