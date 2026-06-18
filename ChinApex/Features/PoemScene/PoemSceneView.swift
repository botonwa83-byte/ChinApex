import SwiftUI

// MARK: - 诗境·穿越（旗舰 · 文心）：名篇列表 + 沉浸式阅读

struct PoemSceneListView: View {
    @ObservedObject private var manager = SceneStoryManager.shared
    @ObservedObject private var purchase = PurchaseManager.shared
    @State private var showPaywall = false
    private var scenes: [SceneStory] { SceneStoryData.all }

    var body: some View {
        ScrollView {
            VStack(spacing: Spacing.lg) {
                Text("走进诗里。轻点，一句一句把名篇读成一段经历。")
                    .font(.subheadline).foregroundColor(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                ForEach(Array(scenes.enumerated()), id: \.element.id) { index, s in
                    let locked = purchase.isScenePremiumLocked(index: index)
                    if locked {
                        Button { showPaywall = true } label: { sceneCard(s, locked: true) }
                            .buttonStyle(.plain)
                    } else {
                        NavigationLink { PoemSceneReaderView(scene: s) } label: { sceneCard(s, locked: false) }
                            .buttonStyle(.plain)
                    }
                }
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("诗境·穿越")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showPaywall) { PaywallView() }
    }

    private func sceneCard(_ s: SceneStory, locked: Bool) -> some View {
        HStack(spacing: Spacing.md) {
            Image(systemName: locked ? "lock.fill" : (manager.isVisited(s.id) ? "checkmark.seal.fill" : "scroll"))
                .font(.title2).foregroundColor(locked ? .apexGold : (manager.isVisited(s.id) ? .apexEmerald : .apexMystery))
            VStack(alignment: .leading, spacing: 3) {
                HStack(spacing: Spacing.xs) {
                    Text("\(s.title) · \(s.author)").font(AppFont.cardTitle)
                    if locked { TagChip(text: "完整版", color: .apexGold) }
                }
                Text(s.mood).font(.caption).foregroundColor(.secondary).lineLimit(2)
            }
            Spacer()
            Image(systemName: locked ? "crown.fill" : "chevron.right")
                .font(.caption).foregroundColor(locked ? .apexGold : .secondary)
        }
        .cardSurface(padding: Spacing.lg)
        .opacity(locked ? 0.92 : 1)
    }
}

// MARK: - 沉浸式阅读

struct PoemSceneReaderView: View {
    let scene: SceneStory
    @ObservedObject private var manager = SceneStoryManager.shared
    @State private var revealed = 1

    private var finished: Bool { revealed >= scene.beats.count }

    var body: some View {
        ZStack {
            // 沉浸夜色底
            LinearGradient(colors: [Color(red: 0.06, green: 0.08, blue: 0.14),
                                    Color(red: 0.10, green: 0.10, blue: 0.16),
                                    Color(red: 0.04, green: 0.05, blue: 0.09)],
                           startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()

            ScrollViewReader { proxy in
                ScrollView {
                    VStack(alignment: .leading, spacing: 30) {
                        Text(scene.mood)
                            .font(.caption).foregroundColor(.white.opacity(0.5))
                            .padding(.top, Spacing.sm)

                        ForEach(Array(scene.beats.prefix(revealed).enumerated()), id: \.offset) { _, beat in
                            beatView(beat)
                        }

                        if finished { endingCard.id("end") }

                        Color.clear.frame(height: 1).id("bottom")
                    }
                    .padding(.horizontal, Spacing.xl)
                    .padding(.bottom, 120)
                    .readableWidth(560)
                }
                .onChange(of: revealed) { _ in
                    withAnimation(.easeOut(duration: 0.5)) { proxy.scrollTo("bottom", anchor: .bottom) }
                }
            }

            // 继续按钮
            if !finished {
                VStack {
                    Spacer()
                    Button {
                        withAnimation(.easeIn(duration: 0.5)) { revealed += 1 }
                    } label: {
                        Text("轻点，继续")
                            .font(.subheadline.weight(.medium))
                            .foregroundColor(.white)
                            .padding(.horizontal, 28).padding(.vertical, 12)
                            .background(Color.white.opacity(0.14))
                            .clipShape(Capsule())
                    }
                    .padding(.bottom, 36)
                }
            }
        }
        .navigationTitle("\(scene.title)")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarColorScheme(.dark, for: .navigationBar)
        .onAppear { if finished { manager.markVisited(scene.id) } }
        .onChange(of: finished) { if $0 { manager.markVisited(scene.id) } }
    }

    private func beatView(_ beat: SceneBeat) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(beat.narration)
                .font(.system(size: 17, design: .serif))
                .foregroundColor(.white.opacity(0.88))
                .lineSpacing(7)
                .fixedSize(horizontal: false, vertical: true)
            if let line = beat.poemLine {
                Text(line)
                    .font(.system(size: 22, weight: .semibold, design: .serif))
                    .foregroundColor(.apexGold)
                    .lineSpacing(8)
                    .fixedSize(horizontal: false, vertical: true)
            }
            if let note = beat.note {
                HStack(alignment: .top, spacing: 6) {
                    Image(systemName: "sparkle").font(.caption2).foregroundColor(.white.opacity(0.4))
                    Text(note).font(.caption).foregroundColor(.white.opacity(0.55))
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .transition(.opacity)
    }

    private var endingCard: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            Divider().background(Color.white.opacity(0.2))
            Text("诗心").font(.caption.bold()).foregroundColor(.apexGold)
            Text(scene.theme)
                .font(.system(size: 16, design: .serif)).foregroundColor(.white.opacity(0.9))
                .fixedSize(horizontal: false, vertical: true)
            Text("钩回考点").font(.caption.bold()).foregroundColor(.apexStarBlue).padding(.top, 4)
            ForEach(Array(scene.examHooks.enumerated()), id: \.offset) { _, h in
                Label(h, systemImage: "scope")
                    .font(.caption).foregroundColor(.white.opacity(0.75))
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(Spacing.lg)
        .background(Color.white.opacity(0.06))
        .cornerRadius(Radius.card)
        .padding(.top, 10)
    }
}
