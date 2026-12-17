import XCTest
@testable import ChinApex

final class DataIntegrityTests: XCTestCase {

    func testProblemIdsUnique() {
        let ids = ProblemBank.all.map(\.id)
        XCTAssertEqual(ids.count, Set(ids).count, "题目 ID 不应重复")
    }

    func testMainLineOrderSequential() {
        let nodes = MainLineData.nodes
        XCTAssertEqual(nodes.count, 15, "登科之路应为 15 关")
        for (i, n) in nodes.enumerated() {
            XCTAssertEqual(n.order, i + 1, "节点 order 应按位置递增")
        }
        let nodeIds = nodes.map(\.id)
        XCTAssertEqual(nodeIds.count, Set(nodeIds).count, "节点 ID 不应重复")
    }

    func testNodeProblemRefsValid() {
        let allIds = Set(ProblemBank.all.map(\.id))
        for node in MainLineData.nodes {
            for pid in node.problemIds {
                XCTAssertTrue(allIds.contains(pid), "节点 \(node.id) 引用了不存在的题 \(pid)")
            }
        }
    }

    /// 体感丰满度守门：主线不能只当目录，点进每关都要有可练内容。
    func testMainLineVisiblePracticeCoverage() {
        for node in MainLineData.nodes {
            XCTAssertGreaterThanOrEqual(node.problemIds.count, 5,
                                        "节点 \(node.id) 主线露出题量过少，当前 \(node.problemIds.count)")
        }
    }

    /// 首页高频提分入口背后的内容不能退化，否则第一屏会重新显得空。
    func testHighFrequencyShortcutContentReady() {
        XCTAssertGreaterThanOrEqual(DictationData.all.count, 64, "默写星图入口应有 64+ 条")
        XCTAssertGreaterThanOrEqual(ReadingQuestionSetData.all.count, 20, "阅读题组入口应有 20+ 篇")
        XCTAssertGreaterThanOrEqual(CompositionData.all.count, 36, "作文工坊入口应有 36+ 道材料作文")
        XCTAssertGreaterThanOrEqual(CompositionUpgradeData.all.count, 102, "作文升格入口应有 102+ 张卡")
        XCTAssertGreaterThanOrEqual(TermLibraryData.all.count, 10, "术语模板入口应有足量模板")
    }

    func testDailyPlanCoversHighScoreTopics() {
        let tasks = DailyPlanManager.shared.tasks
        let ids = Set(tasks.map(\.id))
        XCTAssertTrue(ids.contains("dt_reading"), "每日计划应包含阅读任务")
        XCTAssertTrue(ids.contains("dt_composition"), "每日计划应包含作文任务")
        XCTAssertTrue(ids.contains("dt_dictation"), "每日计划应包含默写任务")
        XCTAssertGreaterThanOrEqual(DailyPlanManager.shared.totalMinutes, 30, "每日计划应有足量训练时长")
        XCTAssertLessThanOrEqual(DailyPlanManager.shared.totalMinutes, 40, "每日计划仍应保持可完成")
        for task in tasks {
            XCTAssertFalse(task.problems.isEmpty, "每日任务 \(task.id) 不应为空")
        }
    }

    /// 作文三关曾经为空，必须守住审题/结构/升格都有主线训练。
    func testCompositionMainLineNotEmpty() {
        let compositionNodes = MainLineData.nodes.filter { $0.topic == .composition }
        XCTAssertEqual(compositionNodes.count, 3, "作文主线应保持审题、结构、升格三关")
        for node in compositionNodes {
            XCTAssertGreaterThanOrEqual(node.problemIds.count, 5,
                                        "作文节点 \(node.id) 至少应有 5 道训练题")
            for pid in node.problemIds {
                let problem = ProblemBank.all.first { $0.id == pid }
                XCTAssertEqual(problem?.topic, .composition, "作文节点 \(node.id) 不应挂非作文题 \(pid)")
            }
        }
    }

    func testProblemNodeRefsValid() {
        let nodeIds = Set(MainLineData.nodes.map(\.id))
        for p in ProblemBank.all {
            if let nid = p.nodeId {
                XCTAssertTrue(nodeIds.contains(nid), "题 \(p.id) 挂到不存在的节点 \(nid)")
            }
        }
    }

    func testBossRefsValidAndSubjective() {
        for node in MainLineData.nodes {
            guard let bid = node.bossCaseId else { continue }
            guard let boss = ProblemBank.all.first(where: { $0.id == bid }) else {
                return XCTFail("节点 \(node.id) 的 Boss \(bid) 不存在")
            }
            XCTAssertEqual(boss.kind, .subjective, "Boss 应为主观题")
            XCTAssertNotNil(boss.insight, "Boss 必须含采分点透视 insight")
        }
    }

    func testObjectiveAnswerIndexValid() {
        for p in ProblemBank.all where p.kind == .objective {
            XCTAssertFalse(p.options.isEmpty, "客观题 \(p.id) 应有选项")
            guard let ans = p.answerIndex else { return XCTFail("客观题 \(p.id) 缺 answerIndex") }
            XCTAssertTrue(p.options.indices.contains(ans), "客观题 \(p.id) answerIndex 越界")
        }
    }

    /// 个性化诊断守门：每道题都必须能落到细粒度标签，而不是只剩大板块。
    func testProblemDiagnosticMetadataResolvable() {
        for p in ProblemBank.all {
            XCTAssertFalse(p.resolvedKnowledgeTags.isEmpty, "题 \(p.id) 缺知识标签")
            XCTAssertGreaterThan(p.resolvedEstimatedMinutes, 0, "题 \(p.id) 预计用时应 > 0")
            XCTAssertFalse(p.resolvedExamType.rawValue.isEmpty, "题 \(p.id) 缺题型")
            XCTAssertFalse(p.resolvedDifficulty.rawValue.isEmpty, "题 \(p.id) 缺难度")
            XCTAssertFalse(p.resolvedTrapType.rawValue.isEmpty, "题 \(p.id) 缺默认陷阱归因")
        }
    }

    func testKnowledgeMapGroupsCoverProblems() {
        let examTypeGroups = KnowledgeMapData.groups(mode: .examType)
        let difficultyGroups = KnowledgeMapData.groups(mode: .difficulty)
        let tagGroups = KnowledgeMapData.groups(mode: .tag)

        XCTAssertGreaterThanOrEqual(examTypeGroups.count, 10, "知识图谱题型分组过少")
        XCTAssertEqual(difficultyGroups.count, ProblemDifficulty.allCases.count, "知识图谱难度分组应覆盖全部难度")
        XCTAssertGreaterThanOrEqual(tagGroups.count, 20, "知识图谱知识点标签过少")

        for group in examTypeGroups + difficultyGroups + tagGroups {
            XCTAssertFalse(group.problems.isEmpty, "知识图谱分组 \(group.title) 不应为空")
            XCTAssertGreaterThan(group.avgMinutes, 0, "知识图谱分组 \(group.title) 平均用时应 > 0")
        }

        let examTypeIds = Set(examTypeGroups.flatMap { $0.problems.map(\.id) })
        let difficultyIds = Set(difficultyGroups.flatMap { $0.problems.map(\.id) })
        let tagIds = Set(tagGroups.flatMap { $0.problems.map(\.id) })
        let allIds = Set(ProblemBank.all.map(\.id))
        XCTAssertEqual(examTypeIds, allIds, "按题型分组应覆盖全部题")
        XCTAssertEqual(difficultyIds, allIds, "按难度分组应覆盖全部题")
        XCTAssertEqual(tagIds, allIds, "按知识点标签分组应覆盖全部题")
    }

    func testSubjectiveHasScoringPoints() {
        for p in ProblemBank.all where p.kind == .subjective {
            guard let ins = p.insight else { return XCTFail("主观题 \(p.id) 缺 insight") }
            XCTAssertFalse(ins.scoringPoints.isEmpty, "主观题 \(p.id) 应有采分点")
            XCTAssertGreaterThan(ins.fullScore, 0, "主观题 \(p.id) 满分应 > 0")
            let spIds = ins.scoringPoints.map(\.id)
            XCTAssertEqual(spIds.count, Set(spIds).count, "题 \(p.id) 采分点 ID 不应重复")
        }
    }

    func testTermLibraryIntegrity() {
        XCTAssertFalse(TermLibraryData.all.isEmpty)
        let ids = TermLibraryData.all.map(\.id)
        XCTAssertEqual(ids.count, Set(ids).count, "术语模板 ID 不应重复")
        for t in TermLibraryData.all {
            XCTAssertFalse(t.structure.isEmpty, "模板 \(t.id) 应有作答结构")
            XCTAssertFalse(t.terms.isEmpty, "模板 \(t.id) 应有术语")
        }
        // 第四批：术语条目扩到 40+
        let termCount = TermLibraryData.all.reduce(0) { $0 + $1.terms.count }
        XCTAssertGreaterThanOrEqual(termCount, 40, "术语条目应 ≥ 40，当前 \(termCount)")
    }

    func testTermLibraryFiltersCoverTemplates() {
        let allIds = Set(TermLibraryData.all.map(\.id))
        let filteredAllIds = Set(TermLibraryData.all.filter { TermLibraryFilter.all.matches($0) }.map(\.id))
        XCTAssertEqual(filteredAllIds, allIds, "术语模板「全部」筛选应覆盖所有模板")

        for filter in TermLibraryFilter.allCases where filter != .all {
            let ids = Set(TermLibraryData.all.filter { filter.matches($0) }.map(\.id))
            XCTAssertFalse(ids.isEmpty, "术语模板筛选 \(filter.rawValue) 不应为空")
        }

        let groupedIds = Set(TermLibraryFilter.allCases
            .filter { $0 != .all }
            .flatMap { filter in TermLibraryData.all.filter { filter.matches($0) }.map(\.id) })
        XCTAssertEqual(groupedIds, allIds, "术语模板分类筛选应覆盖全部模板")
    }

    /// 内容充实第四批：作文升格零件卡覆盖六大零件、量达标。
    func testUpgradeCardCoverage() {
        XCTAssertGreaterThanOrEqual(CompositionUpgradeData.all.count, 102,
                                    "升格卡应 ≥ 102，当前 \(CompositionUpgradeData.all.count)")
        let ids = CompositionUpgradeData.all.map(\.id)
        XCTAssertEqual(ids.count, Set(ids).count, "升格卡 ID 不应重复")
        for part in CompositionUpgradeData.parts {
            XCTAssertGreaterThanOrEqual(CompositionUpgradeData.cards(in: part).count, 5,
                                        "零件「\(part)」升格卡过少")
        }
        for c in CompositionUpgradeData.all {
            XCTAssertFalse(c.before.isEmpty, "升格卡 \(c.id) 缺平庸版")
            XCTAssertFalse(c.after.isEmpty, "升格卡 \(c.id) 缺升格版")
            XCTAssertFalse(c.why.isEmpty, "升格卡 \(c.id) 缺点评")
            XCTAssertFalse(c.pattern.isEmpty, "升格卡 \(c.id) 缺可套句式")
            XCTAssertNotEqual(c.before, c.after, "升格卡 \(c.id) 前后不应相同")
        }
    }

    func testUpgradeCardPartsCoverAllCards() {
        let allIds = Set(CompositionUpgradeData.all.map(\.id))
        let groupedCards = CompositionUpgradeData.parts.flatMap { CompositionUpgradeData.cards(in: $0) }
        let groupedIds = Set(groupedCards.map(\.id))
        XCTAssertEqual(groupedIds, allIds, "作文升格零件分组必须覆盖全部卡片")
        XCTAssertEqual(groupedCards.count, groupedIds.count, "作文升格卡不应被多个零件重复收录")
        XCTAssertEqual(Set(CompositionUpgradeData.all.map(\.part)), Set(CompositionUpgradeData.parts),
                       "升格卡 part 必须来自 CompositionUpgradeData.parts")
    }

    func testDictationIntegrity() {
        let ids = DictationData.all.map(\.id)
        XCTAssertEqual(ids.count, Set(ids).count, "默写条目 ID 不应重复")
        for d in DictationData.all {
            XCTAssertFalse(d.lines.isEmpty, "默写 \(d.id) 应有名句")
            XCTAssertFalse(d.source.isEmpty, "默写 \(d.id) 缺篇目出处")
            XCTAssertFalse(d.situation.isEmpty, "默写 \(d.id) 缺情境提示")
            // 易错字必须真的出现在名句里，避免标错
            let joined = d.lines.joined()
            for t in d.tricky {
                XCTAssertTrue(joined.contains(t), "默写 \(d.id) 易错字「\(t)」未出现在名句中")
            }
        }
    }

    /// 内容充实第一批：名篇默写须覆盖 64 篇必背（按篇目去重）。
    func testDictationCoverage() {
        let sources = Set(DictationData.all.map(\.source))
        XCTAssertGreaterThanOrEqual(sources.count, 60, "默写应覆盖必背篇目（目标 64 篇），当前 \(sources.count)")
    }

    /// 默写星图前台分组：高中/初中文言/初中诗词三组必须覆盖全量条目。
    func testDictationStarGroupsCoverAllEntries() {
        let allIds = Set(DictationData.all.map(\.id))
        let starAllIds = Set(DictationStarGroup.all.entries.map(\.id))
        XCTAssertEqual(starAllIds, allIds, "默写星图「全部」分组应等于 DictationData.all")

        let sectionGroups = DictationStarGroup.allCases.filter { $0 != .all }
        let groupedEntries = sectionGroups.flatMap(\.entries)
        let groupedIds = Set(groupedEntries.map(\.id))

        XCTAssertEqual(groupedIds, allIds, "默写星图三个分组必须覆盖全部默写条目")
        XCTAssertEqual(groupedEntries.count, groupedIds.count, "默写星图分组之间不应重复条目")
        for group in sectionGroups {
            XCTAssertFalse(group.entries.isEmpty, "默写星图分组 \(group.title) 不应为空")
        }
    }

    /// 内容充实第一批：字音字形成语题量达标（低门槛入口送分项）。
    func testCharBasicsCoverage() {
        let count = ProblemBank.all.filter { $0.topic == .charBasics }.count
        XCTAssertGreaterThanOrEqual(count, 30, "字音字形成语题应 ≥ 30，当前 \(count)")
        // 这些题都应挂在免费的字词根基节点
        for p in ProblemBank.all where p.topic == .charBasics {
            XCTAssertEqual(p.nodeId, "n_charbasics", "字词题 \(p.id) 应挂 n_charbasics 节点")
        }
    }

    /// 内容充实第二批：文言文 / 语用两大重点板块题量达标。
    func testClassicalLanguageCoverage() {
        let classical = ProblemBank.all.filter { $0.topic == .classical }.count
        let language = ProblemBank.all.filter { $0.topic == .language }.count
        XCTAssertGreaterThanOrEqual(classical, 60, "文言文题应 ≥ 60，当前 \(classical)")
        XCTAssertGreaterThanOrEqual(language, 60, "语言文字运用题应 ≥ 60，当前 \(language)")
    }

    /// 内容充实第三批：信息类 / 文学类阅读题量达标。
    func testReadingCoverage() {
        let info = ProblemBank.all.filter { $0.topic == .infoReading }.count
        let literary = ProblemBank.all.filter { $0.topic == .literaryReading }.count
        XCTAssertGreaterThanOrEqual(info, 40, "信息类阅读题应 ≥ 40，当前 \(info)")
        XCTAssertGreaterThanOrEqual(literary, 40, "文学类阅读题应 ≥ 40，当前 \(literary)")
    }

    /// 内容充实第五批：古诗鉴赏 / 全卷压轴题量达标。
    func testPoetryComprehensiveCoverage() {
        let poetry = ProblemBank.all.filter { $0.topic == .poetry }.count
        let comp = ProblemBank.all.filter { $0.topic == .comprehensive }.count
        XCTAssertGreaterThanOrEqual(poetry, 30, "古诗鉴赏题应 ≥ 30，当前 \(poetry)")
        XCTAssertGreaterThanOrEqual(comp, 15, "全卷压轴题应 ≥ 15，当前 \(comp)")
    }

    /// 内容充实第五批：文言实词库继续扩充（向 120 实词推进）。
    func testClassicalShiciCount() {
        let shici = ClassicalData.words.filter { $0.category == "实词" }.count
        XCTAssertGreaterThanOrEqual(shici, 60, "文言实词应 ≥ 60，当前 \(shici)")
    }

    /// 名篇默写：题型场(ProblemBank)与图鉴(DictationData)应一致覆盖 64 篇。
    /// 压轴难题是额外的同主题拓展题，不计入星图篇目对应关系。
    func testDictationBankMatchesStar() {
        let bank = ProblemBank.all.filter { $0.topic == .dictation && !$0.id.hasPrefix("hd_") }.count
        XCTAssertEqual(bank, DictationData.all.count, "题型场基础默写题数应与默写星图一致")
        XCTAssertGreaterThanOrEqual(bank, 64, "题型场默写题应覆盖 64 篇，当前 \(bank)")
    }

    /// 翻译/补写等主观题：采分点分值之和应等于 insight.fullScore（守门，防分值标错）。
    func testSubjectiveScoreSumPositive() {
        for p in ProblemBank.all where p.kind == .subjective {
            guard let ins = p.insight else { continue }
            let sum = ins.scoringPoints.reduce(0) { $0 + $1.points }
            XCTAssertEqual(sum, ins.fullScore, accuracy: 0.001, "题 \(p.id) 采分点分值之和与满分不一致")
            for sp in ins.scoringPoints {
                XCTAssertGreaterThan(sp.points, 0, "题 \(p.id) 采分点 \(sp.id) 分值应 > 0")
                XCTAssertFalse(sp.hint.isEmpty, "题 \(p.id) 采分点 \(sp.id) 缺自评说明")
            }
        }
    }

    func testCompositionIntegrity() {
        XCTAssertGreaterThanOrEqual(CompositionData.all.count, 36,
                                    "作文材料题应 ≥ 36，当前 \(CompositionData.all.count)")
        let ids = CompositionData.all.map(\.id)
        XCTAssertEqual(ids.count, Set(ids).count, "作文题 ID 不应重复")
        for p in CompositionData.all {
            XCTAssertFalse(p.interpretKeys.isEmpty, "作文 \(p.id) 应有审题要点")
            XCTAssertFalse(p.validAngles.isEmpty, "作文 \(p.id) 应有参考立意")
            XCTAssertFalse(p.offTopicRedlines.isEmpty, "作文 \(p.id) 应有跑题红线")
            XCTAssertFalse(p.models.isEmpty, "作文 \(p.id) 应有范文片段")
            XCTAssertEqual(p.rubric.reduce(0) { $0 + $1.maxScore }, 60, "作文量表合计应为 60 分")
        }
    }

    func testCompositionProblemCoverage() {
        let count = ProblemBank.all.filter { $0.topic == .composition }.count
        XCTAssertGreaterThanOrEqual(count, 18, "作文主线训练题应 ≥ 18，当前 \(count)")
    }

    func testCompositionAssemblyIntegrity() {
        XCTAssertGreaterThanOrEqual(CompositionAssemblyData.all.count, 9,
                                    "作文考场组装法应覆盖关系型、比喻型、热点、素材、结构、语言、自检、提纲、二改")
        let ids = CompositionAssemblyData.all.map(\.id)
        XCTAssertEqual(ids.count, Set(ids).count, "作文组装法 ID 不应重复")
        for card in CompositionAssemblyData.all {
            XCTAssertFalse(card.title.isEmpty, "作文组装法 \(card.id) 缺标题")
            XCTAssertFalse(card.examSignal.isEmpty, "作文组装法 \(card.id) 缺使用信号")
            XCTAssertGreaterThanOrEqual(card.steps.count, 4, "作文组装法 \(card.id) 步骤应 ≥ 4")
            XCTAssertGreaterThanOrEqual(card.sentenceFrames.count, 3, "作文组装法 \(card.id) 句式应 ≥ 3")
            XCTAssertGreaterThanOrEqual(card.commonPitfalls.count, 3, "作文组装法 \(card.id) 扣分坑应 ≥ 3")
            XCTAssertFalse(card.quickExample.isEmpty, "作文组装法 \(card.id) 缺快速示范")
        }
    }

    func testImageryIntegrity() {
        XCTAssertGreaterThanOrEqual(ImageryData.all.count, 12, "意象宇宙应有足量意象")
        let ids = ImageryData.all.map(\.id)
        XCTAssertEqual(ids.count, Set(ids).count, "意象 ID 不应重复")
        for im in ImageryData.all {
            XCTAssertFalse(im.meanings.isEmpty, "意象 \(im.id) 应有情感谱系")
            XCTAssertGreaterThanOrEqual(im.lines.count, 3, "意象 \(im.id) 至少 3 句名句")
            XCTAssertFalse(im.examNote.isEmpty, "意象 \(im.id) 应有考点说明")
            XCTAssertTrue((0...1).contains(im.x) && (0...1).contains(im.y), "意象 \(im.id) 坐标须归一化")
            for l in im.lines {
                XCTAssertFalse(l.source.isEmpty, "名句『\(l.line)』缺出处")
            }
        }
    }

    func testWordPolishIntegrity() {
        XCTAssertGreaterThanOrEqual(WordPolishData.all.count, 8, "炼字工坊应有足量题")
        let ids = WordPolishData.all.map(\.id)
        XCTAssertEqual(ids.count, Set(ids).count, "炼字 ID 不应重复")
        for c in WordPolishData.all {
            XCTAssertGreaterThanOrEqual(c.options.count, 2, "炼字 \(c.id) 至少 2 个候选")
            XCTAssertTrue(c.options.indices.contains(c.bestIndex), "炼字 \(c.id) bestIndex 越界")
            XCTAssertFalse(c.why.isEmpty, "炼字 \(c.id) 缺分析")
            XCTAssertFalse(c.source.isEmpty, "炼字 \(c.id) 缺出处")
        }
    }

    func testSceneStoryIntegrity() {
        XCTAssertGreaterThanOrEqual(SceneStoryData.all.count, 12, "诗境穿越应有 12+ 篇标杆篇目")
        let ids = SceneStoryData.all.map(\.id)
        XCTAssertEqual(ids.count, Set(ids).count, "诗境 ID 不应重复")
        for s in SceneStoryData.all {
            XCTAssertGreaterThanOrEqual(s.beats.count, 3, "诗境 \(s.id) 至少 3 段")
            XCTAssertFalse(s.theme.isEmpty, "诗境 \(s.id) 缺主旨")
            XCTAssertFalse(s.examHooks.isEmpty, "诗境 \(s.id) 缺钩回考点")
        }
    }

    func testFeihuaIntegrity() {
        XCTAssertGreaterThanOrEqual(FeihuaData.topics.count, 4, "飞花令应有足量令字")
        // 全库 ID 唯一
        let ids = FeihuaData.allLines.map(\.id)
        XCTAssertEqual(ids.count, Set(ids).count, "飞花令名句 ID 不应重复")
        for t in FeihuaData.topics {
            XCTAssertGreaterThanOrEqual(t.lines.count, 5, "令字「\(t.char)」名句过少")
            for l in t.lines {
                // 游戏正确性命门：每句必须真含令字
                XCTAssertTrue(l.line.contains(t.char), "「\(l.line)」不含令字「\(t.char)」")
                XCTAssertFalse(l.source.isEmpty, "名句『\(l.line)』缺出处")
            }
            // 每个令字都要有足够「不含此字」的句子可作干扰项（至少 3）
            let distractors = FeihuaData.allLines.filter { !$0.line.contains(t.char) }
            XCTAssertGreaterThanOrEqual(distractors.count, 3, "令字「\(t.char)」干扰项不足")
        }
    }

    func testRhetoricIntegrity() {
        XCTAssertGreaterThanOrEqual(RhetoricData.cards.count, 8, "修辞实验室应有足量魔法卡")
        // 全部变形 ID 唯一
        let spellIds = RhetoricData.cards.flatMap { $0.spells }.map(\.id)
        XCTAssertEqual(spellIds.count, Set(spellIds).count, "修辞变形 ID 不应重复")
        let cardIds = RhetoricData.cards.map(\.id)
        XCTAssertEqual(cardIds.count, Set(cardIds).count, "魔法卡 ID 不应重复")
        for c in RhetoricData.cards {
            XCTAssertFalse(c.plain.isEmpty, "卡 \(c.id) 缺朴素原意")
            XCTAssertGreaterThanOrEqual(c.spells.count, 2, "卡 \(c.id) 至少 2 种变形")
            for s in c.spells {
                XCTAssertFalse(s.device.isEmpty, "变形 \(s.id) 缺修辞名")
                XCTAssertFalse(s.sentence.isEmpty, "变形 \(s.id) 缺句子")
                XCTAssertFalse(s.effect.isEmpty, "变形 \(s.id) 缺效果说明")
            }
        }
        // 「猜修辞」需要至少 3 种不同手法才能凑出候选
        XCTAssertGreaterThanOrEqual(RhetoricData.allDevices.count, 3, "修辞手法种类过少,无法生成候选")
    }

    func testCreationSeedIntegrity() {
        XCTAssertGreaterThanOrEqual(CreationSeedData.all.count, 6, "创作种子应有足量卡片")
        let ids = CreationSeedData.all.map(\.id)
        XCTAssertEqual(ids.count, Set(ids).count, "创作种子 ID 不应重复")
        let kinds = Set(CreationSeedData.all.map(\.kind))
        XCTAssertTrue(kinds.isSuperset(of: ["仿写", "续写", "扩写"]), "应覆盖仿写/续写/扩写三类")
        for s in CreationSeedData.all {
            XCTAssertFalse(s.prompt.isEmpty, "种子 \(s.id) 缺任务说明")
            XCTAssertFalse(s.material.isEmpty, "种子 \(s.id) 缺材料")
            XCTAssertFalse(s.example.isEmpty, "种子 \(s.id) 缺范例")
            XCTAssertFalse(s.commentary.isEmpty, "种子 \(s.id) 缺点评")
            XCTAssertFalse(s.tips.isEmpty, "种子 \(s.id) 缺写前提示")
        }
    }

    func testClassicalIntegrity() {
        // 闪卡：ID 唯一，每字有义项、例句、出处
        let wordIds = ClassicalData.words.map(\.id)
        XCTAssertEqual(wordIds.count, Set(wordIds).count, "文言字 ID 不应重复")
        let senseIds = ClassicalData.words.flatMap { $0.senses }.map(\.id)
        XCTAssertEqual(senseIds.count, Set(senseIds).count, "义项 ID 不应重复")
        for w in ClassicalData.words {
            XCTAssertFalse(w.senses.isEmpty, "「\(w.word)」应有义项")
            XCTAssertFalse(w.examNote.isEmpty, "「\(w.word)」缺考点提示")
            for s in w.senses {
                XCTAssertFalse(s.meaning.isEmpty, "「\(w.word)」义项缺释义")
                XCTAssertFalse(s.example.isEmpty, "「\(w.word)」义项缺例句")
                XCTAssertFalse(s.source.isEmpty, "「\(w.word)」例句『\(s.example)』缺出处")
            }
        }
        // 高考 18 个文言虚词须齐备
        let xuci = Set(ClassicalData.words.filter { $0.category == "虚词" }.map(\.word))
        let need = ["而", "何", "乎", "乃", "其", "且", "若", "所", "为", "焉", "也", "以", "因", "于", "与", "则", "者", "之"]
        for c in need { XCTAssertTrue(xuci.contains(c), "缺少高考虚词「\(c)」") }

        // 对译句：ID 唯一，注释词块拼回原句，翻译与采分点齐备
        let sIds = ClassicalData.sentences.map(\.id)
        XCTAssertEqual(sIds.count, Set(sIds).count, "对译句 ID 不应重复")
        for st in ClassicalData.sentences {
            XCTAssertFalse(st.tokens.isEmpty, "对译句 \(st.id) 缺词块")
            XCTAssertTrue(st.tokens.contains { !$0.gloss.isEmpty }, "对译句 \(st.id) 应有可解谜的注释词块")
            XCTAssertFalse(st.translation.isEmpty, "对译句 \(st.id) 缺整句翻译")
            XCTAssertFalse(st.examPoint.isEmpty, "对译句 \(st.id) 缺采分点")
            let tokenIds = st.tokens.map(\.id)
            XCTAssertEqual(tokenIds.count, Set(tokenIds).count, "对译句 \(st.id) 词块 ID 不应重复")
        }

        // 文化常识：官职、科举、称谓、礼制等高频背景须有卡片支撑
        XCTAssertGreaterThanOrEqual(ClassicalData.cultureCards.count, 12, "文言文化常识卡应 ≥ 12")
        let cIds = ClassicalData.cultureCards.map(\.id)
        XCTAssertEqual(cIds.count, Set(cIds).count, "文化常识卡 ID 不应重复")
        for c in ClassicalData.cultureCards {
            XCTAssertFalse(c.title.isEmpty, "文化常识卡 \(c.id) 缺标题")
            XCTAssertFalse(c.category.isEmpty, "文化常识卡 \(c.id) 缺分类")
            XCTAssertFalse(c.summary.isEmpty, "文化常识卡 \(c.id) 缺摘要")
            XCTAssertFalse(c.examples.isEmpty, "文化常识卡 \(c.id) 缺常见信号")
            XCTAssertFalse(c.examNote.isEmpty, "文化常识卡 \(c.id) 缺考场提醒")
        }
    }

    func testCoupletIntegrity() {
        XCTAssertGreaterThanOrEqual(CoupletData.all.count, 8, "对对子应有足量对联")
        let ids = CoupletData.all.map(\.id)
        XCTAssertEqual(ids.count, Set(ids).count, "对联 ID 不应重复")
        for c in CoupletData.all {
            XCTAssertFalse(c.upper.isEmpty, "对联 \(c.id) 缺上联")
            XCTAssertFalse(c.lower.isEmpty, "对联 \(c.id) 缺下联")
            XCTAssertGreaterThanOrEqual(c.distractors.count, 2, "对联 \(c.id) 干扰项不足")
            XCTAssertFalse(c.distractors.contains(c.lower), "对联 \(c.id) 正确下联混进了干扰项")
            XCTAssertEqual(Set(c.distractors).count, c.distractors.count, "对联 \(c.id) 干扰项重复")
            XCTAssertFalse(c.note.isEmpty, "对联 \(c.id) 缺点评")
            XCTAssertFalse(c.source.isEmpty, "对联 \(c.id) 缺出处")
        }
    }

    func testIdiomIntegrity() {
        XCTAssertGreaterThanOrEqual(IdiomData.chains.count, 3, "成语接龙应有足量链")
        let ids = IdiomData.allIdioms.map(\.id)
        XCTAssertEqual(ids.count, Set(ids).count, "成语 ID 不应重复")
        for c in IdiomData.chains {
            XCTAssertGreaterThanOrEqual(c.idioms.count, 4, "链 \(c.id) 过短")
            for idi in c.idioms {
                XCTAssertEqual(idi.word.count, 4, "成语「\(idi.word)」应为四字")
                XCTAssertFalse(idi.meaning.isEmpty, "成语「\(idi.word)」缺释义")
            }
            // 接龙合法性命门：每环首字 == 前一环尾字
            for i in 1..<c.idioms.count {
                XCTAssertEqual(c.idioms[i].firstChar, c.idioms[i - 1].lastChar,
                               "链 \(c.id)：「\(c.idioms[i].word)」未接上「\(c.idioms[i-1].word)」")
            }
            // 每一步都要凑得出 3 个「首字不符」的干扰项
            for i in 1..<c.idioms.count {
                let need = c.idioms[i].firstChar
                let pool = IdiomData.allIdioms.filter { $0.firstChar != need }
                XCTAssertGreaterThanOrEqual(pool.count, 3, "链 \(c.id) 第 \(i) 步干扰项不足")
            }
        }
    }

    /// 良师益友 P1：原文定位训练数据完整、出处下标合法。
    func testEvidenceIntegrity() {
        XCTAssertGreaterThanOrEqual(EvidenceData.all.count, 20, "原文定位语段应 ≥ 20，当前 \(EvidenceData.all.count)")
        let infoCount = EvidenceData.all.filter { $0.category == "信息类" }.count
        let literaryCount = EvidenceData.all.filter { $0.category == "文学类" }.count
        XCTAssertGreaterThanOrEqual(infoCount, 10, "信息类原文定位语段应 ≥ 10，当前 \(infoCount)")
        XCTAssertGreaterThanOrEqual(literaryCount, 10, "文学类原文定位语段应 ≥ 10，当前 \(literaryCount)")
        let ids = EvidenceData.all.map(\.id)
        XCTAssertEqual(ids.count, Set(ids).count, "语段 ID 不应重复")
        for p in EvidenceData.all {
            XCTAssertFalse(p.sentences.isEmpty, "语段 \(p.id) 缺原文")
            XCTAssertFalse(p.question.isEmpty, "语段 \(p.id) 缺题目")
            XCTAssertFalse(p.evidence.isEmpty, "语段 \(p.id) 缺采分点")
            XCTAssertGreaterThan(p.fullScore, 0, "语段 \(p.id) 满分应 > 0")
            let epIds = p.evidence.map(\.id)
            XCTAssertEqual(epIds.count, Set(epIds).count, "语段 \(p.id) 采分点 ID 不应重复")
            for e in p.evidence {
                XCTAssertFalse(e.sourceIndices.isEmpty, "采分点 \(e.id) 缺出处")
                XCTAssertFalse(e.howToSay.isEmpty, "采分点 \(e.id) 缺「换说法」说明")
                for idx in e.sourceIndices {
                    XCTAssertTrue(p.sentences.indices.contains(idx),
                                  "采分点 \(e.id) 出处下标 \(idx) 越界（原文 \(p.sentences.count) 句）")
                }
            }
        }
    }

    /// 高考实战感：阅读不能只是一题一练，必须形成一文多问题组。
    func testReadingQuestionSetIntegrity() {
        XCTAssertEqual(ReadingQuestionSetData.all.count, EvidenceData.all.count,
                       "阅读题组应与原文定位材料一一对应")
        XCTAssertGreaterThanOrEqual(ReadingQuestionSetData.infoSets.count, 10,
                                    "信息类阅读题组应 ≥ 10")
        XCTAssertGreaterThanOrEqual(ReadingQuestionSetData.literarySets.count, 10,
                                    "文学类阅读题组应 ≥ 10")

        let ids = ReadingQuestionSetData.all.map(\.id)
        XCTAssertEqual(ids.count, Set(ids).count, "阅读题组 ID 不应重复")
        for set in ReadingQuestionSetData.all {
            XCTAssertGreaterThanOrEqual(set.questions.count, 4,
                                        "题组 \(set.id) 至少应有 4 问")
            XCTAssertFalse(set.sentences.isEmpty, "题组 \(set.id) 缺原文")
            XCTAssertGreaterThan(set.totalScore, 0, "题组 \(set.id) 总分应 > 0")
            let qids = set.questions.map(\.id)
            XCTAssertEqual(qids.count, Set(qids).count, "题组 \(set.id) 小题 ID 不应重复")
            for q in set.questions {
                XCTAssertFalse(q.prompt.isEmpty, "题组 \(set.id) 小题 \(q.id) 缺题干")
                XCTAssertFalse(q.referenceAnswer.isEmpty, "题组 \(set.id) 小题 \(q.id) 缺参考答案")
                XCTAssertGreaterThan(q.points, 0, "题组 \(set.id) 小题 \(q.id) 分值应 > 0")
                XCTAssertFalse(q.evidence.isEmpty, "题组 \(set.id) 小题 \(q.id) 缺采分点")
                let epIds = q.evidence.map(\.id)
                XCTAssertEqual(epIds.count, Set(epIds).count, "题组 \(set.id) 小题 \(q.id) 采分点 ID 重复")
                for e in q.evidence {
                    XCTAssertFalse(e.sourceIndices.isEmpty, "采分点 \(e.id) 缺出处")
                    XCTAssertFalse(e.howToSay.isEmpty, "采分点 \(e.id) 缺换说法说明")
                    for idx in e.sourceIndices {
                        XCTAssertTrue(set.sentences.indices.contains(idx),
                                      "题组 \(set.id) 采分点 \(e.id) 出处下标 \(idx) 越界")
                    }
                }
            }
        }
    }

    func testReadingCategoryFiltersCoverReadingMaterials() {
        let setIds = Set(ReadingQuestionSetData.all.map(\.id))
        let allSetIds = Set(ReadingQuestionSetData.all.filter { ReadingCategoryFilter.all.matches($0.category) }.map(\.id))
        let infoSetIds = Set(ReadingQuestionSetData.all.filter { ReadingCategoryFilter.info.matches($0.category) }.map(\.id))
        let literarySetIds = Set(ReadingQuestionSetData.all.filter { ReadingCategoryFilter.literary.matches($0.category) }.map(\.id))
        XCTAssertEqual(allSetIds, setIds, "阅读分类「全部」应覆盖全部题组")
        XCTAssertFalse(infoSetIds.isEmpty, "信息类题组筛选不应为空")
        XCTAssertFalse(literarySetIds.isEmpty, "文学类题组筛选不应为空")
        XCTAssertEqual(infoSetIds.union(literarySetIds), setIds, "信息类+文学类应覆盖全部题组")
        XCTAssertTrue(infoSetIds.isDisjoint(with: literarySetIds), "信息类和文学类题组不应重叠")

        let passageIds = Set(EvidenceData.all.map(\.id))
        let allPassageIds = Set(EvidenceData.all.filter { ReadingCategoryFilter.all.matches($0.category) }.map(\.id))
        let infoPassageIds = Set(EvidenceData.all.filter { ReadingCategoryFilter.info.matches($0.category) }.map(\.id))
        let literaryPassageIds = Set(EvidenceData.all.filter { ReadingCategoryFilter.literary.matches($0.category) }.map(\.id))
        XCTAssertEqual(allPassageIds, passageIds, "阅读分类「全部」应覆盖全部定位材料")
        XCTAssertEqual(infoPassageIds.union(literaryPassageIds), passageIds, "信息类+文学类应覆盖全部定位材料")
        XCTAssertTrue(infoPassageIds.isDisjoint(with: literaryPassageIds), "信息类和文学类定位材料不应重叠")
    }

    /// 良师益友 P7：作文精选素材 + 范文骨架完整。
    func testEssayMaterialIntegrity() {
        XCTAssertGreaterThanOrEqual(EssayMaterialData.figures.count, 24,
                                    "精选人物应 ≥ 24，当前 \(EssayMaterialData.figures.count)")
        let fids = EssayMaterialData.figures.map(\.id)
        XCTAssertEqual(fids.count, Set(fids).count, "人物 ID 不应重复")
        var facetIds: [String] = []
        for f in EssayMaterialData.figures {
            XCTAssertGreaterThanOrEqual(f.facets.count, 3, "人物「\(f.name)」侧面应 ≥ 3")
            for fa in f.facets {
                facetIds.append(fa.id)
                XCTAssertFalse(fa.story.isEmpty, "侧面 \(fa.id) 缺事例")
                XCTAssertFalse(fa.apply.isEmpty, "侧面 \(fa.id) 缺可论证话题")
            }
        }
        XCTAssertEqual(facetIds.count, Set(facetIds).count, "侧面 ID 不应重复")

        XCTAssertGreaterThanOrEqual(EssayMaterialData.skeletons.count, 24,
                                    "范文骨架应 ≥ 24，当前 \(EssayMaterialData.skeletons.count)")
        for s in EssayMaterialData.skeletons {
            XCTAssertFalse(s.thesis.isEmpty, "骨架 \(s.id) 缺中心论点")
            XCTAssertGreaterThanOrEqual(s.points.count, 3, "骨架 \(s.id) 分论点应 ≥ 3")
        }
    }

    func testEssayMaterialFiltersRichEnough() {
        let figureTags = EssayMaterialFilter.figureTags
        XCTAssertEqual(figureTags.first, EssayMaterialFilter.allTag, "人物素材筛选应先提供全部入口")
        XCTAssertEqual(figureTags.count, Set(figureTags).count, "人物素材筛选标签不应重复")
        XCTAssertGreaterThanOrEqual(figureTags.count, 20, "人物素材筛选标签应足够丰富")

        let facetTags = Set(EssayMaterialData.figures.flatMap { $0.facets.map(\.facet) })
        XCTAssertTrue(Set(figureTags).isSuperset(of: facetTags), "人物素材筛选标签应覆盖所有人物侧面")

        let skeletonTopics = EssayMaterialFilter.skeletonTopics
        XCTAssertEqual(skeletonTopics.first, EssayMaterialFilter.allTag, "骨架筛选应先提供全部入口")
        XCTAssertEqual(skeletonTopics.count, Set(skeletonTopics).count, "骨架话题筛选不应重复")
        XCTAssertEqual(Set(skeletonTopics.dropFirst()), Set(EssayMaterialData.skeletons.map(\.topic)),
                       "骨架话题筛选必须覆盖全部范文骨架")
    }

    func testLoreIntegrity() {
        XCTAssertFalse(LoreData.giants.isEmpty)
        let gids = LoreData.giants.map(\.id)
        XCTAssertEqual(gids.count, Set(gids).count, "巨人 ID 不应重复")

        XCTAssertGreaterThanOrEqual(LoreData.stories.count, 10,
                                    "诗心文胆档案馆应 ≥ 10 条，当前 \(LoreData.stories.count)")
        let sids = LoreData.stories.map(\.id)
        XCTAssertEqual(sids.count, Set(sids).count, "诗心文胆档案 ID 不应重复")
        for story in LoreData.stories {
            XCTAssertFalse(story.title.isEmpty, "档案 \(story.id) 缺标题")
            XCTAssertFalse(story.body.isEmpty, "档案 \(story.id) 缺故事正文")
            XCTAssertGreaterThanOrEqual(story.themes.count, 2, "档案 \(story.id) 至少应有 2 个迁移主题")
            XCTAssertFalse(story.examUse.isEmpty, "档案 \(story.id) 缺考场用法")
            XCTAssertFalse(story.examHook.isEmpty, "档案 \(story.id) 缺考点钩子")
        }
    }

    /// 压轴难题守门：数量达标、全部标注冲刺难度且已纳入题库。
    func testHardProblemBank() {
        XCTAssertEqual(ProblemBank.hard.count, 100,
                       "压轴难题应为 100 道，当前 \(ProblemBank.hard.count)")
        let ids = ProblemBank.hard.map(\.id)
        XCTAssertEqual(ids.count, Set(ids).count, "压轴难题 ID 不应重复")
        let allIds = Set(ProblemBank.all.map(\.id))
        for p in ProblemBank.hard {
            XCTAssertEqual(p.difficulty, .sprint, "难题 \(p.id) 应标注冲刺难度")
            XCTAssertNotNil(p.examType, "难题 \(p.id) 缺细粒度题型")
            XCTAssertTrue(allIds.contains(p.id), "难题 \(p.id) 未纳入题库总入口")
        }
    }

    func testFreeTierPolicy() {
        // 免费档常量须落在合法范围；改动数值要同步本测试。
        XCTAssertEqual(PurchaseManager.freeNodeCount, 4)
        XCTAssertEqual(PurchaseManager.freeCaseCount, 2)
        XCTAssertEqual(PurchaseManager.freeSceneCount, 4)
        XCTAssertEqual(PurchaseManager.freeClassicalSentenceCount, 6)
        XCTAssertEqual(PurchaseManager.freeReadingSetCount, 6)
        XCTAssertEqual(PurchaseManager.freeCompositionPromptCount, 6)

        XCTAssertLessThan(PurchaseManager.freeNodeCount, MainLineData.nodes.count, "免费档不能覆盖全部关卡")
        let bossCount = MainLineData.nodes.compactMap(\.bossCaseId).count
        XCTAssertLessThanOrEqual(PurchaseManager.freeCaseCount, bossCount)
        XCTAssertLessThan(PurchaseManager.freeSceneCount, SceneStoryData.all.count, "诗境免费档不能覆盖全部篇目")
        XCTAssertLessThan(PurchaseManager.freeClassicalSentenceCount, ClassicalData.sentences.count, "文言对译免费档不能覆盖全部句子")
        XCTAssertLessThan(PurchaseManager.freeReadingSetCount, ReadingQuestionSetData.all.count, "完整题组免费档不能覆盖全部材料")
        XCTAssertLessThan(PurchaseManager.freeCompositionPromptCount, CompositionData.all.count, "作文精讲免费档不能覆盖全部材料")
    }
}
