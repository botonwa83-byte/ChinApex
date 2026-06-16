import SwiftUI

// MARK: - 默写星图（情境默写，背熟点亮）

struct DictationStarView: View {
    @ObservedObject private var progress = ProgressManager.shared

    private let columns = [GridItem(.flexible(), spacing: Spacing.md),
                           GridItem(.flexible(), spacing: Spacing.md)]

    private var litCount: Int {
        DictationData.all.filter { progress.stats(for: $0.id).everCorrect }.count
    }

    var body: some View {
        ScrollView {
            VStack(spacing: Spacing.md) {
                HStack {
                    Text("已点亮 \(litCount) / \(DictationData.all.count)")
                        .font(.subheadline.bold()).foregroundColor(.apexGold)
                    Spacer()
                }
                LazyVGrid(columns: columns, spacing: Spacing.md) {
                    ForEach(DictationData.all) { entry in
                        NavigationLink { DictationSessionView(entry: entry) } label: {
                            starCard(entry)
                        }.buttonStyle(.plain)
                    }
                }
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("默写星图")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func starCard(_ entry: DictationEntry) -> some View {
        let lit = progress.stats(for: entry.id).everCorrect
        return VStack(alignment: .leading, spacing: Spacing.sm) {
            Image(systemName: lit ? "star.fill" : "star")
                .font(.title2).foregroundColor(lit ? .apexGold : .secondary)
            Text(entry.source).font(AppFont.cardTitle).foregroundColor(.primary)
            Text(entry.situation).font(.caption2).foregroundColor(.secondary).lineLimit(2)
        }
        .frame(maxWidth: .infinity, minHeight: 96, alignment: .topLeading)
        .cardSurface(padding: Spacing.lg)
    }
}

// MARK: - 情境默写自评

struct DictationSessionView: View {
    let entry: DictationEntry
    @ObservedObject private var progress = ProgressManager.shared
    @State private var revealed = false
    @State private var graded = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                VStack(alignment: .leading, spacing: Spacing.sm) {
                    TagChip(text: entry.source, color: .apexGold)
                    Text(entry.situation).font(.body).fixedSize(horizontal: false, vertical: true)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .cardSurface()

                if !revealed {
                    Button { withAnimation { revealed = true } } label: {
                        Label("显示答案并自评", systemImage: "eye")
                            .font(.subheadline.bold()).foregroundColor(.white)
                            .frame(maxWidth: .infinity).padding(Spacing.md)
                            .background(Color.apexLava).cornerRadius(Radius.inner)
                    }.buttonStyle(.plain)
                } else {
                    answerCard
                    if !graded { gradeButtons } else { gradedBanner }
                }
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("情境默写")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var answerCard: some View {
        VStack(alignment: .leading, spacing: Spacing.sm) {
            Text("参考名句").font(.caption.bold()).foregroundColor(.secondary)
            Text(entry.lines.joined(separator: "，"))
                .font(.system(size: 18, weight: .medium, design: .serif))
                .fixedSize(horizontal: false, vertical: true)
            if !entry.tricky.isEmpty {
                HStack(spacing: 6) {
                    Text("易错字").font(.caption.bold()).foregroundColor(.apexDanger)
                    ForEach(entry.tricky, id: \.self) { c in
                        Text(c).font(.subheadline.bold()).foregroundColor(.apexDanger)
                            .padding(.horizontal, 8).padding(.vertical, 2)
                            .background(Color.apexDanger.opacity(0.12)).cornerRadius(6)
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .cardSurface()
    }

    private var gradeButtons: some View {
        HStack(spacing: Spacing.md) {
            Button { grade(true) } label: {
                Label("写对了", systemImage: "checkmark")
                    .frame(maxWidth: .infinity).padding(Spacing.md)
                    .background(Color.apexEmerald.opacity(0.15)).foregroundColor(.apexEmerald)
                    .cornerRadius(Radius.inner)
            }.buttonStyle(.plain)
            Button { grade(false) } label: {
                Label("写错了", systemImage: "xmark")
                    .frame(maxWidth: .infinity).padding(Spacing.md)
                    .background(Color.apexDanger.opacity(0.15)).foregroundColor(.apexDanger)
                    .cornerRadius(Radius.inner)
            }.buttonStyle(.plain)
        }
    }

    private var gradedBanner: some View {
        Label("已记入复习排期", systemImage: "checkmark.seal.fill")
            .font(.subheadline).foregroundColor(.apexEmerald)
    }

    private func grade(_ correct: Bool) {
        graded = true
        progress.recordSelfGrade(problemId: entry.id, scoreRate: correct ? 1.0 : 0.0)
    }
}
