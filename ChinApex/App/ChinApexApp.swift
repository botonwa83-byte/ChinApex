import SwiftUI

@main
struct ChinApexApp: App {
    @StateObject private var appearance = AppearanceManager.shared

    var body: some Scene {
        WindowGroup {
            RootView()
                .preferredColorScheme(appearance.colorScheme)
        }
    }
}

/// 启动先展示广告页（家族约定），点击进入主界面。
/// 启动参数 -skipPromo / -demo* 跳过广告页（截图/UI 自动化用）。
struct RootView: View {
    @State private var passedPromo: Bool = {
        let args = ProcessInfo.processInfo.arguments
        return args.contains("-skipPromo") || args.contains { $0.hasPrefix("-demo") }
    }()

    var body: some View {
        ZStack {
            if passedPromo {
                MainTabView().transition(.opacity)
            } else {
                PromoView { withAnimation(.easeInOut(duration: 0.4)) { passedPromo = true } }
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.4), value: passedPromo)
    }
}

struct MainTabView: View {
    @State private var selectedTab = 0
    // 截图/UI 自动化用：直达意象宇宙
    @State private var demoImagery = ProcessInfo.processInfo.arguments.contains("-demoImagery")
    @State private var demoImageryDetail = ProcessInfo.processInfo.arguments.contains("-demoImageryDetail")
    @State private var demoWordPolish = ProcessInfo.processInfo.arguments.contains("-demoWordPolish")
    @State private var demoScene = ProcessInfo.processInfo.arguments.contains("-demoScene")
    @State private var demoFeihua = ProcessInfo.processInfo.arguments.contains("-demoFeihua")
    @State private var demoRhetoric = ProcessInfo.processInfo.arguments.contains("-demoRhetoric")
    @State private var demoSeed = ProcessInfo.processInfo.arguments.contains("-demoSeed")
    @State private var demoClassical = ProcessInfo.processInfo.arguments.contains("-demoClassical")
    @State private var demoCouplet = ProcessInfo.processInfo.arguments.contains("-demoCouplet")
    @State private var demoIdiom = ProcessInfo.processInfo.arguments.contains("-demoIdiom")
    @State private var demoEvidence = ProcessInfo.processInfo.arguments.contains("-demoEvidence")

    var body: some View {
        TabView(selection: $selectedTab) {
            AscentPathView()
                .tabItem { Label("登科之路", systemImage: "map") }
                .tag(0)

            PracticeHomeView()
                .tabItem { Label("题型场", systemImage: "square.and.pencil") }
                .tag(1)

            AtlasView()
                .tabItem { Label("图鉴", systemImage: "books.vertical") }
                .tag(2)

            MoreView()
                .tabItem { Label("更多", systemImage: "ellipsis.circle") }
                .tag(3)
        }
        .tint(.apexLava)
        .fullScreenCover(isPresented: $demoImagery) {
            NavigationStack { ImageryUniverseView() }
        }
        .fullScreenCover(isPresented: $demoImageryDetail) {
            if let moon = ImageryData.all.first(where: { $0.id == "im_moon" }) {
                NavigationStack { ImageryDetailView(imagery: moon) }
            }
        }
        .fullScreenCover(isPresented: $demoWordPolish) {
            NavigationStack { WordPolishView() }
        }
        .fullScreenCover(isPresented: $demoScene) {
            if let s = SceneStoryData.all.first { NavigationStack { PoemSceneReaderView(scene: s) } }
        }
        .fullScreenCover(isPresented: $demoFeihua) {
            if let t = FeihuaData.topics.first { NavigationStack { FeihuaBattleView(topic: t) } }
        }
        .fullScreenCover(isPresented: $demoRhetoric) {
            if let c = RhetoricData.cards.first { NavigationStack { RhetoricCardView(card: c) } }
        }
        .fullScreenCover(isPresented: $demoSeed) {
            if let s = CreationSeedData.all.first { NavigationStack { CreationSeedDetailView(seed: s) } }
        }
        .fullScreenCover(isPresented: $demoClassical) {
            if let s = ClassicalData.sentences.first { NavigationStack { ClassicalSentenceDecodeView(sentence: s) } }
        }
        .fullScreenCover(isPresented: $demoCouplet) {
            NavigationStack { CoupletView() }
        }
        .fullScreenCover(isPresented: $demoIdiom) {
            if let c = IdiomData.chains.first { NavigationStack { IdiomChainGameView(chain: c) } }
        }
        .fullScreenCover(isPresented: $demoEvidence) {
            if let p = EvidenceData.all.first { NavigationStack { EvidenceLocateView(passage: p) } }
        }
    }
}

// MARK: - 更多

struct MoreView: View {
    @ObservedObject private var appearance = AppearanceManager.shared
    @ObservedObject private var purchase = PurchaseManager.shared
    @ObservedObject private var progress = ProgressManager.shared
    @State private var showPaywall = false

    private var errorCount: Int { progress.errorProblems(from: ProblemBank.all).count }

    var body: some View {
        NavigationStack {
            List {
                if !purchase.isUnlocked {
                    Section {
                        Button { showPaywall = true } label: {
                            HStack(spacing: 12) {
                                Image(systemName: "crown.fill")
                                    .font(.title3)
                                    .foregroundColor(.apexGold)
                                    .frame(width: 34, height: 34)
                                    .background(Color.apexGold.opacity(0.12))
                                    .clipShape(RoundedRectangle(cornerRadius: Radius.inner))
                                VStack(alignment: .leading, spacing: 2) {
                                    Text("解锁完整版").font(.headline).foregroundColor(.primary)
                                    Text("全 \(MainLineData.nodes.count) 关 · 采分 · 阅读 · 作文 · 文言诗歌，一次买断")
                                        .font(.caption).foregroundColor(.secondary)
                                        .lineLimit(2)
                                }
                                Spacer()
                                Text(purchase.product?.displayPrice ?? "¥22")
                                    .font(.subheadline.weight(.bold))
                                    .foregroundColor(.apexLava)
                                Image(systemName: "chevron.right").font(.caption).foregroundColor(.secondary)
                            }
                            .padding(.vertical, 4)
                        }
                    }
                }

                Section("灵魂") {
                    NavigationLink { PoemSceneListView() } label: {
                        Label("诗境·穿越 · 走进名篇", systemImage: "scroll")
                    }
                    NavigationLink { ScoringHallView() } label: {
                        Label("采分殿堂 · 阅卷人之眼", systemImage: "eye")
                    }
                    NavigationLink { CompositionWorkshopView() } label: {
                        Label("作文工坊 · 升格量表", systemImage: "square.and.pencil")
                    }
                    NavigationLink { CreationSeedListView() } label: {
                        Label("创作种子 · 仿写续写扩写", systemImage: "leaf")
                    }
                }

                Section("我的练习") {
                    NavigationLink { ReviewView() } label: {
                        HStack {
                            Label("智能复习", systemImage: "brain.head.profile")
                            Spacer()
                            if ReviewScheduler.shared.dueCount > 0 {
                                Text("\(ReviewScheduler.shared.dueCount)").font(AppFont.chip).foregroundColor(.white)
                                    .padding(.horizontal, 7).padding(.vertical, 2)
                                    .background(Color.apexLava).clipShape(Capsule())
                            }
                        }
                    }
                    NavigationLink { DiagnosisView() } label: {
                        Label("学情诊断 · 找薄弱", systemImage: "chart.bar.xaxis")
                    }
                    NavigationLink { EvidenceTrainingView() } label: {
                        Label("原文定位 · 答案就在原文", systemImage: "doc.text.magnifyingglass")
                    }
                    NavigationLink { ExamTipsView() } label: {
                        Label("考场锦囊 · 临场铁律", systemImage: "checkmark.shield")
                    }
                    NavigationLink { ErrorBookView() } label: {
                        HStack {
                            Label("错题本 · 采分点错因", systemImage: "exclamationmark.triangle")
                            Spacer()
                            if errorCount > 0 {
                                Text("\(errorCount)").font(AppFont.chip).foregroundColor(.white)
                                    .padding(.horizontal, 7).padding(.vertical, 2)
                                    .background(Color.apexLava).clipShape(Capsule())
                            }
                        }
                    }
                }

                Section("语文发现") {
                    NavigationLink { ClassicalDecodeView() } label: {
                        Label("文言解码 · 实词虚词闯关", systemImage: "character.book.closed")
                    }
                    NavigationLink { GiantsView() } label: {
                        Label("语文巨人", systemImage: "person.3.fill")
                    }
                    NavigationLink { StoryVaultView() } label: {
                        Label("诗心文胆档案馆", systemImage: "books.vertical")
                    }
                }

                Section("外观") {
                    Picker(selection: $appearance.preference) {
                        ForEach(AppearancePreference.allCases) { pref in
                            Label(pref.label, systemImage: pref.icon).tag(pref)
                        }
                    } label: {
                        Label("显示模式", systemImage: "paintbrush")
                    }
                }

            }
            .navigationTitle("更多")
            .sheet(isPresented: $showPaywall) { PaywallView() }
        }
    }
}

// MARK: - 采分殿堂（灵魂入口：汇集全部采分点透视战例）

struct ScoringHallView: View {
    @ObservedObject private var purchase = PurchaseManager.shared
    @State private var showPaywall = false

    private var cases: [ChineseProblem] {
        MainLineData.nodes.compactMap { $0.bossCaseId }
            .compactMap { id in ProblemBank.all.first { $0.id == id } }
    }

    var body: some View {
        ScrollView {
            VStack(spacing: Spacing.md) {
                Text("用阅卷人的眼睛看穿每一道主观题的采分点")
                    .font(.subheadline).foregroundColor(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                ForEach(Array(cases.enumerated()), id: \.offset) { idx, c in
                    caseLink(idx, c)
                }
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("采分殿堂")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showPaywall) { PaywallView() }
    }

    @ViewBuilder
    private func caseLink(_ idx: Int, _ c: ChineseProblem) -> some View {
        let locked = purchase.isCasePremiumLocked(index: idx)
        Group {
            if locked {
                Button { showPaywall = true } label: { caseRow(c, locked: true) }.buttonStyle(.plain)
            } else {
                NavigationLink { ScoringInsightView(problem: c) } label: { caseRow(c, locked: false) }.buttonStyle(.plain)
            }
        }
    }

    private func caseRow(_ c: ChineseProblem, locked: Bool) -> some View {
        HStack(spacing: Spacing.md) {
            Image(systemName: locked ? "lock.fill" : "eye.fill")
                .font(.title3).foregroundColor(locked ? .secondary : .apexLava)
            VStack(alignment: .leading, spacing: 2) {
                Text(c.topic.name).font(AppFont.cardTitle)
                Text(c.content).font(.caption).foregroundColor(.secondary).lineLimit(2)
            }
            Spacer()
            Image(systemName: "chevron.right").font(.caption).foregroundColor(.secondary)
        }
        .cardSurface(padding: Spacing.lg)
    }
}

// MARK: - 错题本

struct ErrorBookView: View {
    @ObservedObject private var progress = ProgressManager.shared
    private var problems: [ChineseProblem] { progress.errorProblems(from: ProblemBank.all) }
    private var ranking: [(trap: TrapType, count: Int)] { progress.trapRanking() }

    var body: some View {
        Group {
            if problems.isEmpty {
                ContentUnavailableViewCompat(title: "还没有错题",
                                             systemImage: "checkmark.seal",
                                             description: "答错或自评未达标的题会自动收录。给每道错题标上「命题陷阱」，复盘时只看陷阱，提分最快。")
            } else {
                List {
                    if !ranking.isEmpty {
                        Section("高发陷阱榜") {
                            ForEach(ranking, id: \.trap) { item in
                                HStack {
                                    Label(item.trap.rawValue, systemImage: item.trap.icon)
                                        .font(.subheadline)
                                    Spacer()
                                    Text("\(item.count) 次").font(.caption.bold()).foregroundColor(.apexLava)
                                }
                            }
                        }
                    }
                    Section("错题 · 点开标注陷阱") {
                        ForEach(problems) { p in
                            NavigationLink { ErrorDetailView(problem: p) } label: { errorRow(p) }
                        }
                    }
                }
            }
        }
        .navigationTitle("错题本")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func errorRow(_ p: ChineseProblem) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(p.content).font(.subheadline).lineLimit(2)
            HStack(spacing: 6) {
                TagChip(text: p.topic.name, color: p.topic.color)
                if let t = progress.trap(for: p.id) {
                    TagChip(text: t.rawValue, color: .apexLava)
                } else {
                    Text("未标陷阱").font(AppFont.chip).foregroundColor(.secondary)
                }
            }
        }.padding(.vertical, 2)
    }
}

// MARK: - 错题详情（复盘 + 陷阱归因）

struct ErrorDetailView: View {
    let problem: ChineseProblem
    @ObservedObject private var progress = ProgressManager.shared

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                ProblemCard(problem: problem)

                VStack(alignment: .leading, spacing: Spacing.sm) {
                    SectionHeader(title: "这道题踩了什么陷阱？", systemImage: "scope", accent: .apexLava)
                    Text("只记陷阱，不抄全题——下次见到同类陷阱就能躲开。")
                        .font(.caption).foregroundColor(.secondary)
                    let cur = progress.trap(for: problem.id)
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: Spacing.sm) {
                        ForEach(TrapType.allCases) { t in
                            trapChip(t, selected: cur == t)
                        }
                    }
                    if let cur {
                        Label(cur.hint, systemImage: "lightbulb")
                            .font(.caption).foregroundColor(.secondary)
                            .padding(.top, 2)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .cardSurface()
            }
            .padding(Spacing.xl)
            .readableWidth()
        }
        .background(Color.apexBackground.ignoresSafeArea())
        .navigationTitle("错题复盘")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func trapChip(_ t: TrapType, selected: Bool) -> some View {
        Button {
            progress.setTrap(selected ? nil : t, for: problem.id)
        } label: {
            HStack(spacing: 5) {
                Image(systemName: t.icon).font(.caption2)
                Text(t.rawValue).font(.caption)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 8)
            .foregroundColor(selected ? .white : .primary)
            .background(selected ? Color.apexLava : Color.apexCardSurface)
            .clipShape(RoundedRectangle(cornerRadius: Radius.chip))
        }
        .buttonStyle(.plain)
    }
}
