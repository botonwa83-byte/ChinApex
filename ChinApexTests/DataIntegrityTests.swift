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
