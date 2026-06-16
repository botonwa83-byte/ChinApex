import SwiftUI

// MARK: - 题型场（分板块自由刷题）

struct PracticeHomeView: View {
    @ObservedObject private var progress = ProgressManager.shared

    private let topics: [ChineseTopic] = [
        .infoReading, .literaryReading, .classical, .poetry, .dictation, .language, .composition
    ]

    private let columns = [GridItem(.flexible(), spacing: Spacing.md),
                           GridItem(.flexible(), spacing: Spacing.md)]

    private func problems(_ t: ChineseTopic) -> [ChineseProblem] {
        ProblemBank.all.filter { $0.topic == t }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: Spacing.md) {
                    ForEach(topics) { t in
                        topicCard(t)
                    }
                }
                .padding(Spacing.xl)
                .readableWidth()
            }
            .background(Color.apexBackground.ignoresSafeArea())
            .navigationTitle("题型场")
        }
    }

    @ViewBuilder
    private func topicCard(_ t: ChineseTopic) -> some View {
        let ps = problems(t)
        NavigationLink {
            if ps.isEmpty {
                ContentUnavailableViewCompat(title: "\(t.name) 题目即将上线",
                                             systemImage: t.icon,
                                             description: "本板块正在补充题目，敬请期待。")
            } else {
                ProblemSessionView(problems: ps, title: t.name)
            }
        } label: {
            VStack(alignment: .leading, spacing: Spacing.sm) {
                Image(systemName: t.icon).font(.title2).foregroundColor(t.color)
                Text(t.name).font(AppFont.cardTitle).foregroundColor(.primary)
                Text(ps.isEmpty ? "即将上线" : "\(ps.count) 题")
                    .font(.caption).foregroundColor(.secondary)
            }
            .frame(maxWidth: .infinity, minHeight: 92, alignment: .topLeading)
            .cardSurface(padding: Spacing.lg)
        }
        .buttonStyle(.plain)
    }
}
