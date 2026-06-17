import Foundation

// MARK: - 每日高频微任务（良师益友·习惯层）
// 思路源自高分操作手册「每天极简时间表」：明确告诉学生「今天练这几样」，
// 每样 5~10 分钟、可完成、可打勾。任务每天按日期确定性生成（同一天固定，换天刷新）。

struct DailyTask: Identifiable {
    let id: String          // 任务类型标识（当天稳定）
    let title: String
    let detail: String
    let icon: String
    let minutes: Int
    let problems: [ChineseProblem]
}

final class DailyPlanManager: ObservableObject {
    static let shared = DailyPlanManager()

    @Published private(set) var doneIDs: Set<String> = []
    private var dateKey: String = ""

    private init() { refreshIfNeeded() }

    // MARK: 今日任务（确定性生成）

    var tasks: [DailyTask] {
        let seed = Self.dayNumber()
        let readingTopic: ChineseTopic = seed % 2 == 0 ? .infoReading : .literaryReading
        return [
            task("dt_classical", "文言 · 断句翻译", "1 段断句 + 1 句翻译，练「组词法」", "scroll", 10,
                 pick(topic: .classical, seed: seed, count: 2, kindPref: .objective)),
            task("dt_reading", "阅读 · 原文定位", "2 题长材料思路，先回原文找采分点", "doc.text.magnifyingglass", 8,
                 pick(topic: readingTopic, seed: seed &+ 23, count: 2, kindPref: .subjective)),
            task("dt_dictation", "默写 · 攻易错", "2 句情境默写，只盯易错字", "pencil.line", 5,
                 pick(topic: .dictation, seed: seed &+ 7, count: 2)),
            task("dt_language", "语用 · 防陷阱", "2 题成语/病句，认准命题陷阱", "text.alignleft", 5,
                 pick(topic: .language, seed: seed &+ 19, count: 2)),
            task("dt_composition", "作文 · 审题升格", "1 题审题或升格，把 60 分拆小练", "square.and.pencil", 7,
                 pick(topic: .composition, seed: seed &+ 31, count: 1, kindPref: .subjective))
        ].filter { !$0.problems.isEmpty }
    }

    var completedCount: Int { tasks.filter { doneIDs.contains($0.id) }.count }
    var totalMinutes: Int { tasks.reduce(0) { $0 + $1.minutes } }
    var allDone: Bool { !tasks.isEmpty && completedCount == tasks.count }

    func isDone(_ id: String) -> Bool { doneIDs.contains(id) }

    func markDone(_ id: String) {
        refreshIfNeeded()
        guard !doneIDs.contains(id) else { return }
        doneIDs.insert(id)
        persist()
    }

    // MARK: 内部

    private func task(_ id: String, _ title: String, _ detail: String,
                      _ icon: String, _ minutes: Int, _ problems: [ChineseProblem]) -> DailyTask {
        DailyTask(id: id, title: title, detail: detail, icon: icon, minutes: minutes, problems: problems)
    }

    /// 按 topic 确定性抽取 count 道题（同一天稳定）。
    private func pick(topic: ChineseTopic, seed: Int, count: Int, kindPref: ProblemKind? = nil) -> [ChineseProblem] {
        var pool = ProblemBank.all.filter { $0.topic == topic }
        if let k = kindPref {
            let preferred = pool.filter { $0.kind == k }
            if preferred.count >= count { pool = preferred }
        }
        guard !pool.isEmpty else { return [] }
        let start = abs(seed) % pool.count
        var result: [ChineseProblem] = []
        for i in 0..<min(count, pool.count) {
            result.append(pool[(start + i) % pool.count])
        }
        return result
    }

    private func refreshIfNeeded() {
        let today = Self.todayKey()
        guard today != dateKey else { return }
        dateKey = today
        let saved = UserDefaults.standard.stringArray(forKey: storageKey()) ?? []
        doneIDs = Set(saved)
    }

    private func persist() {
        UserDefaults.standard.set(Array(doneIDs), forKey: storageKey())
    }

    private func storageKey() -> String { "dailyPlanDone_\(dateKey)" }

    private static func todayKey() -> String {
        let f = DateFormatter(); f.dateFormat = "yyyy-MM-dd"; f.locale = Locale(identifier: "en_US_POSIX")
        return f.string(from: Date())
    }

    /// 自纪元起的天数，用作确定性种子。
    private static func dayNumber() -> Int {
        Int(Date().timeIntervalSince1970 / 86400)
    }
}
