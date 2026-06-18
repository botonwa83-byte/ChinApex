import Foundation

// MARK: - 成语接龙数据（诚信红线：成语与释义准确；每条链均为合法接龙，单测校验）

enum IdiomData {
    static let chains: [IdiomChain] = [
        chainA, chainB, chainC, chainD, chainE, chainF,
        chainG, chainH, chainI, chainJ, chainK
    ]

    /// 全部成语（供接龙时抽取「首字不符」的干扰项）。
    static let allIdioms: [Idiom] = chains.flatMap(\.idioms)

    static let chainA = IdiomChain(id: "ic_a", title: "从「一举两得」开始", idioms: [
        Idiom(id: "a1", word: "一举两得", meaning: "做一件事，得到两方面的好处。"),
        Idiom(id: "a2", word: "得心应手", meaning: "心里怎么想，手就怎么做；形容技艺纯熟。"),
        Idiom(id: "a3", word: "手到擒来", meaning: "一伸手就能捉住；比喻做事有把握、毫不费力。"),
        Idiom(id: "a4", word: "来日方长", meaning: "未来的日子还很长，表示事情大有可为或不必着急。"),
        Idiom(id: "a5", word: "长治久安", meaning: "国家长期太平、安定。"),
        Idiom(id: "a6", word: "安居乐业", meaning: "安定地生活，愉快地从事自己的职业。"),
    ])

    static let chainB = IdiomChain(id: "ic_b", title: "从「一心一意」开始", idioms: [
        Idiom(id: "b1", word: "一心一意", meaning: "心思、意念专一，没有杂念。"),
        Idiom(id: "b2", word: "意气风发", meaning: "精神振奋，气概昂扬。"),
        Idiom(id: "b3", word: "发愤图强", meaning: "下定决心，努力谋求富强、进步。"),
        Idiom(id: "b4", word: "强词夺理", meaning: "本无理却强行狡辩，把没理说成有理。"),
        Idiom(id: "b5", word: "理直气壮", meaning: "理由正当充分，因而说话有气势。"),
        Idiom(id: "b6", word: "壮志凌云", meaning: "豪壮的志气高入云霄；形容志向远大。"),
    ])

    static let chainC = IdiomChain(id: "ic_c", title: "从「画蛇添足」开始", idioms: [
        Idiom(id: "c1", word: "画蛇添足", meaning: "做了多余的事，反而把事情弄糟。"),
        Idiom(id: "c2", word: "足智多谋", meaning: "富有智慧，善于谋划。"),
        Idiom(id: "c3", word: "谋事在人", meaning: "谋划事情在于人的努力（成事在天）。"),
        Idiom(id: "c4", word: "人山人海", meaning: "人群极多，像山像海一样。"),
        Idiom(id: "c5", word: "海阔天空", meaning: "像海一样辽阔，天一样高远；形容开阔无拘束，或漫无边际。"),
        Idiom(id: "c6", word: "空前绝后", meaning: "以前没有过，以后也不会再有；形容非凡、独一无二。"),
    ])

    static let chainD = IdiomChain(id: "ic_d", title: "从「千方百计」开始", idioms: [
        Idiom(id: "d1", word: "千方百计", meaning: "想尽或用尽一切办法。"),
        Idiom(id: "d2", word: "计上心来", meaning: "心里突然想出了计策。"),
        Idiom(id: "d3", word: "来者不拒", meaning: "对前来的人或事物一概接受，不加拒绝。"),
        Idiom(id: "d4", word: "拒之门外", meaning: "拒绝，不让进门；比喻不愿接纳。"),
        Idiom(id: "d5", word: "外强中干", meaning: "外表强大，内里空虚。"),
        Idiom(id: "d6", word: "干净利落", meaning: "形容动作、言语等干脆爽利，不拖泥带水。"),
    ])

    static let chainE = IdiomChain(id: "ic_e", title: "从「名列前茅」开始", idioms: [
        Idiom(id: "e1", word: "名列前茅", meaning: "名次排在前面（古代行军以茅草为旗报警，引申名次靠前）。"),
        Idiom(id: "e2", word: "茅塞顿开", meaning: "心里像被茅草堵塞，忽然开窍；形容顿时理解、明白。"),
        Idiom(id: "e3", word: "开门见山", meaning: "一打开门就看见山；比喻说话、写文章直截了当。"),
        Idiom(id: "e4", word: "山穷水尽", meaning: "山和水都到了尽头；比喻陷入绝境、走投无路。"),
        Idiom(id: "e5", word: "尽善尽美", meaning: "形容好到极点，完美无缺。"),
        Idiom(id: "e6", word: "美中不足", meaning: "大体很好，但还有不足之处。"),
    ])

    static let chainF = IdiomChain(id: "ic_f", title: "从「守株待兔」开始", idioms: [
        Idiom(id: "f1", word: "守株待兔", meaning: "死守经验、不知变通，妄想不劳而获。"),
        Idiom(id: "f2", word: "兔死狐悲", meaning: "比喻因同类的死亡或失败而感到悲伤。"),
        Idiom(id: "f3", word: "悲欢离合", meaning: "泛指生活中悲伤、欢乐、离散、聚合等种种境遇。"),
        Idiom(id: "f4", word: "合二为一", meaning: "把两者合成一个整体。"),
        Idiom(id: "f5", word: "一鸣惊人", meaning: "比喻平时默默无闻，一下子做出惊人的成绩。"),
        Idiom(id: "f6", word: "人定胜天", meaning: "指人的力量与智慧能够战胜自然。"),
    ])

    static let chainG = IdiomChain(id: "ic_g", title: "从「胸有成竹」开始", idioms: [
        Idiom(id: "g1", word: "胸有成竹", meaning: "比喻做事之前已有通盘考虑和把握。"),
        Idiom(id: "g2", word: "竹报平安", meaning: "借竹传报平安，常作祝颂语。"),
        Idiom(id: "g3", word: "安步当车", meaning: "慢慢步行，就当作坐车；形容从容不迫。"),
        Idiom(id: "g4", word: "车水马龙", meaning: "车像流水，马像游龙；形容车马往来繁华热闹。"),
        Idiom(id: "g5", word: "龙腾虎跃", meaning: "形容动作矫健有力，气势旺盛。"),
        Idiom(id: "g6", word: "跃然纸上", meaning: "形象生动地呈现在纸面上。"),
        Idiom(id: "g7", word: "上行下效", meaning: "上面的人怎么做，下面的人就跟着仿效。"),
        Idiom(id: "g8", word: "效颦学步", meaning: "比喻机械模仿别人，反而显得拙劣。"),
    ])

    static let chainH = IdiomChain(id: "ic_h", title: "从「厚积薄发」开始", idioms: [
        Idiom(id: "h1", word: "厚积薄发", meaning: "长期大量积累之后再有力地表现出来。"),
        Idiom(id: "h2", word: "发扬光大", meaning: "使优秀传统、事业等发展扩大。"),
        Idiom(id: "h3", word: "大公无私", meaning: "一心为公，没有私心。"),
        Idiom(id: "h4", word: "私心杂念", meaning: "为个人打算的种种念头。"),
        Idiom(id: "h5", word: "念念不忘", meaning: "时刻记在心上，不能忘怀。"),
        Idiom(id: "h6", word: "忘恩负义", meaning: "忘记别人对自己的恩情，做出对不起别人的事。"),
        Idiom(id: "h7", word: "义无反顾", meaning: "为了正义勇往直前，毫不退缩。"),
        Idiom(id: "h8", word: "顾全大局", meaning: "照顾整体利益，不只计较局部或个人。"),
    ])

    static let chainI = IdiomChain(id: "ic_i", title: "从「见贤思齐」开始", idioms: [
        Idiom(id: "i1", word: "见贤思齐", meaning: "见到贤德有才的人，就想着向他看齐。"),
        Idiom(id: "i2", word: "齐心协力", meaning: "思想一致，共同努力。"),
        Idiom(id: "i3", word: "力所能及", meaning: "自己的力量能够达到或办到。"),
        Idiom(id: "i4", word: "及时行乐", meaning: "抓紧时机寻求快乐；多含消极意味。"),
        Idiom(id: "i5", word: "乐此不疲", meaning: "因喜爱做某事而不觉得疲倦。"),
        Idiom(id: "i6", word: "疲于奔命", meaning: "忙于奔走应付，弄得十分疲乏。"),
        Idiom(id: "i7", word: "命中注定", meaning: "迷信地认为事情由命运预先决定。"),
        Idiom(id: "i8", word: "定国安邦", meaning: "治理和保卫国家，使国家安定。"),
    ])

    static let chainJ = IdiomChain(id: "ic_j", title: "从「开卷有益」开始", idioms: [
        Idiom(id: "j1", word: "开卷有益", meaning: "打开书本阅读总会有好处。"),
        Idiom(id: "j2", word: "益寿延年", meaning: "增加寿命、延长年岁。"),
        Idiom(id: "j3", word: "年富力强", meaning: "年纪轻，精力旺盛。"),
        Idiom(id: "j4", word: "强人所难", meaning: "勉强别人去做难以做到或不愿做的事。"),
        Idiom(id: "j5", word: "难能可贵", meaning: "难以做到而做到了，因此值得珍视。"),
        Idiom(id: "j6", word: "贵人多忘", meaning: "地位高的人往往不记旧事；常作戏谑语。"),
        Idiom(id: "j7", word: "忘乎所以", meaning: "因过度兴奋或得意而忘记应有的举止分寸。"),
        Idiom(id: "j8", word: "以身作则", meaning: "用自己的行动作出榜样。"),
    ])

    static let chainK = IdiomChain(id: "ic_k", title: "从「海纳百川」开始", idioms: [
        Idiom(id: "k1", word: "海纳百川", meaning: "大海能容纳众多河流；比喻胸怀宽广。"),
        Idiom(id: "k2", word: "川流不息", meaning: "像河水流动不停；形容行人、车马等连续不断。"),
        Idiom(id: "k3", word: "息息相关", meaning: "关系非常密切。"),
        Idiom(id: "k4", word: "关怀备至", meaning: "关心得非常周到。"),
        Idiom(id: "k5", word: "至理名言", meaning: "最正确、最有价值的话。"),
        Idiom(id: "k6", word: "言而有信", meaning: "说话算数，有信用。"),
        Idiom(id: "k7", word: "信手拈来", meaning: "随手拿来；多形容写文章时材料运用自如。"),
        Idiom(id: "k8", word: "来龙去脉", meaning: "事情的前因后果和发展线索。"),
    ])
}
