import Foundation

// MARK: - 阅读完整题组
// 基于原文定位材料自动生成一篇多问训练，避免同一篇材料在两套数据里重复维护。

enum ReadingQuestionSetData {
    static let all: [ReadingQuestionSet] = EvidenceData.all.map(makeSet)

    static var infoSets: [ReadingQuestionSet] {
        all.filter { $0.category == "信息类" }
    }

    static var literarySets: [ReadingQuestionSet] {
        all.filter { $0.category == "文学类" }
    }

    private static func makeSet(from passage: ReadingPassage) -> ReadingQuestionSet {
        let first = ReadingSetQuestion(
            id: "\(passage.id)_q1",
            prompt: passage.question,
            referenceAnswer: passage.referenceAnswer,
            points: passage.fullScore,
            evidence: passage.evidence
        )

        let second: ReadingSetQuestion
        let third: ReadingSetQuestion
        let fourth: ReadingSetQuestion
        if passage.category == "信息类" {
            second = infoReasonQuestion(passage)
            third = infoActionQuestion(passage)
            fourth = infoArgumentFeatureQuestion(passage)
        } else {
            second = literaryExpressionQuestion(passage)
            third = literaryThemeQuestion(passage)
            fourth = literaryTitleQuestion(passage)
        }

        return ReadingQuestionSet(
            id: "set_\(passage.id)",
            title: passage.title,
            category: passage.category,
            sentences: passage.sentences,
            questions: [first, second, third, fourth]
        )
    }

    private static func infoReasonQuestion(_ p: ReadingPassage) -> ReadingSetQuestion {
        let mid = max(0, min(p.sentences.count - 1, p.sentences.count / 2))
        let last = max(0, p.sentences.count - 1)
        return ReadingSetQuestion(
            id: "\(p.id)_q2",
            prompt: "材料是如何围绕『\(p.title)』展开论述的？请简要分析。（4 分）",
            referenceAnswer: "①先提出或呈现相关现象；②再分析其积极意义与现实问题；③最后落到应对方向或价值判断。",
            points: 4,
            evidence: [
                EvidencePoint(id: "\(p.id)_q2_1", gist: "开头呈现现象或背景",
                              sourceIndices: [0], points: 1.5,
                              howToSay: "看材料开头如何引出话题，概括为现象/背景。"),
                EvidencePoint(id: "\(p.id)_q2_2", gist: "中间展开意义与问题",
                              sourceIndices: [mid], points: 1.5,
                              howToSay: "材料中部通常既写作用，也写风险或限制，要概括两面。"),
                EvidencePoint(id: "\(p.id)_q2_3", gist: "结尾提出方向或判断",
                              sourceIndices: [last], points: 1.0,
                              howToSay: "末句常是总结或对策句，转化为论述落点。")
            ]
        )
    }

    private static func infoActionQuestion(_ p: ReadingPassage) -> ReadingSetQuestion {
        let start = min(1, max(0, p.sentences.count - 1))
        let lastTwo = Array(max(0, p.sentences.count - 2)..<p.sentences.count)
        return ReadingSetQuestion(
            id: "\(p.id)_q3",
            prompt: "结合材料，针对『\(p.title)』相关问题提出两条可行建议。（4 分）",
            referenceAnswer: "①从个人或使用者角度，提高辨别、参与或行动意识；②从平台、学校、社区或管理者角度，完善机制、服务和长期运营。",
            points: 4,
            evidence: [
                EvidencePoint(id: "\(p.id)_q3_1", gist: "个人/参与者层面建议",
                              sourceIndices: [start], points: 2,
                              howToSay: "从材料中涉及的具体行动出发，转成个人层面的建议。"),
                EvidencePoint(id: "\(p.id)_q3_2", gist: "系统/管理者层面建议",
                              sourceIndices: lastTwo, points: 2,
                              howToSay: "从材料末尾的对策、价值判断或保障条件，转成制度/运营层面的建议。")
            ]
        )
    }

    private static func infoArgumentFeatureQuestion(_ p: ReadingPassage) -> ReadingSetQuestion {
        let mid = max(0, min(p.sentences.count - 1, p.sentences.count / 2))
        let last = max(0, p.sentences.count - 1)
        return ReadingSetQuestion(
            id: "\(p.id)_q4",
            prompt: "这则材料的论述有什么特点？请结合文本简要分析。（4 分）",
            referenceAnswer: "①围绕核心话题展开，先呈现现象或背景，再分析价值、问题或原因；②论述较有现实针对性，结尾常落到对策、判断或价值引导。",
            points: 4,
            evidence: [
                EvidencePoint(id: "\(p.id)_q4_1", gist: "围绕核心话题层层展开",
                              sourceIndices: [0, mid], points: 2,
                              howToSay: "从材料首句和中部内容看出论述中心与展开层次，答成「先提出话题，再分析意义/问题」。"),
                EvidencePoint(id: "\(p.id)_q4_2", gist: "现实针对性与价值落点",
                              sourceIndices: [last], points: 2,
                              howToSay: "抓住结尾的对策、判断或价值句，概括材料的现实针对性。")
            ]
        )
    }

    private static func literaryExpressionQuestion(_ p: ReadingPassage) -> ReadingSetQuestion {
        let first = 0
        let mid = max(0, min(p.sentences.count - 1, p.sentences.count / 2))
        let last = max(0, p.sentences.count - 1)
        return ReadingSetQuestion(
            id: "\(p.id)_q2",
            prompt: "文中重要物象或细节有什么表达效果？请结合文本分析。（6 分）",
            referenceAnswer: "①作为线索串联相关情节；②通过具体细节刻画人物或营造氛围；③承载情感，深化主旨。",
            points: 6,
            evidence: [
                EvidencePoint(id: "\(p.id)_q2_1", gist: "线索或场景作用",
                              sourceIndices: [first], points: 2,
                              howToSay: "开头出现的物象/场景往往有引出故事和贯穿文本的作用。"),
                EvidencePoint(id: "\(p.id)_q2_2", gist: "刻画人物或营造氛围",
                              sourceIndices: [mid], points: 2,
                              howToSay: "中部细节通常关联人物动作、语言或环境氛围，要转成表达效果。"),
                EvidencePoint(id: "\(p.id)_q2_3", gist: "承载情感、深化主旨",
                              sourceIndices: [last], points: 2,
                              howToSay: "结尾句常把物象升格为情感或主旨，要答出深层作用。")
            ]
        )
    }

    private static func literaryThemeQuestion(_ p: ReadingPassage) -> ReadingSetQuestion {
        let lastTwo = Array(max(0, p.sentences.count - 2)..<p.sentences.count)
        return ReadingSetQuestion(
            id: "\(p.id)_q3",
            prompt: "结合全文，概括作品表达的情感或主题。（4 分）",
            referenceAnswer: "①表达对人物、旧事或平凡劳动的理解与珍视；②在具体生活细节中升华出亲情、坚守、传承或温暖等主题。",
            points: 4,
            evidence: [
                EvidencePoint(id: "\(p.id)_q3_1", gist: "具体情感对象",
                              sourceIndices: [0], points: 2,
                              howToSay: "先说清作者情感指向谁或什么，不要只写『很感动』。"),
                EvidencePoint(id: "\(p.id)_q3_2", gist: "主题升华",
                              sourceIndices: lastTwo, points: 2,
                              howToSay: "抓住结尾抒情/议论/象征句，概括作品主旨。")
            ]
        )
    }

    private static func literaryTitleQuestion(_ p: ReadingPassage) -> ReadingSetQuestion {
        let mid = max(0, min(p.sentences.count - 1, p.sentences.count / 2))
        let last = max(0, p.sentences.count - 1)
        return ReadingSetQuestion(
            id: "\(p.id)_q4",
            prompt: "作品以『\(p.title)』为题，有什么好处？请简要分析。（4 分）",
            referenceAnswer: "①标题点出核心人物、场景或物象，具有概括内容、串联情节的作用；②标题承载情感与象征意味，有助于深化主题、引发读者回味。",
            points: 4,
            evidence: [
                EvidencePoint(id: "\(p.id)_q4_1", gist: "概括内容或串联情节",
                              sourceIndices: [0, mid], points: 2,
                              howToSay: "标题往往对应开头出现的人物、场景或物象，并在中部继续推动叙事。"),
                EvidencePoint(id: "\(p.id)_q4_2", gist: "承载情感、深化主题",
                              sourceIndices: [last], points: 2,
                              howToSay: "抓结尾抒情、议论或象征句，把标题上升为情感和主题。")
            ]
        )
    }
}
