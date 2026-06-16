import SwiftUI

// MARK: - 飞花令（旗舰 · 文心）：选令字 → 与古人 AI 棋手轮流对句

struct FeihuaView: View {
    @ObservedObject private var manager = FeihuaManager.shared
    private var topics: [FeihuaTopic] { FeihuaData.topics }

    var body: some View {
        ScrollView {
            VStack(spacing: Spacing.lg) {
                Text("选一个令字，与「古人 AI 棋手」轮流对出含此字的名句。背得越多，撑得越久。")
                    .font(.subheadline).foregroundColor(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)

                LazyVGrid(columns: [GridItem(.adaptive(minimum: 150), spacing: Spacing.md)], spacing: Spacing.md) {
                    ForEach(topics) { t in
                        NavigationLink { FeihuaBattleView(topic: t) } label: { topicCard(t) }
                            .buttonStyle(.plain)
                    }
                }
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("飞花令")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func topicCard(_ t: FeihuaTopic) -> some View {
        VStack(spacing: Spacing.sm) {
            ZStack {
                Circle()
                    .fill(LinearGradient(colors: [.apexMystery.opacity(0.25), .apexStarBlue.opacity(0.15)],
                                         startPoint: .topLeading, endPoint: .bottomTrailing))
                    .frame(width: 64, height: 64)
                Text(t.char)
                    .font(.system(size: 34, weight: .bold, design: .serif))
                    .foregroundColor(.apexMystery)
                if manager.isCleared(t.id) {
                    Image(systemName: "checkmark.seal.fill")
                        .font(.caption).foregroundColor(.apexEmerald)
                        .background(Circle().fill(Color.apexCardSurface).frame(width: 18, height: 18))
                        .offset(x: 24, y: -24)
                }
            }
            Text("\(t.lines.count) 句名句").font(.caption).foregroundColor(.secondary)
            if manager.best(t.id) > 0 {
                Text("最佳 \(manager.best(t.id)) 连").font(AppFont.chip).foregroundColor(.apexGold)
            } else {
                Text("未挑战").font(AppFont.chip).foregroundColor(.secondary)
            }
        }
        .frame(maxWidth: .infinity)
        .cardSurface(padding: Spacing.lg)
    }
}

// MARK: - 对战

struct FeihuaBattleView: View {
    let topic: FeihuaTopic
    @ObservedObject private var manager = FeihuaManager.shared

    private enum Speaker { case you, rival }
    private struct Turn: Identifiable { let id = UUID(); let speaker: Speaker; let line: FeihuaLine }
    private enum Phase: Equatable { case playing, won, lost }

    @State private var pool: [FeihuaLine] = []
    @State private var transcript: [Turn] = []
    @State private var options: [FeihuaLine] = []
    @State private var correctId: String = ""
    @State private var streak = 0
    @State private var phase: Phase = .playing
    @State private var awaitingRival = false
    @State private var wrongPick: String? = nil
    @State private var missedLine: FeihuaLine? = nil

    var body: some View {
        ZStack {
            LinearGradient(colors: [Color(red: 0.07, green: 0.09, blue: 0.15),
                                    Color(red: 0.05, green: 0.06, blue: 0.11)],
                           startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()

            ScrollViewReader { proxy in
                ScrollView {
                    VStack(spacing: Spacing.lg) {
                        header
                        ForEach(transcript) { turnRow($0) }
                        if phase == .playing && !awaitingRival { optionsBlock }
                        if phase != .playing { resultBlock }
                        Color.clear.frame(height: 1).id("bottom")
                    }
                    .padding(Spacing.xl)
                    .readableWidth(560)
                }
                .onChange(of: transcript.count) { _ in
                    withAnimation(.easeOut(duration: 0.4)) { proxy.scrollTo("bottom", anchor: .bottom) }
                }
            }
        }
        .navigationTitle("飞花令 · \(topic.char)")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarColorScheme(.dark, for: .navigationBar)
        .onAppear { if pool.isEmpty && transcript.isEmpty { startGame() } }
    }

    // MARK: 头部

    private var header: some View {
        VStack(spacing: Spacing.xs) {
            Text("令字").font(.caption).foregroundColor(.white.opacity(0.5))
            Text(topic.char)
                .font(.system(size: 56, weight: .bold, design: .serif))
                .foregroundColor(.apexGold)
            HStack(spacing: Spacing.lg) {
                Label("连对 \(streak)", systemImage: "flame.fill").foregroundColor(.apexLava)
                Label("最佳 \(manager.best(topic.id))", systemImage: "trophy.fill").foregroundColor(.apexGold)
            }
            .font(.caption).padding(.top, 2)
        }
        .frame(maxWidth: .infinity)
        .padding(.bottom, Spacing.sm)
    }

    // MARK: 对话流

    private func turnRow(_ t: Turn) -> some View {
        let mine = t.speaker == .you
        return HStack {
            if mine { Spacer(minLength: 40) }
            VStack(alignment: mine ? .trailing : .leading, spacing: 4) {
                Text(mine ? "你" : "古人 · AI")
                    .font(.system(size: 10, weight: .semibold))
                    .foregroundColor(.white.opacity(0.4))
                Text(t.line.line)
                    .font(.system(size: 16, weight: .medium, design: .serif))
                    .foregroundColor(.white.opacity(0.92))
                    .multilineTextAlignment(mine ? .trailing : .leading)
                    .fixedSize(horizontal: false, vertical: true)
                Text(t.line.source).font(.system(size: 11)).foregroundColor(.white.opacity(0.45))
            }
            .padding(Spacing.md)
            .background((mine ? Color.apexLava : Color.apexStarBlue).opacity(0.18))
            .cornerRadius(Radius.inner)
            if !mine { Spacer(minLength: 40) }
        }
    }

    // MARK: 选项

    private var optionsBlock: some View {
        VStack(spacing: Spacing.sm) {
            Text("轮到你 · 选出含「\(topic.char)」的名句")
                .font(.caption.bold()).foregroundColor(.white.opacity(0.7))
                .padding(.top, Spacing.sm)
            ForEach(options) { opt in
                Button { pick(opt) } label: {
                    Text(opt.line)
                        .font(.system(size: 15, design: .serif))
                        .foregroundColor(wrongPick == opt.id ? .apexDanger : .white.opacity(0.9))
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(Spacing.md)
                        .background(Color.white.opacity(0.07))
                        .overlay(RoundedRectangle(cornerRadius: Radius.inner)
                            .stroke(wrongPick == opt.id ? Color.apexDanger : Color.white.opacity(0.12), lineWidth: 1))
                        .cornerRadius(Radius.inner)
                }
                .buttonStyle(.plain)
            }
        }
    }

    // MARK: 结果

    private var resultBlock: some View {
        VStack(spacing: Spacing.md) {
            Image(systemName: phase == .won ? "crown.fill" : "xmark.seal.fill")
                .font(.system(size: 40))
                .foregroundColor(phase == .won ? .apexGold : .apexDanger)
            Text(phase == .won ? "对完了整座名句库，赢了！" : "卡壳了，这一局到此为止")
                .font(.headline).foregroundColor(.white)
            Text("本局连对 \(streak) 句")
                .font(.subheadline).foregroundColor(.white.opacity(0.7))
            if let missed = missedLine {
                VStack(spacing: 2) {
                    Text("正确答案").font(.caption).foregroundColor(.white.opacity(0.5))
                    Text(missed.line).font(.system(size: 15, design: .serif)).foregroundColor(.apexGold)
                    Text(missed.source).font(.caption2).foregroundColor(.white.opacity(0.5))
                }
                .padding(.top, 2)
            }
            Button { startGame() } label: {
                Label("再来一局", systemImage: "arrow.clockwise")
                    .font(.subheadline.weight(.semibold)).foregroundColor(.white)
                    .padding(.horizontal, 24).padding(.vertical, 10)
                    .background(Color.apexLava).clipShape(Capsule())
            }
            .padding(.top, Spacing.sm)
        }
        .frame(maxWidth: .infinity)
        .padding(Spacing.lg)
        .background(Color.white.opacity(0.06))
        .cornerRadius(Radius.card)
    }

    // MARK: 游戏逻辑

    private func startGame() {
        pool = topic.lines.shuffled()
        transcript = []
        streak = 0
        phase = .playing
        awaitingRival = false
        wrongPick = nil
        missedLine = nil
        dealOptions()
    }

    /// 准备一轮玩家选项：1 个正确（含令字、未用）+ 3 个干扰（不含令字）。
    private func dealOptions() {
        guard let correct = pool.first else { phase = .won; finish(); return }
        correctId = correct.id
        let distractors = FeihuaData.allLines
            .filter { !$0.line.contains(topic.char) && $0.id != correct.id }
            .shuffled()
            .prefix(3)
        options = ([correct] + distractors).shuffled()
    }

    private func pick(_ opt: FeihuaLine) {
        guard phase == .playing, !awaitingRival else { return }
        if opt.id == correctId {
            withAnimation { transcript.append(Turn(speaker: .you, line: opt)) }
            pool.removeAll { $0.id == opt.id }
            streak += 1
            rivalRespond()
        } else {
            wrongPick = opt.id
            missedLine = pool.first
            phase = .lost
            finish()
        }
    }

    private func rivalRespond() {
        guard !pool.isEmpty else { phase = .won; finish(); return }
        awaitingRival = true
        let rivalLine = pool.removeFirst()
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.7) {
            withAnimation { transcript.append(Turn(speaker: .rival, line: rivalLine)) }
            awaitingRival = false
            dealOptions()
        }
    }

    private func finish() {
        manager.record(topicId: topic.id, streak: streak, won: phase == .won)
    }
}
