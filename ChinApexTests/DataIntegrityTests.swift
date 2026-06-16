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
    }

    func testDictationIntegrity() {
        let ids = DictationData.all.map(\.id)
        XCTAssertEqual(ids.count, Set(ids).count, "默写条目 ID 不应重复")
        for d in DictationData.all {
            XCTAssertFalse(d.lines.isEmpty, "默写 \(d.id) 应有名句")
        }
    }

    func testCompositionIntegrity() {
        let ids = CompositionData.all.map(\.id)
        XCTAssertEqual(ids.count, Set(ids).count, "作文题 ID 不应重复")
        for p in CompositionData.all {
            XCTAssertFalse(p.validAngles.isEmpty, "作文 \(p.id) 应有参考立意")
            XCTAssertEqual(p.rubric.reduce(0) { $0 + $1.maxScore }, 60, "作文量表合计应为 60 分")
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
        XCTAssertGreaterThanOrEqual(SceneStoryData.all.count, 3, "诗境穿越应有标杆篇目")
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

    func testLoreIntegrity() {
        XCTAssertFalse(LoreData.giants.isEmpty)
        let gids = LoreData.giants.map(\.id)
        XCTAssertEqual(gids.count, Set(gids).count, "巨人 ID 不应重复")
    }

    func testFreeTierPolicy() {
        // 免费档常量须落在合法范围；改动数值要同步本测试。
        XCTAssertEqual(PurchaseManager.freeNodeCount, 4)
        XCTAssertLessThan(PurchaseManager.freeNodeCount, MainLineData.nodes.count, "免费档不能覆盖全部关卡")
        let bossCount = MainLineData.nodes.compactMap(\.bossCaseId).count
        XCTAssertLessThanOrEqual(PurchaseManager.freeCaseCount, bossCount)
    }
}
