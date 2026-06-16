import Foundation

// MARK: - 诗境穿越数据（诚信红线：诗句准确，赏析基于通行解读）

enum SceneStoryData {
    static let all: [SceneStory] = [dengGao, shengShengMan, jiangJinJiu]

    // 杜甫《登高》
    static let dengGao = SceneStory(
        id: "sc_denggao", title: "登高", author: "杜甫", dynasty: "唐",
        mood: "重阳 · 你独自登上夔州的高台",
        beats: [
            SceneBeat(id: "dg1",
                      narration: "重阳。你独自登上夔州的高台。江风扑面，猿声凄厉，从两岸峡谷里一声声传来；水清沙白，鸥鸟在风里盘旋。",
                      poemLine: "风急天高猿啸哀，渚清沙白鸟飞回",
                      note: "开篇十四字，六种意象，耳目并写，悲凉的基调一笔定下。"),
            SceneBeat(id: "dg2",
                      narration: "你抬眼望去——漫山落叶在风中纷纷坠下，望不到边际；脚下长江奔涌而来，望不到尽头。",
                      poemLine: "无边落木萧萧下，不尽长江滚滚来",
                      note: "由近及远，时空无穷；以天地之壮阔，反衬个人之渺小。千古名联。"),
            SceneBeat(id: "dg3",
                      narration: "忽然，你想起自己已离家万里。这样的秋天，年年都在漂泊里度过；半生多病，今天又是独自一人，登上这高台。",
                      poemLine: "万里悲秋常作客，百年多病独登台",
                      note: "宋人罗大经说此联含八重悲——万里、悲秋、作客、常、多病、百年、独、登台，层层相叠。"),
            SceneBeat(id: "dg4",
                      narration: "世事艰难，国忧家愁，愁白了你的双鬓；潦倒至此，连一杯浊酒，也因病不得不停了下来。",
                      poemLine: "艰难苦恨繁霜鬓，潦倒新停浊酒杯",
                      note: "以「停杯」收束——愁到了无可排遣的地步。")
        ],
        theme: "把个人的身世飘零之悲，推向天地时空的极致，沉郁顿挫，是七律的巅峰。",
        examHooks: ["颔联「无边落木…」为默写高频", "常考「以景写哀 / 时空对照」手法", "尾联情感分析(忧国忧民 + 漂泊孤病)"])

    // 李清照《声声慢》
    static let shengShengMan = SceneStory(
        id: "sc_shengsheng", title: "声声慢", author: "李清照", dynasty: "宋",
        mood: "国破、家亡、夫死 · 一个人的黄昏",
        beats: [
            SceneBeat(id: "ss1",
                      narration: "你一个人，在冷清的屋子里，茫然地寻找着什么，却什么也找不到。心里空落落的，只剩一层层的凄凉。",
                      poemLine: "寻寻觅觅，冷冷清清，凄凄惨惨戚戚",
                      note: "七组叠词层层递进：由动作(寻觅)，到环境(冷清)，到心境(凄惨)。"),
            SceneBeat(id: "ss2",
                      narration: "正是乍暖还寒的时节，最难调养。三杯两盏淡酒下肚，又怎抵得过傍晚突起的急风？",
                      poemLine: "三杯两盏淡酒，怎敌他、晚来风急",
                      note: "酒淡，是愁浓——以酒之无力，反写愁之深重。"),
            SceneBeat(id: "ss3",
                      narration: "一行大雁掠过头顶，正是旧时相识。可它捎来的信，如今再没有人可寄、可收了。",
                      poemLine: "雁过也，正伤心，却是旧时相识",
                      note: "雁本传书、又是旧识——熟悉之物反增其哀。"),
            SceneBeat(id: "ss4",
                      narration: "黄昏时分，梧桐又遇上了细雨。一点一点，一滴一滴，全落在心上。",
                      poemLine: "梧桐更兼细雨，到黄昏、点点滴滴",
                      note: "梧桐 + 细雨 + 黄昏，三重悲情意象叠加，以声衬寂。"),
            SceneBeat(id: "ss5",
                      narration: "这般光景，又怎是一个「愁」字，说得尽的呢。",
                      poemLine: "这次第，怎一个愁字了得",
                      note: "以反问收束，愁到无可名状——比直说「愁极」更重。")
        ],
        theme: "国破家亡的深愁，用叠词与层层意象写到极致，是婉约词的绝唱。",
        examHooks: ["开篇叠词手法为高频考点", "梧桐 / 雁 等悲情意象(见意象宇宙)", "「愁」的层次与收束艺术"])

    // 李白《将进酒》
    static let jiangJinJiu = SceneStory(
        id: "sc_jiangjin", title: "将进酒", author: "李白", dynasty: "唐",
        mood: "黄河岸边 · 一场酣畅淋漓的大醉",
        beats: [
            SceneBeat(id: "jj1",
                      narration: "你站在黄河岸边。看那河水仿佛从天际奔涌而来，一路向海，再不回头。",
                      poemLine: "君不见，黄河之水天上来，奔流到海不复回",
                      note: "以夸张起兴，空间无比壮阔——这是李白式的开场。"),
            SceneBeat(id: "jj2",
                      narration: "再看那高堂明镜里的白发——早晨还是青丝，傍晚已成白雪。人生苦短，不过转瞬。",
                      poemLine: "君不见，高堂明镜悲白发，朝如青丝暮成雪",
                      note: "上句写空间之大，此句写时间之促，两两对举，悲从中来。"),
            SceneBeat(id: "jj3",
                      narration: "既然如此——人生得意的时候，就该尽情欢乐，别让金杯空对着这轮明月！",
                      poemLine: "人生得意须尽欢，莫使金樽空对月",
                      note: "由悲转欢，情绪陡转，是全诗的第一次起伏。"),
            SceneBeat(id: "jj4",
                      narration: "你举起酒杯，放声大笑：上天既然生下了我，必有用我之处；千金散尽，也终会再来！",
                      poemLine: "天生我材必有用，千金散尽还复来",
                      note: "悲而能壮，自信豪迈——这正是李白的精神底色。")
        ],
        theme: "悲叹人生短促，却以豪放旷达出之；情感大起大落，悲而不伤，狂而见真。",
        examHooks: ["「天生我材必有用」为默写高频", "夸张手法与起兴", "情感的「悲—欢—狂—愤」起伏脉络"])
}
