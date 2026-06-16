import Foundation

// MARK: - 飞花令：把背诵变成与「古人 AI 棋手」的对战

/// 一句含「令字」的名句（诚信红线：诗句与出处准确）。
struct FeihuaLine: Codable, Identifiable, Hashable {
    let id: String
    let line: String
    let source: String
}

/// 一个令字及其名句库（如「月」串起所有含月的名句）。
struct FeihuaTopic: Codable, Identifiable {
    let id: String       // 如 "fh_yue"
    let char: String     // 令字，如 "月"
    let lines: [FeihuaLine]
}
