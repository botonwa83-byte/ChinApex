import SwiftUI

// MARK: - 语文题型（板块）

enum ChineseTopic: String, Codable, CaseIterable, Identifiable {
    // 初中基础
    case charBasics       // 字音字形成语
    case baseDictation    // 基础默写
    // 高中核心
    case infoReading      // 信息类阅读
    case literaryReading  // 文学类阅读
    case classical        // 文言文
    case poetry           // 古诗鉴赏
    case dictation        // 名篇默写（64 篇）
    case language         // 语言文字运用
    case composition      // 作文
    // 冲刺
    case comprehensive    // 全卷压轴综合

    var id: String { rawValue }

    var name: String {
        switch self {
        case .charBasics:      return "字音字形成语"
        case .baseDictation:   return "基础默写"
        case .infoReading:     return "信息类阅读"
        case .literaryReading: return "文学类阅读"
        case .classical:       return "文言文"
        case .poetry:          return "古诗鉴赏"
        case .dictation:       return "名篇默写"
        case .language:        return "语言文字运用"
        case .composition:     return "作文"
        case .comprehensive:   return "全卷压轴"
        }
    }

    var stage: Stage {
        switch self {
        case .charBasics, .baseDictation: return .junior
        case .comprehensive: return .sprint
        default: return .senior
        }
    }

    var icon: String {
        switch self {
        case .charBasics:      return "character.book.closed"
        case .baseDictation:   return "pencil"
        case .infoReading:     return "doc.text.magnifyingglass"
        case .literaryReading: return "book.closed"
        case .classical:       return "scroll"
        case .poetry:          return "music.quarternote.3"
        case .dictation:       return "pencil.line"
        case .language:        return "text.alignleft"
        case .composition:     return "square.and.pencil"
        case .comprehensive:   return "trophy"
        }
    }

    var color: Color {
        switch self {
        case .charBasics, .baseDictation: return .stageJunior
        case .infoReading:     return .apexStarBlue
        case .literaryReading: return .apexLava
        case .classical:       return .apexMystery
        case .poetry:          return .apexEmerald
        case .dictation:       return .apexGold
        case .language:        return .stageOlympiad
        case .composition:     return .stageSenior
        case .comprehensive:   return .apexLava
        }
    }
}

// MARK: - 语文方法武器（答题套路 / 踩分技巧）

enum ChineseWeapon: String, Codable, CaseIterable, Identifiable {
    // 初中
    case charDistinguish   // 字形辨析法
    case idiomContext      // 成语语境法
    case dictationAssoc    // 默写情境联想
    // 高中
    case scoringPointHit   // 采分点踩点法
    case emotionTemplate   // 情感术语模板
    case sentenceTriple    // 句子赏析三角度
    case characterExtract  // 人物形象提取法
    case classicalDecode   // 文言对译法
    case infoLocate        // 信息比对定位法
    case promptKeyword     // 抓关键词审题法
    case upgradeRubric     // 升格量表
    // 冲刺
    case multiAngle        // 探究题多角度法
    case critiqueTerm      // 文学评论术语

    var id: String { rawValue }

    var name: String {
        switch self {
        case .charDistinguish:  return "字形辨析法"
        case .idiomContext:     return "成语语境法"
        case .dictationAssoc:   return "默写情境联想"
        case .scoringPointHit:  return "采分点踩点法"
        case .emotionTemplate:  return "情感术语模板"
        case .sentenceTriple:   return "句子赏析三角度"
        case .characterExtract: return "人物形象提取法"
        case .classicalDecode:  return "文言对译法"
        case .infoLocate:       return "信息比对定位法"
        case .promptKeyword:    return "抓关键词审题法"
        case .upgradeRubric:    return "升格量表"
        case .multiAngle:       return "探究题多角度法"
        case .critiqueTerm:     return "文学评论术语"
        }
    }

    var stage: Stage {
        switch self {
        case .charDistinguish, .idiomContext, .dictationAssoc: return .junior
        case .multiAngle, .critiqueTerm: return .sprint
        default: return .senior
        }
    }

    /// 一句话说明这把武器"看穿"了什么。
    var insight: String {
        switch self {
        case .charDistinguish:  return "据义辨形：弄清字义，错别字无处遁形"
        case .idiomContext:     return "成语对错看语境：褒贬、对象、轻重是否匹配"
        case .dictationAssoc:   return "由情境锁名句：抓提示里的意象与情感关键词"
        case .scoringPointHit:  return "答案是踩点给分：先列采分点，再逐点作答"
        case .emotionTemplate:  return "情感题模板：手法(术语)→结合诗句→效果→情感"
        case .sentenceTriple:   return "句子赏析三角度：修辞/句式/用词 → 分析 → 效果"
        case .characterExtract: return "人物形象：身份概括 + 性格特征(形容词) + 文本依据"
        case .classicalDecode:  return "文言逐字对译：留删补换调，字字落实再通顺"
        case .infoLocate:       return "信息题定位比对：回原文找依据，看偷换与遗漏"
        case .promptKeyword:    return "审题抓关键词：圈出材料的核心概念与限制条件"
        case .upgradeRubric:    return "作文升格量表：内容/表达/发展三维对照找差距"
        case .multiAngle:       return "探究题多角度：文本+主旨+现实，分点立体作答"
        case .critiqueTerm:     return "文学评论术语：叙事视角、意象、张力等专业词撑起评分"
        }
    }

    /// 最狠一招：可立即执行的提分动作（提分术，源自高分操作手册思路）。
    var killerMove: String {
        switch self {
        case .charDistinguish:  return "先想这个字「什么意思」，再判字形对错——据义辨形，别凭语感。"
        case .idiomContext:     return "成语先看语境三件事：褒贬 / 对象 / 轻重，对不上就是错。"
        case .dictationAssoc:   return "只练你「会写错的那几个字」，别傻背全篇——盯住易错字。"
        case .scoringPointHit:  return "下笔前先在草稿列出采分点，再逐点作答、分条写①②③。"
        case .emotionTemplate:  return "诗歌答题死公式：术语 + 翻译诗句 + 情感，缺一不可（核心术语只记 8 个）。"
        case .sentenceTriple:   return "赏析三件套：哪个角度(修辞/句式/用词) → 具体怎么好 → 什么效果/情感。"
        case .characterExtract: return "文学主观题背死 6 维度：人物/情节/环境/主旨/读者/语言，任选 3 个组合必踩分。"
        case .classicalDecode:  return "翻译先圈人名地名官名(跳过不译)，剩下单字「组双字」，组不出的就是采分点。"
        case .infoLocate:       return "读文只用笔尖指着读，圈「但是/因此/例如」，答案必在这三类词附近。"
        case .promptKeyword:    return "审题圈核心概念+限制词；作文第一段一句话亮观点，每段首句是短判断句。"
        case .upgradeRubric:    return "对照内容/表达/发展三维勾选，精准找出你离上一档差在「哪一维」。"
        case .multiAngle:       return "探究先亮观点，再从「文本+主旨+现实」三角度分点，自圆其说。"
        case .critiqueTerm:     return "用专业术语撑分：叙事视角/意象/张力/反讽…一个术语顶一句白话。"
        }
    }

    var icon: String {
        switch self {
        case .charDistinguish:  return "textformat.abc"
        case .idiomContext:     return "quote.bubble"
        case .dictationAssoc:   return "lightbulb"
        case .scoringPointHit:  return "scope"
        case .emotionTemplate:  return "heart.text.square"
        case .sentenceTriple:   return "text.quote"
        case .characterExtract: return "person.crop.rectangle"
        case .classicalDecode:  return "character.book.closed"
        case .infoLocate:       return "doc.text.magnifyingglass"
        case .promptKeyword:    return "key"
        case .upgradeRubric:    return "checklist"
        case .multiAngle:       return "rectangle.3.group"
        case .critiqueTerm:     return "text.book.closed"
        }
    }
}

// MARK: - 采分点（灵魂数据）

struct ScoringPoint: Codable, Identifiable {
    let id: String
    let points: Double      // 该点分值
    let keyword: String     // 命中关键词 / 要点
    var term: String? = nil // 对应术语
    let hint: String        // 可自评的明确判断说明
}

// MARK: - 题目

enum ProblemKind: String, Codable {
    case objective   // 选择题（自动判对错）
    case subjective  // 主观题（采分点自评）
}

enum ProblemDifficulty: String, Codable, CaseIterable, Identifiable {
    case foundation = "基础"
    case standard = "标准"
    case advanced = "拔高"
    case sprint = "冲刺"

    var id: String { rawValue }
}

enum ExamQuestionType: String, Codable, CaseIterable, Identifiable {
    case charSound = "字音辨析"
    case charShape = "字形辨析"
    case idiomUsage = "成语语境"
    case dictation = "情境默写"
    case infoCompare = "信息比对"
    case infoSummary = "信息概括"
    case literaryCharacter = "人物形象"
    case literarySentence = "句子赏析"
    case literaryTheme = "情感主旨"
    case classicalWord = "文言实词"
    case classicalFunction = "文言虚词"
    case classicalTranslate = "文言翻译"
    case poetryEmotion = "诗歌情感"
    case poetryTechnique = "诗歌手法"
    case languageDisease = "病句辨析"
    case languageCoherence = "语段衔接"
    case compositionReview = "作文审题"
    case compositionStructure = "作文结构"
    case compositionUpgrade = "作文升格"
    case comprehensive = "综合压轴"

    var id: String { rawValue }
}

/// 阅卷人之眼：主观题的"双解对照"——参考答案 vs 采分点拆解。
struct ScoringInsight: Codable {
    let referenceAnswer: String      // 参考答案全文
    let scoringPoints: [ScoringPoint]
    var template: String? = nil      // 关联答题模板（结构）
    let graderNote: String           // 阅卷人批注（为何这么给分 / 看着对其实不给分）
    var commonTraps: [String] = []   // 常见坑

    var fullScore: Double { scoringPoints.reduce(0) { $0 + $1.points } }
}

struct ChineseProblem: Codable, Identifiable {
    let id: String
    let stage: Stage
    let topic: ChineseTopic
    let kind: ProblemKind
    let content: String

    // 选择题
    var options: [String] = []
    var answerIndex: Int? = nil

    let explanation: String
    var nodeId: String? = nil
    var weapon: ChineseWeapon? = nil

    // 主观题（采分点自评）
    var insight: ScoringInsight? = nil

    // 细粒度诊断元数据：可手填；未手填的老题由下方计算属性按板块/武器/题号推断。
    var knowledgeTags: [String] = []
    var difficulty: ProblemDifficulty? = nil
    var examType: ExamQuestionType? = nil
    var trapType: TrapType? = nil
    var estimatedMinutes: Int? = nil

    var isObjective: Bool { kind == .objective }

    var resolvedDifficulty: ProblemDifficulty {
        if let difficulty { return difficulty }
        if stage == .sprint || topic == .comprehensive { return .sprint }
        if kind == .subjective { return .advanced }
        switch topic {
        case .charBasics, .baseDictation, .dictation: return .foundation
        case .composition, .literaryReading, .classical, .poetry: return .standard
        default: return .standard
        }
    }

    var resolvedExamType: ExamQuestionType {
        if let examType { return examType }
        switch topic {
        case .charBasics:
            if id.contains("_s") || content.contains("注音") { return .charSound }
            if id.contains("_f") || content.contains("错别字") { return .charShape }
            return .idiomUsage
        case .baseDictation, .dictation:
            return .dictation
        case .infoReading:
            return kind == .objective ? .infoCompare : .infoSummary
        case .literaryReading:
            if weapon == .characterExtract || content.contains("人物") || content.contains("形象") { return .literaryCharacter }
            if weapon == .sentenceTriple || content.contains("赏析") || content.contains("画线句") { return .literarySentence }
            return .literaryTheme
        case .classical:
            if kind == .subjective || content.contains("译") { return .classicalTranslate }
            if content.contains("虚词") { return .classicalFunction }
            return .classicalWord
        case .poetry:
            if content.contains("手法") || content.contains("赏析") { return .poetryTechnique }
            return .poetryEmotion
        case .language:
            if content.contains("病") { return .languageDisease }
            return .languageCoherence
        case .composition:
            if nodeId == "n_comp_struct" { return .compositionStructure }
            if nodeId == "n_comp_upgrade" { return .compositionUpgrade }
            return .compositionReview
        case .comprehensive:
            return .comprehensive
        }
    }

    var resolvedTrapType: TrapType {
        if let trapType { return trapType }
        if let first = insight?.commonTraps.compactMap({ TrapType.infer(from: $0) }).first { return first }
        let text = content + " " + explanation
        if let inferred = TrapType.infer(from: text) { return inferred }
        switch resolvedExamType {
        case .infoCompare: return .substitute
        case .idiomUsage: return .object
        case .charShape, .charSound, .dictation: return .careless
        case .classicalWord, .classicalFunction: return .literal
        case .languageDisease, .languageCoherence: return .illogical
        default: return .unknown
        }
    }

    var resolvedEstimatedMinutes: Int {
        if let estimatedMinutes { return estimatedMinutes }
        if kind == .subjective {
            switch topic {
            case .composition: return 6
            case .infoReading, .literaryReading, .classical, .poetry, .comprehensive: return 5
            case .dictation, .baseDictation: return 2
            default: return 4
            }
        }
        switch topic {
        case .charBasics, .language: return 2
        case .dictation, .baseDictation: return 2
        case .composition: return 3
        case .infoReading, .literaryReading, .classical, .poetry, .comprehensive: return 3
        }
    }

    var resolvedKnowledgeTags: [String] {
        if !knowledgeTags.isEmpty { return knowledgeTags }
        var tags = [topic.name, resolvedExamType.rawValue]
        if let weapon { tags.append(weapon.name) }
        if kind == .subjective { tags.append("采分点自评") }
        if insight != nil { tags.append("阅卷采分") }
        if topic == .composition, let nodeId {
            switch nodeId {
            case "n_comp_topic": tags.append("审题立意")
            case "n_comp_struct": tags.append("分论点素材")
            case "n_comp_upgrade": tags.append("语言升格")
            default: break
            }
        }
        if topic == .dictation || topic == .baseDictation { tags.append("易错字") }
        return Array(Set(tags)).sorted()
    }
}
