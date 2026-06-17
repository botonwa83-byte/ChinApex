import Foundation

// MARK: - 原文定位训练数据（良师益友·P1）
// 让学生在原文里划出答案出处，再看「原文如何换说法变成采分点」。
// 诚信红线：阅读语段均为本项目原创说明/记叙文字，不臆造「某年某卷」出处。

enum EvidenceData {
    static let all: [ReadingPassage] = [

        ReadingPassage(
            id: "ev_read", title: "数字阅读", category: "信息类",
            sentences: [
                "近年来，数字阅读的用户规模持续扩大。",
                "电子书、有声书、网络文学等形式日益丰富，满足了不同人群的需求。",
                "借助手机和平板，人们得以利用通勤、排队等碎片化时间随时随地阅读。",
                "然而，屏幕的即时性也容易使注意力分散，深度阅读受到一定冲击。",
                "有调查显示，长时间的浅层浏览会削弱读者的专注力与思考的连贯性。",
                "与此同时，数字技术也推动着出版与传播形态的深刻变革。"
            ],
            question: "请概括数字阅读对传统阅读方式的影响。（6 分）",
            referenceAnswer: "①拓宽阅读渠道、便于利用碎片化时间；②冲击深度阅读、削弱专注力；③推动出版与传播形态的变革。",
            evidence: [
                EvidencePoint(id: "ev_read_1", gist: "拓宽渠道、便于利用碎片时间（好处）",
                              sourceIndices: [2], points: 2,
                              howToSay: "原文「利用……碎片化时间随时随地阅读」→ 答「更便捷、能利用碎片时间」。"),
                EvidencePoint(id: "ev_read_2", gist: "冲击深度阅读、削弱专注（弊端）",
                              sourceIndices: [3, 4], points: 2,
                              howToSay: "原文「深度阅读受到一定冲击」「削弱……专注力」→ 答「深度阅读受冲击、专注力下降」。"),
                EvidencePoint(id: "ev_read_3", gist: "推动出版与传播形态变革",
                              sourceIndices: [5], points: 2,
                              howToSay: "原文「推动……出版与传播形态的深刻变革」→ 直接概括。")
            ]),

        ReadingPassage(
            id: "ev_feiyi", title: "非物质文化遗产", category: "信息类",
            sentences: [
                "非物质文化遗产是一个民族世代相传的活态文化。",
                "它承载着独特的历史记忆与情感认同，是文化多样性的重要体现。",
                "近年来，部分非遗项目因传承人老龄化、年轻人参与不足而面临失传风险。",
                "为此，各地通过进校园、做文创、借短视频传播等方式，让非遗「活」在当下。",
                "实践表明，唯有融入现代生活，古老技艺才能获得持续的生命力。"
            ],
            question: "请概括非物质文化遗产保护面临的问题及应对之策。（4 分）",
            referenceAnswer: "问题：①传承人老龄化、年轻人参与不足，面临失传；对策：②通过进校园、文创、短视频等方式融入现代生活。",
            evidence: [
                EvidencePoint(id: "ev_feiyi_1", gist: "问题：传承断层、面临失传",
                              sourceIndices: [2], points: 2,
                              howToSay: "原文「传承人老龄化、年轻人参与不足而面临失传」→ 概括为「传承断层」。"),
                EvidencePoint(id: "ev_feiyi_2", gist: "对策：多渠道融入现代生活",
                              sourceIndices: [3, 4], points: 2,
                              howToSay: "原文「进校园、做文创、借短视频」「融入现代生活」→ 概括为应对之策。")
            ]),

        ReadingPassage(
            id: "ev_ai", title: "人工智能与医疗", category: "信息类",
            sentences: [
                "人工智能正越来越多地走进医疗领域。",
                "它能够快速分析海量影像与病例，辅助医生进行诊断，提高效率与准确率。",
                "在一些基层医院，AI 辅助系统帮助经验不足的医生减少了漏诊。",
                "不过，疾病的复杂性决定了诊断不仅仅是数据运算。",
                "医生的临床经验、对病人的人文关怀，是目前技术难以替代的。",
                "因此，人工智能更适合作为医生的助手，而非取代者。"
            ],
            question: "请概括人工智能在医疗领域的作用与局限。（4 分）",
            referenceAnswer: "作用：①辅助诊断、提高效率与准确率、减少漏诊；局限：②难以替代医生的临床经验与人文关怀。",
            evidence: [
                EvidencePoint(id: "ev_ai_1", gist: "作用：辅助诊断、提效、减少漏诊",
                              sourceIndices: [1, 2], points: 2,
                              howToSay: "原文「辅助医生……提高效率与准确率」「减少了漏诊」→ 概括作用。"),
                EvidencePoint(id: "ev_ai_2", gist: "局限：不可替代医生经验与人文关怀",
                              sourceIndices: [4, 5], points: 2,
                              howToSay: "原文「临床经验、人文关怀……难以替代」「而非取代者」→ 概括局限。")
            ]),

        ReadingPassage(
            id: "ev_laozhang", title: "山坳里的老师", category: "文学类",
            sentences: [
                "山坳里的小学只有一间教室，老张在这里一守就是三十年。",
                "粉笔灰染白了他的两鬓，他却笑说这是「最干净的白发」。",
                "镇上几次要调他去条件更好的中心校，他都摆摆手留了下来。",
                "「娃们离不开我。」他说这话时，眼睛望着窗外那片操场。",
                "冬天教室漏风，他用旧报纸一遍遍糊住窗缝，再把最暖的座位让给学生。"
            ],
            question: "结合文本，简要分析「老张」的人物形象。（6 分）",
            referenceAnswer: "①身份：坚守乡村小学三十年的老教师；②敬业奉献：多次拒绝调往条件更好的学校、糊窗护生；③朴实爱生：把最暖的座位让给学生、惦记孩子。",
            evidence: [
                EvidencePoint(id: "ev_lz_1", gist: "身份：乡村老教师（坚守者）",
                              sourceIndices: [0], points: 2,
                              howToSay: "原文「在这里一守就是三十年」→ 概括身份「坚守乡村的老教师」。"),
                EvidencePoint(id: "ev_lz_2", gist: "敬业奉献 + 依据（拒调动 / 糊窗）",
                              sourceIndices: [2, 4], points: 2,
                              howToSay: "原文「几次要调他……都留了下来」「用旧报纸糊住窗缝」→ 概括「敬业奉献」并引依据。"),
                EvidencePoint(id: "ev_lz_3", gist: "朴实爱生 + 依据（让暖座 / 惦记娃）",
                              sourceIndices: [3, 4], points: 2,
                              howToSay: "原文「娃们离不开我」「把最暖的座位让给学生」→ 概括「朴实爱生」并引依据。")
            ]),

        ReadingPassage(
            id: "ev_xiuxie", title: "巷口的修鞋摊", category: "文学类",
            sentences: [
                "巷口的修鞋摊摆了二十年，王师傅的手艺远近闻名。",
                "他收费总比别处便宜，碰上老人和学生，常常摆手不收钱。",
                "一双开胶的旧鞋，他能补得严丝合缝，针脚密得像一行小字。",
                "有人劝他涨价，他只是憨憨地笑：「手艺人，凭良心。」",
                "雨天没生意，他就把摊前的青石板扫得干干净净，等着熟客来。"
            ],
            question: "结合文本，简要分析「王师傅」的人物形象。（6 分）",
            referenceAnswer: "①身份：巷口手艺精湛的老修鞋匠；②诚信本分：收费公道、凭良心不涨价；③热心善良：常为老人、学生免费修补。",
            evidence: [
                EvidencePoint(id: "ev_xx_1", gist: "身份：手艺精湛的老修鞋匠",
                              sourceIndices: [0, 2], points: 2,
                              howToSay: "原文「手艺远近闻名」「补得严丝合缝」→ 概括身份与手艺。"),
                EvidencePoint(id: "ev_xx_2", gist: "诚信本分 + 依据（凭良心不涨价）",
                              sourceIndices: [3], points: 2,
                              howToSay: "原文「手艺人，凭良心」「劝他涨价」却不为所动 → 概括「诚信本分」。"),
                EvidencePoint(id: "ev_xx_3", gist: "热心善良 + 依据（免费修补）",
                              sourceIndices: [1], points: 2,
                              howToSay: "原文「碰上老人和学生，常常摆手不收钱」→ 概括「热心善良」并引依据。")
            ]),

        ReadingPassage(
            id: "ev_chaguan", title: "老茶馆", category: "文学类",
            sentences: [
                "巷子深处的老茶馆，木桌被岁月磨得发亮。",
                "盖碗轻响，茶香里飘着说书人苍老的嗓音。",
                "小时候，我总爱挤在人群里，听到深夜也不肯走。",
                "如今茶馆还在，说书人却换了一代又一代。",
                "我端起一碗茶，恍惚又回到了那个趴在桌角的午后。"
            ],
            question: "结合全文，分析作者借「老茶馆」抒发的情感。（4 分）",
            referenceAnswer: "①借老茶馆的旧物与说书声（借物 / 借景抒情）；②勾连童年的记忆；③抒发对旧日时光与故园人情的深切怀恋。",
            evidence: [
                EvidencePoint(id: "ev_cg_1", gist: "借物抒情（茶馆旧物 / 说书声）+ 童年记忆",
                              sourceIndices: [0, 1, 2], points: 2,
                              howToSay: "原文「木桌……磨得发亮」「说书人……嗓音」「小时候……不肯走」→ 借物抒情、勾连童年。"),
                EvidencePoint(id: "ev_cg_2", gist: "对旧日时光与人情的怀恋",
                              sourceIndices: [3, 4], points: 2,
                              howToSay: "原文「换了一代又一代」「恍惚又回到……午后」→ 体会时光流逝中的深切怀恋。")
            ])
        ,

        ReadingPassage(
            id: "ev_museum", title: "博物馆热", category: "信息类",
            sentences: [
                "近年来，越来越多年轻人把博物馆列入周末出行清单。",
                "展览不再只是文物陈列，还通过数字影像、互动装置和沉浸式讲解增强体验。",
                "这种变化降低了理解门槛，使观众更容易与历史发生连接。",
                "但也有展览过度追求打卡效果，文物本身反而退到背景之中。",
                "博物馆的价值，终究在于让公众理解历史、尊重文明，而不是制造短暂流量。",
                "因此，提升展览叙事质量，比单纯追求热闹更为关键。"
            ],
            question: "请概括博物馆热带来的积极变化及需要警惕的问题。（6 分）",
            referenceAnswer: "①年轻人参与度提高，博物馆更贴近日常；②数字互动降低理解门槛，增强历史连接；③要警惕过度打卡化、流量化，削弱文物与历史理解。",
            evidence: [
                EvidencePoint(id: "ev_museum_1", gist: "年轻人参与度提高",
                              sourceIndices: [0], points: 2,
                              howToSay: "原文「越来越多年轻人……周末出行清单」→ 概括为青年参与和日常化。"),
                EvidencePoint(id: "ev_museum_2", gist: "数字互动降低门槛、增强连接",
                              sourceIndices: [1, 2], points: 2,
                              howToSay: "原文「互动装置」「降低理解门槛」「与历史发生连接」→ 提炼积极变化。"),
                EvidencePoint(id: "ev_museum_3", gist: "警惕打卡化和流量化",
                              sourceIndices: [3, 4, 5], points: 2,
                              howToSay: "原文「追求打卡效果」「不是制造短暂流量」→ 概括为流量化遮蔽文化价值。")
            ]),

        ReadingPassage(
            id: "ev_lowcarbon", title: "低碳生活", category: "信息类",
            sentences: [
                "低碳生活并不只是少数环保人士的选择，而正在成为普通人的日常行动。",
                "随手关灯、绿色出行、减少一次性用品使用，都是降低碳排放的具体方式。",
                "个人行动看似微小，但当它成为群体习惯，就能产生可观的减排效果。",
                "当然，仅靠个人自觉还不够，公共交通、回收体系和绿色产品供给也需要同步完善。",
                "低碳转型需要个人、企业和公共管理共同参与。",
                "只有把低碳变成便利、可持续的生活方式，环保才不会停留在口号。"
            ],
            question: "低碳生活为什么既需要个人行动，也需要系统支持？（6 分）",
            referenceAnswer: "①个人可通过日常小事减少碳排放；②群体习惯能形成可观效果；③公共交通、回收体系、绿色供给等系统支持能让低碳更便利可持续。",
            evidence: [
                EvidencePoint(id: "ev_lowcarbon_1", gist: "个人日常行动能减排",
                              sourceIndices: [1], points: 2,
                              howToSay: "原文列举关灯、绿色出行等 → 概括为个人行为可降低碳排放。"),
                EvidencePoint(id: "ev_lowcarbon_2", gist: "群体习惯放大效果",
                              sourceIndices: [2], points: 2,
                              howToSay: "原文「看似微小」「群体习惯」「可观效果」→ 概括小行动汇聚大影响。"),
                EvidencePoint(id: "ev_lowcarbon_3", gist: "系统支持让低碳可持续",
                              sourceIndices: [3, 4, 5], points: 2,
                              howToSay: "原文公共交通、回收体系、绿色供给 → 概括为制度与设施保障。")
            ]),

        ReadingPassage(
            id: "ev_rural_library", title: "乡村书屋", category: "信息类",
            sentences: [
                "一些乡村书屋曾经建成后少人问津，书架落灰。",
                "问题不只在于缺书，也在于书目与村民需求脱节、开放时间不稳定。",
                "近年有地方引入志愿者和乡贤力量，定期举办亲子阅读、农技讲座和老人读报活动。",
                "书屋由此不再只是放书的房间，而成为交流信息、凝聚乡情的公共空间。",
                "要让乡村书屋真正发挥作用，关键在于持续运营和精准服务。",
                "只有贴近乡村生活，文化设施才能从建起来走向用起来。"
            ],
            question: "乡村书屋如何从『建起来』走向『用起来』？（6 分）",
            referenceAnswer: "①解决书目脱节、开放不稳定等运营问题；②引入志愿者和乡贤，开展贴近需求的活动；③让书屋成为信息交流和乡情凝聚的公共空间。",
            evidence: [
                EvidencePoint(id: "ev_rural_library_1", gist: "找准运营问题",
                              sourceIndices: [0, 1], points: 2,
                              howToSay: "原文「少人问津」「需求脱节」「开放时间不稳定」→ 概括为运营与供需问题。"),
                EvidencePoint(id: "ev_rural_library_2", gist: "组织贴近需求的活动",
                              sourceIndices: [2], points: 2,
                              howToSay: "原文列举亲子阅读、农技讲座等 → 答活动要贴近不同群体需求。"),
                EvidencePoint(id: "ev_rural_library_3", gist: "转化为公共空间",
                              sourceIndices: [3, 4, 5], points: 2,
                              howToSay: "原文「公共空间」「持续运营和精准服务」→ 概括书屋功能升级。")
            ]),

        ReadingPassage(
            id: "ev_sports_health", title: "校园体育", category: "信息类",
            sentences: [
                "校园体育的意义，不能只用考试分数来衡量。",
                "规律运动能够增强体质，改善睡眠，也有助于缓解学习压力。",
                "在团队项目中，学生还会学习规则意识、合作精神和承受失败的能力。",
                "现实中，一些学校仍把体育课让位给文化课，学生运动时间被压缩。",
                "如果体育只在考试前突击训练，就难以真正形成健康习惯。",
                "让运动成为校园生活的一部分，才是体育教育的长远价值。"
            ],
            question: "为什么说校园体育不能只用考试分数衡量？（6 分）",
            referenceAnswer: "①体育有增强体质、改善睡眠、缓解压力的健康价值；②团队项目能培养规则、合作和抗挫能力；③体育教育的长远价值在于形成健康习惯。",
            evidence: [
                EvidencePoint(id: "ev_sports_1", gist: "身体与心理健康价值",
                              sourceIndices: [1], points: 2,
                              howToSay: "原文「增强体质」「改善睡眠」「缓解学习压力」→ 概括健康价值。"),
                EvidencePoint(id: "ev_sports_2", gist: "规则合作抗挫能力",
                              sourceIndices: [2], points: 2,
                              howToSay: "原文团队项目中的三项能力 → 直接转为采分点。"),
                EvidencePoint(id: "ev_sports_3", gist: "形成长期健康习惯",
                              sourceIndices: [4, 5], points: 2,
                              howToSay: "原文「突击训练」无效、「成为校园生活的一部分」→ 概括长远价值。")
            ]),

        ReadingPassage(
            id: "ev_old_community", title: "老旧小区改造", category: "信息类",
            sentences: [
                "老旧小区改造不仅是粉刷墙面、铺平道路。",
                "对居民来说，加装电梯、完善排水、增加照明，直接关系日常生活质量。",
                "与此同时，社区里的老树、石凳和邻里交往空间，也承载着共同记忆。",
                "如果改造只追求整齐划一，可能会抹去原有的生活温度。",
                "好的改造应在改善功能的同时，保留居民熟悉的空间记忆。",
                "它考验的不只是施工能力，也考验公共协商与细致治理。"
            ],
            question: "老旧小区改造应处理好哪些关系？（6 分）",
            referenceAnswer: "①处理好硬件改善与生活质量提升的关系；②处理好更新与保留社区记忆的关系；③处理好施工改造与公共协商、细致治理的关系。",
            evidence: [
                EvidencePoint(id: "ev_old_1", gist: "硬件改善服务生活质量",
                              sourceIndices: [0, 1], points: 2,
                              howToSay: "原文说不只是粉刷，并列举电梯排水照明 → 概括功能改善。"),
                EvidencePoint(id: "ev_old_2", gist: "更新中保留空间记忆",
                              sourceIndices: [2, 3, 4], points: 2,
                              howToSay: "原文「共同记忆」「生活温度」「保留……空间记忆」→ 概括更新与记忆关系。"),
                EvidencePoint(id: "ev_old_3", gist: "重视协商与治理",
                              sourceIndices: [5], points: 2,
                              howToSay: "原文「公共协商与细致治理」→ 直接作为治理层面答案。")
            ]),

        ReadingPassage(
            id: "ev_algorithm", title: "算法推荐", category: "信息类",
            sentences: [
                "算法推荐会根据用户的点击、停留和收藏记录推送内容。",
                "它提高了信息获取效率，也让用户更容易看到自己感兴趣的内容。",
                "但长期被相似内容包围，人的视野可能被悄悄收窄。",
                "一些平台为了延长使用时长，还会不断推送情绪强烈或刺激性内容。",
                "面对算法，用户需要保持主动搜索和交叉验证的习惯。",
                "平台也应提升透明度，给用户更多选择和退出的权利。"
            ],
            question: "算法推荐有哪些利弊？应如何应对？（6 分）",
            referenceAnswer: "利：提高信息获取效率、匹配兴趣；弊：可能收窄视野、强化刺激性内容；应对：用户主动搜索交叉验证，平台提高透明度并提供选择权。",
            evidence: [
                EvidencePoint(id: "ev_algorithm_1", gist: "效率和兴趣匹配",
                              sourceIndices: [0, 1], points: 2,
                              howToSay: "原文机制与好处 → 概括为个性化推送提高效率。"),
                EvidencePoint(id: "ev_algorithm_2", gist: "信息茧房与刺激推送",
                              sourceIndices: [2, 3], points: 2,
                              howToSay: "原文「视野收窄」「刺激性内容」→ 概括弊端。"),
                EvidencePoint(id: "ev_algorithm_3", gist: "用户与平台双向应对",
                              sourceIndices: [4, 5], points: 2,
                              howToSay: "原文分别写用户习惯和平台责任 → 答案要分两方。")
            ]),

        ReadingPassage(
            id: "ev_intangible_school", title: "非遗进校园", category: "信息类",
            sentences: [
                "非遗进校园不是把一项技艺搬进课堂就算完成。",
                "如果学生只是看一次表演、拍几张照片，兴趣很快会消散。",
                "更有效的方式，是让学生了解技艺背后的历史、地域生活和审美经验。",
                "通过长期社团、项目化学习和与传承人合作，学生才能在体验中理解其价值。",
                "同时，校园也可以为非遗提供新的表达场景和年轻受众。",
                "这种双向互动，能让传统文化获得持续的生命力。"
            ],
            question: "非遗进校园怎样才能避免流于形式？（6 分）",
            referenceAnswer: "①不能停留在一次性表演和拍照；②要讲清技艺背后的历史、生活和审美；③通过长期社团、项目学习、传承人合作形成体验，并实现校园与非遗双向互动。",
            evidence: [
                EvidencePoint(id: "ev_intangible_1", gist: "避免一次性展示",
                              sourceIndices: [0, 1], points: 2,
                              howToSay: "原文否定「搬进课堂」「看一次表演」→ 概括形式化问题。"),
                EvidencePoint(id: "ev_intangible_2", gist: "理解文化内涵",
                              sourceIndices: [2], points: 2,
                              howToSay: "原文历史、地域生活、审美经验 → 概括为理解内涵。"),
                EvidencePoint(id: "ev_intangible_3", gist: "长期体验和双向互动",
                              sourceIndices: [3, 4, 5], points: 2,
                              howToSay: "原文长期社团、项目学习、合作及双向互动 → 概括有效路径。")
            ]),

        ReadingPassage(
            id: "ev_science_popular", title: "科普短视频", category: "信息类",
            sentences: [
                "科普短视频用简洁画面和生活化语言解释科学知识，吸引了大量年轻观众。",
                "它能把复杂概念拆解成容易理解的片段，激发公众探索兴趣。",
                "但短视频时长有限，容易省略条件、过程和不确定性。",
                "如果创作者过度追求戏剧效果，科学结论就可能被夸张甚至误读。",
                "优质科普既要通俗，也要准确；既要有趣，也要尊重科学边界。",
                "观众也应保持追问意识，必要时回到权威资料进一步核实。"
            ],
            question: "科普短视频应如何兼顾传播效果与科学准确？（6 分）",
            referenceAnswer: "①用简洁画面和生活化语言降低理解门槛、激发兴趣；②避免省略关键条件、夸张误读科学结论；③做到通俗有趣且准确，观众保持追问并核实权威资料。",
            evidence: [
                EvidencePoint(id: "ev_science_1", gist: "降低门槛、激发兴趣",
                              sourceIndices: [0, 1], points: 2,
                              howToSay: "原文「生活化语言」「拆解」「激发兴趣」→ 概括传播优势。"),
                EvidencePoint(id: "ev_science_2", gist: "避免简化和夸张造成误读",
                              sourceIndices: [2, 3], points: 2,
                              howToSay: "原文「省略条件」「夸张甚至误读」→ 概括准确性风险。"),
                EvidencePoint(id: "ev_science_3", gist: "通俗有趣与准确核实并重",
                              sourceIndices: [4, 5], points: 2,
                              howToSay: "原文对创作者和观众分别提出要求 → 答案要双向概括。")
            ]),

        ReadingPassage(
            id: "ev_rain_lane", title: "雨巷里的伞匠", category: "文学类",
            sentences: [
                "小城的雨来得细密，巷口那间伞铺却总是亮着一盏黄灯。",
                "陈师傅修伞时很少说话，只把断骨一根根扶正，像给旧日子接上筋脉。",
                "年轻人嫌油纸伞笨重，他也不恼，仍慢慢刷桐油、绷伞面。",
                "有游客来拍照，他会提醒他们别只看花纹，也摸摸伞骨的韧劲。",
                "他说，一把伞能撑多久，靠的不是颜色，是里面那副骨架。",
                "雨停后，巷子里留下淡淡桐油味，像一段不肯散去的旧时光。"
            ],
            question: "文中的『伞』有何象征意义？请结合文本分析。（6 分）",
            referenceAnswer: "①象征传统手艺与旧时光；②伞骨象征内在韧性和品质；③借伞表达对传统技艺被看见、被理解的期待。",
            evidence: [
                EvidencePoint(id: "ev_rain_lane_1", gist: "传统手艺与旧时光",
                              sourceIndices: [1, 2, 5], points: 2,
                              howToSay: "修伞、油纸伞、桐油味和旧时光 → 概括传统手艺意蕴。"),
                EvidencePoint(id: "ev_rain_lane_2", gist: "伞骨象征内在韧性",
                              sourceIndices: [3, 4], points: 2,
                              howToSay: "原文提醒看伞骨、说靠骨架 → 从物的骨架转为人的品质。"),
                EvidencePoint(id: "ev_rain_lane_3", gist: "期待理解传统内在价值",
                              sourceIndices: [3, 4, 5], points: 2,
                              howToSay: "游客只拍花纹与师傅提醒形成对比 → 答出不只看外表，更理解内核。")
            ]),

        ReadingPassage(
            id: "ev_grandma_bridge", title: "外婆的桥", category: "文学类",
            sentences: [
                "村口那座石桥很窄，外婆年轻时挑着菜担从桥上走过无数次。",
                "我小时候怕水，她总牵着我的手，一步一步数着桥上的石缝。",
                "后来新桥修起来，汽车可以直接开到村里，旧桥渐渐少有人走。",
                "外婆却仍爱坐在旧桥头，说那里能听见水声，也能看见从前的路。",
                "她去世后，我再次走上旧桥，才发现那些石缝里藏着她一生的脚印。",
                "水还在桥下流，像替我轻轻翻动一页旧相册。"
            ],
            question: "文章借『旧桥』表达了哪些情感？（6 分）",
            referenceAnswer: "①表达对外婆的怀念；②表达对童年与乡村旧日生活的追忆；③在新旧变化中流露对时间流逝的感伤。",
            evidence: [
                EvidencePoint(id: "ev_bridge_1", gist: "怀念外婆",
                              sourceIndices: [1, 4], points: 2,
                              howToSay: "牵手过桥与去世后重走旧桥 → 概括为对外婆的思念。"),
                EvidencePoint(id: "ev_bridge_2", gist: "追忆童年和乡村生活",
                              sourceIndices: [0, 1, 3], points: 2,
                              howToSay: "菜担、数石缝、从前的路 → 勾连童年和乡村旧生活。"),
                EvidencePoint(id: "ev_bridge_3", gist: "感伤时间流逝与新旧变迁",
                              sourceIndices: [2, 5], points: 2,
                              howToSay: "新桥取代旧桥，水像旧相册 → 概括变迁中的感伤。")
            ]),

        ReadingPassage(
            id: "ev_night_bus", title: "夜班车", category: "文学类",
            sentences: [
                "末班车驶过城市边缘时，车厢里只剩几个人。",
                "司机老赵每到医院站，总会把车停得离台阶近一些。",
                "他说夜里出来的人，多半心里有急事，能少走一步就少走一步。",
                "有一次大雨，他等一位护士跑上车，才轻轻关门。",
                "车灯照着湿漉漉的路，也照着乘客疲惫却放松下来的脸。",
                "这辆车像城市深夜里一只慢慢移动的暖炉。"
            ],
            question: "请分析老赵的人物形象。（6 分）",
            referenceAnswer: "①老赵是夜班公交司机；②他细心体贴，停车靠近台阶、雨夜等待护士；③他富有同理心和责任感，理解夜归人的急难，给城市带来温暖。",
            evidence: [
                EvidencePoint(id: "ev_bus_1", gist: "身份：夜班公交司机",
                              sourceIndices: [0, 1], points: 2,
                              howToSay: "末班车、司机老赵 → 概括身份。"),
                EvidencePoint(id: "ev_bus_2", gist: "细心体贴",
                              sourceIndices: [1, 3], points: 2,
                              howToSay: "靠近台阶、雨夜等护士 → 概括具体行为体现体贴。"),
                EvidencePoint(id: "ev_bus_3", gist: "同理心和责任感",
                              sourceIndices: [2, 4, 5], points: 2,
                              howToSay: "理解夜里急事和暖炉比喻 → 上升为同理心、温暖城市。")
            ]),

        ReadingPassage(
            id: "ev_old_tree", title: "院中的老槐树", category: "文学类",
            sentences: [
                "院中的老槐树比屋檐还高，夏天把半个院子都盖进阴凉里。",
                "父亲常在树下修农具，木屑落在脚边，像细碎的日光。",
                "我离家读书那年，父亲把行李放在树下，反复叮嘱我别怕远路。",
                "后来院墙翻新，母亲说树根碍事，有人建议砍掉它。",
                "父亲沉默很久，只说：树在，家就有个记号。",
                "多年后我归来，老槐树仍在风里摇叶，像替父亲向我招手。"
            ],
            question: "老槐树在文中有什么作用？（6 分）",
            referenceAnswer: "①作为线索串联家庭生活和离家归来；②承载父亲形象与亲情记忆；③象征家园记号，表达对家与亲人的眷恋。",
            evidence: [
                EvidencePoint(id: "ev_tree_1", gist: "线索作用",
                              sourceIndices: [0, 2, 5], points: 2,
                              howToSay: "开头、离家、归来都写老槐树 → 概括为贯穿全文的线索。"),
                EvidencePoint(id: "ev_tree_2", gist: "承载父亲和亲情记忆",
                              sourceIndices: [1, 2, 4], points: 2,
                              howToSay: "父亲修农具、送行、说树是记号 → 概括亲情承载。"),
                EvidencePoint(id: "ev_tree_3", gist: "象征家园与眷恋",
                              sourceIndices: [4, 5], points: 2,
                              howToSay: "原文「家就有个记号」「像替父亲招手」→ 上升为家园象征。")
            ]),

        ReadingPassage(
            id: "ev_porcelain", title: "补瓷人", category: "文学类",
            sentences: [
                "老街尽头有个补瓷摊，摊主把碎裂的碗盏一件件摆在白布上。",
                "他不急着动手，总先顺着裂纹看半晌，像在听瓷器说话。",
                "细小的铜钉嵌进去后，裂缝仍在，却不再轻易散开。",
                "有人嫌补过的碗不完美，他笑着说：能继续盛水，就还有用处。",
                "夕阳落下时，那些修补过的纹路泛着微光。",
                "我忽然觉得，人的日子也常常是这样，带着裂痕继续完整。"
            ],
            question: "结尾『带着裂痕继续完整』有何含义？（6 分）",
            referenceAnswer: "①指补过的瓷器虽有裂缝但仍可使用；②象征人经历创伤后仍可修复、继续生活；③表达作者对不完美生命的接纳与珍惜。",
            evidence: [
                EvidencePoint(id: "ev_porcelain_1", gist: "表层含义：瓷器修补后可用",
                              sourceIndices: [2, 3], points: 2,
                              howToSay: "裂缝仍在、不再散开、继续盛水 → 答表层含义。"),
                EvidencePoint(id: "ev_porcelain_2", gist: "深层含义：人可带伤生活",
                              sourceIndices: [5], points: 2,
                              howToSay: "原文由瓷器转到人的日子 → 上升为人生象征。"),
                EvidencePoint(id: "ev_porcelain_3", gist: "情感态度：接纳不完美",
                              sourceIndices: [4, 5], points: 2,
                              howToSay: "修补纹路泛光与继续完整 → 体会肯定、珍惜和接纳。")
            ]),

        ReadingPassage(
            id: "ev_window_light", title: "窗里的灯", category: "文学类",
            sentences: [
                "每晚自习回家，我总能看见三楼那扇窗亮着灯。",
                "母亲说不用等我，可灯光总比我的脚步先到楼下。",
                "有一晚我考试失利，站在楼门口迟迟不肯上去。",
                "那盏灯忽然灭了，又很快亮起，像有人在轻轻眨眼。",
                "我推门进屋，母亲没有问成绩，只端来一碗热汤。",
                "后来我明白，那盏灯照的不是路，是一个人可以回去的地方。"
            ],
            question: "请赏析文中『灯』这一意象的作用。（6 分）",
            referenceAnswer: "①灯是贯穿回家情节的线索；②灯象征母亲无声的等待和关爱；③灯照亮精神归处，表达家的安慰与支撑。",
            evidence: [
                EvidencePoint(id: "ev_light_1", gist: "线索：回家路上的灯",
                              sourceIndices: [0, 1, 3], points: 2,
                              howToSay: "多次写窗灯和回家 → 概括线索作用。"),
                EvidencePoint(id: "ev_light_2", gist: "母亲无声关爱",
                              sourceIndices: [1, 4], points: 2,
                              howToSay: "灯光等待和热汤不问成绩 → 概括母爱含蓄。"),
                EvidencePoint(id: "ev_light_3", gist: "精神归处",
                              sourceIndices: [5], points: 2,
                              howToSay: "原文「不是路，是……回去的地方」→ 提炼家的精神支撑。")
            ]),

        ReadingPassage(
            id: "ev_salt_well", title: "盐井边", category: "文学类",
            sentences: [
                "祖父年轻时在盐井边干活，肩上的绳印一年四季都不曾消退。",
                "他说盐不是从袋子里来的，是从黑暗的井口和人的汗水里来的。",
                "小时候我嫌饭菜太淡，总把盐罐推得叮当响。",
                "祖父便用筷子蘸一点盐，让我尝尝里面的苦味。",
                "多年后我离开故乡，才懂那一点咸里藏着土地、劳作和生活的不易。",
                "如今每次撒盐，我都会想起祖父沉默的肩膀。"
            ],
            question: "文章围绕『盐』写出了哪些内涵？（6 分）",
            referenceAnswer: "①盐来自艰辛劳动，凝结汗水；②盐让作者理解土地与生活不易；③盐承载祖父形象和对劳动者的敬意。",
            evidence: [
                EvidencePoint(id: "ev_salt_1", gist: "盐凝结艰辛劳动",
                              sourceIndices: [0, 1], points: 2,
                              howToSay: "绳印、井口、汗水 → 概括劳动艰辛。"),
                EvidencePoint(id: "ev_salt_2", gist: "理解土地和生活不易",
                              sourceIndices: [3, 4], points: 2,
                              howToSay: "尝苦味、懂得土地劳作不易 → 概括成长认知。"),
                EvidencePoint(id: "ev_salt_3", gist: "承载祖父和敬意",
                              sourceIndices: [5], points: 2,
                              howToSay: "想起祖父沉默肩膀 → 概括怀念与敬意。")
            ]),

        ReadingPassage(
            id: "ev_train_station", title: "站台上的白线", category: "文学类",
            sentences: [
                "车站站台上有一道白线，广播一遍遍提醒旅客站在线后。",
                "父亲送我去外地读大学时，也站在那道白线后。",
                "火车还没来，他把行李检查了三遍，又把一张写着地址的纸塞进我口袋。",
                "列车进站时风很大，他下意识往前迈了一步，又停住了。",
                "我隔着车窗看见他仍站在线后，手举得很高，却没有再追。",
                "那道白线像一条细细的界限，把牵挂和放手分在两边。"
            ],
            question: "请分析『白线』在文中的含义和作用。（6 分）",
            referenceAnswer: "①白线是站台安全界线，推动送别场景展开；②象征父亲对孩子的牵挂与克制；③表现成长中亲情需要学会放手。",
            evidence: [
                EvidencePoint(id: "ev_station_1", gist: "现实作用：安全界线和场景线索",
                              sourceIndices: [0, 1], points: 2,
                              howToSay: "站台白线与送别动作 → 答表层作用。"),
                EvidencePoint(id: "ev_station_2", gist: "父亲牵挂又克制",
                              sourceIndices: [2, 3, 4], points: 2,
                              howToSay: "查行李、塞地址、想追又停 → 概括牵挂和克制。"),
                EvidencePoint(id: "ev_station_3", gist: "成长中的放手",
                              sourceIndices: [5], points: 2,
                              howToSay: "原文直接点出牵挂和放手 → 上升为亲情主题。")
            ]),

        ReadingPassage(
            id: "ev_seamstress", title: "裁缝铺的尺", category: "文学类",
            sentences: [
                "裁缝铺墙上挂着一把旧木尺，边角被磨得发亮。",
                "李阿姨量衣时总让客人站直，说衣服合不合身，先看人有没有挺起精神。",
                "她做衣服很慢，针脚藏在里子里，外面看不出半点急躁。",
                "商场里的成衣越来越便宜，来铺子的人少了，她仍每天擦那把尺。",
                "她说尺子量的是尺寸，也量一个手艺人的分寸。",
                "我看见夕光落在尺面上，像给旧手艺镀了一层安静的光。"
            ],
            question: "文章为什么反复写『尺』？（6 分）",
            referenceAnswer: "①尺是裁缝手艺的工具，贯穿人物活动；②尺象征李阿姨做事讲究标准和分寸；③借尺表达对旧手艺和工匠精神的赞美。",
            evidence: [
                EvidencePoint(id: "ev_seamstress_1", gist: "工具和线索",
                              sourceIndices: [0, 1, 4], points: 2,
                              howToSay: "挂尺、量衣、尺子量尺寸 → 概括为工具与线索。"),
                EvidencePoint(id: "ev_seamstress_2", gist: "标准和分寸",
                              sourceIndices: [2, 4], points: 2,
                              howToSay: "慢工、针脚、分寸 → 概括做事标准。"),
                EvidencePoint(id: "ev_seamstress_3", gist: "赞美旧手艺与匠心",
                              sourceIndices: [3, 5], points: 2,
                              howToSay: "成衣冲击下仍坚守，旧手艺有光 → 答出赞美态度。")
            ]),

        ReadingPassage(
            id: "ev_snow_path", title: "雪后的小路", category: "文学类",
            sentences: [
                "大雪后的清晨，宿舍楼前的小路被扫出一条窄窄的线。",
                "我以为是学校安排的保洁，后来才知道是门卫周叔天没亮就出来铲雪。",
                "他把雪堆到树根下，说这样化了还能润润土。",
                "同学们匆匆踩着那条路去早读，很少有人注意他的手冻得通红。",
                "午后太阳出来，小路边的雪水一滴滴渗进土里。",
                "春天，树根旁最先冒出了一点新绿。"
            ],
            question: "文末『新绿』有何表达效果？（6 分）",
            referenceAnswer: "①照应前文周叔把雪堆到树根下的细节；②象征周叔平凡劳动带来的温暖与生机；③含蓄表达作者对默默奉献者的赞美。",
            evidence: [
                EvidencePoint(id: "ev_snow_1", gist: "照应前文细节",
                              sourceIndices: [2, 4, 5], points: 2,
                              howToSay: "堆雪润土、雪水渗土、新绿出现 → 答结构照应。"),
                EvidencePoint(id: "ev_snow_2", gist: "象征温暖与生机",
                              sourceIndices: [0, 2, 5], points: 2,
                              howToSay: "雪后小路与新绿形成变化 → 概括生机象征。"),
                EvidencePoint(id: "ev_snow_3", gist: "赞美默默奉献",
                              sourceIndices: [1, 3, 5], points: 2,
                              howToSay: "周叔早起铲雪无人注意，结尾以新绿含蓄赞美。")
            ])
    ]
}
