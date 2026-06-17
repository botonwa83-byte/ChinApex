import Foundation
import SwiftUI

// MARK: - 进度引擎：练习记录 + 主线进度 + 连击
// 客观题答对=correct；主观题自评得分 ≥60% 满分记为 correct。
// 节点通关：节点内答对/达标 ≥60% 的题。

struct ProblemStats: Codable {
    var attempts: Int = 0
    var correct: Int = 0
    var everCorrect: Bool = false
    var flagged: Bool = false
    var bestSelfScore: Double = 0      // 主观题历史最高自评得分率(0...1)
    var accuracy: Double { attempts == 0 ? 0 : Double(correct) / Double(attempts) }
}

final class ProgressManager: ObservableObject {
    static let shared = ProgressManager()

    @Published private(set) var stats: [String: ProblemStats] = [:]
    @Published private(set) var viewedBossCases: Set<String> = []
    @Published private(set) var practiceDays: [String] = []
    /// 错题陷阱归因：problemId -> 陷阱类型 rawValue（良师益友 P4）。
    @Published private(set) var trapTags: [String: String] = [:]

    private let statsKey = "practice_stats_v1"
    private let bossKey = "viewed_boss_cases_v1"
    private let daysKey = "practice_days_v1"
    private let trapKey = "trap_tags_v1"

    private init() { load() }

    // MARK: 练习记录

    func stats(for problemId: String) -> ProblemStats { stats[problemId] ?? ProblemStats() }

    /// 客观题记录。
    func record(problemId: String, correct: Bool) {
        var s = stats(for: problemId)
        s.attempts += 1
        if correct { s.correct += 1; s.everCorrect = true }
        stats[problemId] = s
        touchToday(); save()
        ReviewScheduler.shared.recordAnswer(problemId: problemId, correct: correct)
    }

    /// 主观题自评记录：scoreRate = 命中采分点分 / 满分（0...1）。≥0.6 视为达标。
    func recordSelfGrade(problemId: String, scoreRate: Double) {
        var s = stats(for: problemId)
        s.attempts += 1
        let passed = scoreRate >= 0.6 - 1e-9
        if passed { s.correct += 1; s.everCorrect = true }
        s.bestSelfScore = max(s.bestSelfScore, scoreRate)
        stats[problemId] = s
        touchToday(); save()
        ReviewScheduler.shared.recordAnswer(problemId: problemId, correct: passed)
    }

    func toggleFlag(problemId: String) {
        var s = stats(for: problemId)
        s.flagged.toggle()
        stats[problemId] = s
        save()
    }

    func markBossViewed(_ caseId: String) {
        viewedBossCases.insert(caseId); save()
    }

    // MARK: 陷阱归因（P4）

    func trap(for problemId: String) -> TrapType? {
        trapTags[problemId].flatMap { TrapType(rawValue: $0) }
    }

    func setTrap(_ trap: TrapType?, for problemId: String) {
        if let t = trap { trapTags[problemId] = t.rawValue } else { trapTags[problemId] = nil }
        save()
    }

    /// 高发陷阱榜：按出现次数降序。
    func trapRanking() -> [(trap: TrapType, count: Int)] {
        var counts: [TrapType: Int] = [:]
        for raw in trapTags.values {
            if let t = TrapType(rawValue: raw) { counts[t, default: 0] += 1 }
        }
        return counts.map { ($0.key, $0.value) }.sorted { $0.count > $1.count }
    }

    /// 错题本 = 答错过且未达标 ∪ 手动收藏。
    func errorProblems(from all: [ChineseProblem]) -> [ChineseProblem] {
        all.filter { p in
            let s = stats(for: p.id)
            return s.flagged || (s.attempts > s.correct && !s.everCorrect)
        }
    }

    // MARK: 主线进度

    func nodeProgress(_ node: LearningNode) -> Double {
        guard !node.problemIds.isEmpty else { return 0 }
        let solved = node.problemIds.filter { stats(for: $0).everCorrect }.count
        return Double(solved) / Double(node.problemIds.count)
    }

    func isNodeCompleted(_ node: LearningNode) -> Bool {
        !node.problemIds.isEmpty && nodeProgress(node) >= 0.6 - 1e-9
    }

    func nodeState(_ node: LearningNode, in line: [LearningNode]) -> NodeState {
        isNodeCompleted(node) ? .completed : .current
    }

    func currentNode(in line: [LearningNode]) -> LearningNode? {
        line.first { !isNodeCompleted($0) } ?? line.last
    }

    var completedNodeCount: Int {
        MainLineData.nodes.filter { isNodeCompleted($0) }.count
    }

    var unlockedWeapons: [ChineseWeapon] {
        MainLineData.nodes.compactMap { node in
            guard let w = node.weaponUnlocked, isNodeCompleted(node) else { return nil }
            return w
        }
    }

    // MARK: 学情诊断

    struct NodeDiagnosis: Identifiable {
        let node: LearningNode
        let attempted: Int
        let correct: Int
        var accuracy: Double { attempted == 0 ? 0 : Double(correct) / Double(attempted) }
        var id: String { node.id }
    }

    struct KnowledgeDiagnosis: Identifiable {
        let tag: String
        let attempted: Int
        let correct: Int
        var accuracy: Double { attempted == 0 ? 0 : Double(correct) / Double(attempted) }
        var id: String { tag }
    }

    func diagnosis() -> [NodeDiagnosis] {
        var byNode: [String: (att: Int, cor: Int)] = [:]
        for p in ProblemBank.all {
            let s = stats(for: p.id)
            guard s.attempts > 0, let nid = p.nodeId else { continue }
            var v = byNode[nid] ?? (0, 0)
            v.att += s.attempts; v.cor += s.correct
            byNode[nid] = v
        }
        return byNode.compactMap { nid, v in
            guard let node = MainLineData.node(id: nid) else { return nil }
            return NodeDiagnosis(node: node, attempted: v.att, correct: v.cor)
        }.sorted { $0.accuracy < $1.accuracy }
    }

    func weakNodes(limit: Int = 3) -> [NodeDiagnosis] {
        Array(diagnosis().filter { $0.attempted >= 2 }.prefix(limit))
    }

    func knowledgeDiagnosis() -> [KnowledgeDiagnosis] {
        var byTag: [String: (att: Int, cor: Int)] = [:]
        for p in ProblemBank.all {
            let s = stats(for: p.id)
            guard s.attempts > 0 else { continue }
            for tag in p.resolvedKnowledgeTags {
                var v = byTag[tag] ?? (0, 0)
                v.att += s.attempts
                v.cor += s.correct
                byTag[tag] = v
            }
        }
        return byTag.map { tag, v in
            KnowledgeDiagnosis(tag: tag, attempted: v.att, correct: v.cor)
        }
        .sorted {
            if abs($0.accuracy - $1.accuracy) > 1e-9 { return $0.accuracy < $1.accuracy }
            return $0.attempted > $1.attempted
        }
    }

    func weakKnowledge(limit: Int = 6) -> [KnowledgeDiagnosis] {
        Array(knowledgeDiagnosis().filter { $0.attempted >= 2 }.prefix(limit))
    }

    var overallAccuracy: Double {
        totalAttempts == 0 ? 0 : Double(totalCorrect) / Double(totalAttempts)
    }

    // MARK: 连击

    private func touchToday() {
        let today = Self.dayString(Date())
        if practiceDays.last != today { practiceDays.append(today) }
    }

    var streak: Int {
        let fmt = Self.dayFormatter
        var streak = 0
        var cursor = Date()
        let days = Set(practiceDays)
        if !days.contains(Self.dayString(cursor)) {
            cursor = Calendar.current.date(byAdding: .day, value: -1, to: cursor)!
        }
        while days.contains(fmt.string(from: cursor)) {
            streak += 1
            cursor = Calendar.current.date(byAdding: .day, value: -1, to: cursor)!
        }
        return streak
    }

    var totalAttempts: Int { stats.values.reduce(0) { $0 + $1.attempts } }
    var totalCorrect: Int { stats.values.reduce(0) { $0 + $1.correct } }

    private static let dayFormatter: DateFormatter = {
        let f = DateFormatter(); f.dateFormat = "yyyy-MM-dd"; return f
    }()
    private static func dayString(_ d: Date) -> String { dayFormatter.string(from: d) }

    // MARK: 持久化

    private func save() {
        let ud = UserDefaults.standard
        if let data = try? JSONEncoder().encode(stats) { ud.set(data, forKey: statsKey) }
        ud.set(Array(viewedBossCases), forKey: bossKey)
        ud.set(practiceDays, forKey: daysKey)
        ud.set(trapTags, forKey: trapKey)
    }

    private func load() {
        let ud = UserDefaults.standard
        if let data = ud.data(forKey: statsKey),
           let decoded = try? JSONDecoder().decode([String: ProblemStats].self, from: data) {
            stats = decoded
        }
        viewedBossCases = Set(ud.stringArray(forKey: bossKey) ?? [])
        practiceDays = ud.stringArray(forKey: daysKey) ?? []
        trapTags = (ud.dictionary(forKey: trapKey) as? [String: String]) ?? [:]
    }
}
