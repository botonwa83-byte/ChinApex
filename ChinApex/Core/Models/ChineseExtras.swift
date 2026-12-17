import Foundation

// MARK: - 术语模板（语文的「公式」）

struct TermEntry: Codable, Identifiable {
    let term: String
    let meaning: String
    var id: String { term }
}

struct AnswerTemplate: Codable, Identifiable {
    let id: String
    let category: String        // 如「诗歌情感题」
    let weapon: ChineseWeapon
    let signal: String          // 何时使用
    let structure: [String]     // 作答结构步骤
    let terms: [TermEntry]      // 该类常用术语
    let example: String         // 一句话范例
}

// MARK: - 默写（情境默写，可自评）

struct DictationEntry: Codable, Identifiable {
    let id: String
    let source: String          // 篇目
    let situation: String       // 情境提示
    let lines: [String]         // 应填名句（逐句一个采分点）
    let tricky: [String]        // 易错字
}

// MARK: - 语文巨人（情感钩子）

struct Giant: Codable, Identifiable {
    let id: String
    let name: String
    let era: String
    let title: String           // 称号，如「诗圣」
    let intro: String
    let masterpieces: [String]  // 代表作
    let examHook: String        // 钩回考点：高考常考什么
    let icon: String
}

// MARK: - 故事档案馆（篇末钩回考点）

struct LoreStory: Codable, Identifiable {
    let id: String
    let title: String
    let body: String
    var themes: [String] = []
    var examUse: String = ""
    let examHook: String        // 钩回名篇默写/阅读考点
}

// MARK: - 作文题 + 范文 + 升格量表

struct RubricItem: Codable, Identifiable {
    let id: String
    let dimension: String       // 内容 / 表达 / 发展
    let descriptor: String      // 评分描述
    let maxScore: Int
}

struct ModelEssay: Codable, Identifiable {
    let id: String
    let title: String
    let level: String           // 满分 / 一类
    let excerpt: String
    let highlights: [String]
}

// MARK: - 命题陷阱归因（良师益友·P4：错题不抄，只记「踩了什么陷阱」）

enum TrapType: String, CaseIterable, Identifiable, Codable {
    case substitute   = "偷换概念"
    case overgeneral  = "以偏概全"
    case tense        = "混淆时态"
    case fabricate    = "无中生有"
    case causation    = "强加因果"
    case object       = "对象误用"
    case literal      = "望文生义"
    case illogical    = "不合逻辑"
    case careless     = "粗心看错"
    case unknown      = "知识没掌握"

    var id: String { rawValue }

    /// 一句话点醒：这个陷阱长什么样。
    var hint: String {
        switch self {
        case .substitute:  return "选项暗中替换了原文的对象 / 概念"
        case .overgeneral: return "把「部分」说成「全部」，扩大范围"
        case .tense:       return "已然 / 未然、将然互换"
        case .fabricate:   return "原文没有，选项凭空添加"
        case .causation:   return "本无因果，硬说有因果"
        case .object:      return "成语 / 词语用错了对象或场合"
        case .literal:     return "只看字面，曲解了真正含义"
        case .illogical:   return "前后矛盾、两面对一面等逻辑问题"
        case .careless:    return "其实会做，看错题 / 看漏字"
        case .unknown:     return "相关知识点本身没掌握，需回去补"
        }
    }

    var icon: String {
        switch self {
        case .substitute:  return "arrow.left.arrow.right"
        case .overgeneral: return "arrow.up.left.and.arrow.down.right"
        case .tense:       return "clock.arrow.circlepath"
        case .fabricate:   return "plus.circle"
        case .causation:   return "arrow.triangle.branch"
        case .object:      return "person.crop.circle.badge.xmark"
        case .literal:     return "character.book.closed"
        case .illogical:   return "exclamationmark.triangle"
        case .careless:    return "eye.trianglebadge.exclamationmark"
        case .unknown:     return "questionmark.circle"
        }
    }

    static func infer(_ text: String) -> TrapType? {
        infer(from: text)
    }

    static func infer(from text: String) -> TrapType? {
        let pairs: [(TrapType, [String])] = [
            (.substitute, ["偷换", "替换", "概念", "范围扩大", "对象改变"]),
            (.overgeneral, ["以偏概全", "部分", "全部", "所有", "扩大范围"]),
            (.tense, ["已然", "未然", "将然", "时态"]),
            (.fabricate, ["无中生有", "凭空", "原文没有", "没有依据"]),
            (.causation, ["强加因果", "因果", "原因", "导致"]),
            (.object, ["对象", "场合", "褒义", "贬义", "谦称", "敬称"]),
            (.literal, ["望文生义", "字面", "一词多义", "通假", "关键实词"]),
            (.illogical, ["不合逻辑", "两面对一面", "否定不当", "语序", "搭配不当"]),
            (.careless, ["粗心", "看错", "漏字", "错别字", "易错字"])
        ]
        return pairs.first { _, keys in keys.contains { text.contains($0) } }?.0
    }
}

// MARK: - 原文定位训练（良师益友·最大顿悟：80% 主观题答案就在原文，只是换了说法）

struct EvidencePoint: Codable, Identifiable {
    let id: String
    let gist: String            // 答案要点
    let sourceIndices: [Int]    // 答案出处：原文第几句（可多句）
    let points: Double          // 分值
    let howToSay: String        // 原文如何「换说法」转成答案
}

struct ReadingPassage: Codable, Identifiable {
    let id: String
    let title: String
    let category: String        // 信息类 / 文学类
    let sentences: [String]     // 原文按句切分，每句可点选高亮
    let question: String
    let referenceAnswer: String
    let evidence: [EvidencePoint]

    var fullScore: Double { evidence.reduce(0) { $0 + $1.points } }
    /// 所有正确出处句的下标集合。
    var sourceSet: Set<Int> { Set(evidence.flatMap { $0.sourceIndices }) }
}

// MARK: - 阅读完整题组（高考实战：一篇材料配 3-5 问）

struct ReadingSetQuestion: Codable, Identifiable {
    let id: String
    let prompt: String
    let referenceAnswer: String
    let points: Double
    let evidence: [EvidencePoint]
}

struct ReadingQuestionSet: Codable, Identifiable {
    let id: String
    let title: String
    let category: String
    let sentences: [String]
    let questions: [ReadingSetQuestion]

    var totalScore: Double { questions.reduce(0) { $0 + $1.points } }
    var sourceSet: Set<Int> { Set(questions.flatMap { $0.evidence }.flatMap { $0.sourceIndices }) }
}

// MARK: - 作文精选素材（良师益友 P7：2 人物×3 侧面，贴标签使用）

struct FigureFacet: Codable, Identifiable {
    let id: String
    let facet: String      // 侧面（如「豁达」）
    let story: String      // 一句话事例
    let apply: String      // 可论证的话题（贴标签用）
}

struct EssayFigure: Codable, Identifiable {
    let id: String
    let name: String
    let title: String      // 一句话定位
    let facets: [FigureFacet]
}

// MARK: - 范文骨架（只看每段首句尾句，练「短判断句」结构）

struct EssaySkeleton: Codable, Identifiable {
    let id: String
    let topic: String
    let thesis: String     // 中心论点
    let opening: String    // 开头（一句话亮观点）
    let points: [String]   // 分论点（短判断句）
    let closing: String    // 结尾（呼应升华）
}

// MARK: - 作文升格零件卡（拆零件练：审题/开头/分论点/论据/结尾/语言）

struct UpgradeCard: Codable, Identifiable {
    let id: String
    let part: String       // 零件：审题立意/开头/分论点/论据运用/结尾/语言
    let scenario: String   // 情境/题目简述
    let before: String     // 平庸/病文版
    let after: String      // 升格版
    let why: String        // 升格点评（为什么更好）
    let pattern: String    // 可套用的句式/方法
}

// MARK: - 作文考场组装法（从素材零件到完整文章）

struct CompositionAssemblyCard: Codable, Identifiable {
    let id: String
    let title: String
    let examSignal: String      // 何时使用
    let steps: [String]         // 考场操作步骤
    let sentenceFrames: [String] // 可直接套用的句式
    let commonPitfalls: [String] // 常见扣分坑
    let quickExample: String
}

struct CompositionPrompt: Codable, Identifiable {
    let id: String
    let type: String            // 材料作文 / 命题 / 话题
    let material: String
    let interpretKeys: [String] // 审题要点（抓关键词）
    let validAngles: [String]   // 参考立意角度
    let offTopicRedlines: [String] // 跑题红线
    let rubric: [RubricItem]
    let models: [ModelEssay]
}
