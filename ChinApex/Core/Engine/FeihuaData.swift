import Foundation

// MARK: - 飞花令字库（诚信红线：每句确含令字，出处准确，基于通行版本）

enum FeihuaData {
    static let topics: [FeihuaTopic] = [yue, hua, feng, chun, jiang, shan, jiu, ye, yu, liu]

    /// 全部名句（供对战时抽取「不含令字」的干扰项）。
    static let allLines: [FeihuaLine] = topics.flatMap(\.lines)

    // 月
    static let yue = FeihuaTopic(id: "fh_yue", char: "月", lines: [
        FeihuaLine(id: "yue1", line: "床前明月光，疑是地上霜", source: "李白《静夜思》"),
        FeihuaLine(id: "yue2", line: "海上生明月，天涯共此时", source: "张九龄《望月怀远》"),
        FeihuaLine(id: "yue3", line: "举头望明月，低头思故乡", source: "李白《静夜思》"),
        FeihuaLine(id: "yue4", line: "明月松间照，清泉石上流", source: "王维《山居秋暝》"),
        FeihuaLine(id: "yue5", line: "露从今夜白，月是故乡明", source: "杜甫《月夜忆舍弟》"),
        FeihuaLine(id: "yue6", line: "我寄愁心与明月，随风直到夜郎西", source: "李白《闻王昌龄左迁龙标遥有此寄》"),
        FeihuaLine(id: "yue7", line: "月落乌啼霜满天，江枫渔火对愁眠", source: "张继《枫桥夜泊》"),
        FeihuaLine(id: "yue8", line: "秦时明月汉时关，万里长征人未还", source: "王昌龄《出塞》"),
        FeihuaLine(id: "yue9", line: "小楼昨夜又东风，故国不堪回首月明中", source: "李煜《虞美人》"),
        FeihuaLine(id: "yue10", line: "春江潮水连海平，海上明月共潮生", source: "张若虚《春江花月夜》"),
    ])

    // 花
    static let hua = FeihuaTopic(id: "fh_hua", char: "花", lines: [
        FeihuaLine(id: "hua1", line: "感时花溅泪，恨别鸟惊心", source: "杜甫《春望》"),
        FeihuaLine(id: "hua2", line: "落红不是无情物，化作春泥更护花", source: "龚自珍《己亥杂诗》"),
        FeihuaLine(id: "hua3", line: "夜来风雨声，花落知多少", source: "孟浩然《春晓》"),
        FeihuaLine(id: "hua4", line: "待到重阳日，还来就菊花", source: "孟浩然《过故人庄》"),
        FeihuaLine(id: "hua5", line: "接天莲叶无穷碧，映日荷花别样红", source: "杨万里《晓出净慈寺送林子方》"),
        FeihuaLine(id: "hua6", line: "桃花潭水深千尺，不及汪伦送我情", source: "李白《赠汪伦》"),
        FeihuaLine(id: "hua7", line: "人面不知何处去，桃花依旧笑春风", source: "崔护《题都城南庄》"),
        FeihuaLine(id: "hua8", line: "忽如一夜春风来，千树万树梨花开", source: "岑参《白雪歌送武判官归京》"),
        FeihuaLine(id: "hua9", line: "晓看红湿处，花重锦官城", source: "杜甫《春夜喜雨》"),
        FeihuaLine(id: "hua10", line: "花间一壶酒，独酌无相亲", source: "李白《月下独酌》"),
    ])

    // 风
    static let feng = FeihuaTopic(id: "fh_feng", char: "风", lines: [
        FeihuaLine(id: "feng1", line: "随风潜入夜，润物细无声", source: "杜甫《春夜喜雨》"),
        FeihuaLine(id: "feng2", line: "沾衣欲湿杏花雨，吹面不寒杨柳风", source: "志南《绝句》"),
        FeihuaLine(id: "feng3", line: "春风又绿江南岸，明月何时照我还", source: "王安石《泊船瓜洲》"),
        FeihuaLine(id: "feng4", line: "野火烧不尽，春风吹又生", source: "白居易《赋得古原草送别》"),
        FeihuaLine(id: "feng5", line: "等闲识得东风面，万紫千红总是春", source: "朱熹《春日》"),
        FeihuaLine(id: "feng6", line: "古道西风瘦马，小桥流水人家", source: "马致远《天净沙·秋思》"),
        FeihuaLine(id: "feng7", line: "大风起兮云飞扬，威加海内兮归故乡", source: "刘邦《大风歌》"),
        FeihuaLine(id: "feng8", line: "不知细叶谁裁出，二月春风似剪刀", source: "贺知章《咏柳》"),
        FeihuaLine(id: "feng9", line: "林暗草惊风，将军夜引弓", source: "卢纶《和张仆射塞下曲》"),
        FeihuaLine(id: "feng10", line: "春风得意马蹄疾，一日看尽长安花", source: "孟郊《登科后》"),
    ])

    // 春
    static let chun = FeihuaTopic(id: "fh_chun", char: "春", lines: [
        FeihuaLine(id: "chun1", line: "春眠不觉晓，处处闻啼鸟", source: "孟浩然《春晓》"),
        FeihuaLine(id: "chun2", line: "好雨知时节，当春乃发生", source: "杜甫《春夜喜雨》"),
        FeihuaLine(id: "chun3", line: "国破山河在，城春草木深", source: "杜甫《春望》"),
        FeihuaLine(id: "chun4", line: "春色满园关不住，一枝红杏出墙来", source: "叶绍翁《游园不值》"),
        FeihuaLine(id: "chun5", line: "春潮带雨晚来急，野渡无人舟自横", source: "韦应物《滁州西涧》"),
        FeihuaLine(id: "chun6", line: "红豆生南国，春来发几枝", source: "王维《相思》"),
        FeihuaLine(id: "chun7", line: "春蚕到死丝方尽，蜡炬成灰泪始干", source: "李商隐《无题》"),
        FeihuaLine(id: "chun8", line: "谁言寸草心，报得三春晖", source: "孟郊《游子吟》"),
        FeihuaLine(id: "chun9", line: "爆竹声中一岁除，春风送暖入屠苏", source: "王安石《元日》"),
        FeihuaLine(id: "chun10", line: "竹外桃花三两枝，春江水暖鸭先知", source: "苏轼《惠崇春江晚景》"),
    ])

    // 江
    static let jiang = FeihuaTopic(id: "fh_jiang", char: "江", lines: [
        FeihuaLine(id: "jiang1", line: "无边落木萧萧下，不尽长江滚滚来", source: "杜甫《登高》"),
        FeihuaLine(id: "jiang2", line: "日出江花红胜火，春来江水绿如蓝", source: "白居易《忆江南》"),
        FeihuaLine(id: "jiang3", line: "孤帆远影碧空尽，唯见长江天际流", source: "李白《黄鹤楼送孟浩然之广陵》"),
        FeihuaLine(id: "jiang4", line: "大江东去，浪淘尽，千古风流人物", source: "苏轼《念奴娇·赤壁怀古》"),
        FeihuaLine(id: "jiang5", line: "江碧鸟逾白，山青花欲燃", source: "杜甫《绝句二首》"),
        FeihuaLine(id: "jiang6", line: "朝辞白帝彩云间，千里江陵一日还", source: "李白《早发白帝城》"),
        FeihuaLine(id: "jiang7", line: "生当作人杰，死亦为鬼雄。至今思项羽，不肯过江东", source: "李清照《夏日绝句》"),
        FeihuaLine(id: "jiang8", line: "江流天地外，山色有无中", source: "王维《汉江临泛》"),
        FeihuaLine(id: "jiang9", line: "江南可采莲，莲叶何田田", source: "汉乐府《江南》"),
        FeihuaLine(id: "jiang10", line: "正是江南好风景，落花时节又逢君", source: "杜甫《江南逢李龟年》"),
    ])

    // 山
    static let shan = FeihuaTopic(id: "fh_shan", char: "山", lines: [
        FeihuaLine(id: "shan1", line: "空山新雨后，天气晚来秋", source: "王维《山居秋暝》"),
        FeihuaLine(id: "shan2", line: "会当凌绝顶，一览众山小", source: "杜甫《望岳》"),
        FeihuaLine(id: "shan3", line: "青山遮不住，毕竟东流去", source: "辛弃疾《菩萨蛮·书江西造口壁》"),
        FeihuaLine(id: "shan4", line: "山重水复疑无路，柳暗花明又一村", source: "陆游《游山西村》"),
        FeihuaLine(id: "shan5", line: "远上寒山石径斜，白云生处有人家", source: "杜牧《山行》"),
        FeihuaLine(id: "shan6", line: "两岸青山相对出，孤帆一片日边来", source: "李白《望天门山》"),
        FeihuaLine(id: "shan7", line: "山外青山楼外楼，西湖歌舞几时休", source: "林升《题临安邸》"),
        FeihuaLine(id: "shan8", line: "采菊东篱下，悠然见南山", source: "陶渊明《饮酒·其五》"),
        FeihuaLine(id: "shan9", line: "不识庐山真面目，只缘身在此山中", source: "苏轼《题西林壁》"),
        FeihuaLine(id: "shan10", line: "千山鸟飞绝，万径人踪灭", source: "柳宗元《江雪》"),
    ])

    // 酒
    static let jiu = FeihuaTopic(id: "fh_jiu", char: "酒", lines: [
        FeihuaLine(id: "jiu1", line: "葡萄美酒夜光杯，欲饮琵琶马上催", source: "王翰《凉州词》"),
        FeihuaLine(id: "jiu2", line: "劝君更尽一杯酒，西出阳关无故人", source: "王维《送元二使安西》"),
        FeihuaLine(id: "jiu3", line: "今朝有酒今朝醉，明日愁来明日愁", source: "罗隐《自遣》"),
        FeihuaLine(id: "jiu4", line: "莫笑农家腊酒浑，丰年留客足鸡豚", source: "陆游《游山西村》"),
        FeihuaLine(id: "jiu5", line: "借问酒家何处有，牧童遥指杏花村", source: "杜牧《清明》"),
        FeihuaLine(id: "jiu6", line: "艰难苦恨繁霜鬓，潦倒新停浊酒杯", source: "杜甫《登高》"),
        FeihuaLine(id: "jiu7", line: "浊酒一杯家万里，燕然未勒归无计", source: "范仲淹《渔家傲·秋思》"),
        FeihuaLine(id: "jiu8", line: "三杯两盏淡酒，怎敌他、晚来风急", source: "李清照《声声慢》"),
        FeihuaLine(id: "jiu9", line: "对酒当歌，人生几何", source: "曹操《短歌行》"),
        FeihuaLine(id: "jiu10", line: "白日放歌须纵酒，青春作伴好还乡", source: "杜甫《闻官军收河南河北》"),
    ])

    // 夜
    static let ye = FeihuaTopic(id: "fh_ye", char: "夜", lines: [
        FeihuaLine(id: "ye1", line: "君问归期未有期，巴山夜雨涨秋池", source: "李商隐《夜雨寄北》"),
        FeihuaLine(id: "ye2", line: "何当共剪西窗烛，却话巴山夜雨时", source: "李商隐《夜雨寄北》"),
        FeihuaLine(id: "ye3", line: "今夜鄜州月，闺中只独看", source: "杜甫《月夜》"),
        FeihuaLine(id: "ye4", line: "今夜偏知春气暖，虫声新透绿窗纱", source: "刘方平《月夜》"),
        FeihuaLine(id: "ye5", line: "夜阑卧听风吹雨，铁马冰河入梦来", source: "陆游《十一月四日风雨大作》"),
        FeihuaLine(id: "ye6", line: "烟笼寒水月笼沙，夜泊秦淮近酒家", source: "杜牧《泊秦淮》"),
        FeihuaLine(id: "ye7", line: "姑苏城外寒山寺，夜半钟声到客船", source: "张继《枫桥夜泊》"),
        FeihuaLine(id: "ye8", line: "夜来南风起，小麦覆陇黄", source: "白居易《观刈麦》"),
        FeihuaLine(id: "ye9", line: "夜深忽梦少年事，梦啼妆泪红阑干", source: "白居易《琵琶行》"),
        FeihuaLine(id: "ye10", line: "可怜九月初三夜，露似真珠月似弓", source: "白居易《暮江吟》"),
    ])

    // 雨
    static let yu = FeihuaTopic(id: "fh_yu", char: "雨", lines: [
        FeihuaLine(id: "yu1", line: "南朝四百八十寺，多少楼台烟雨中", source: "杜牧《江南春》"),
        FeihuaLine(id: "yu2", line: "清明时节雨纷纷，路上行人欲断魂", source: "杜牧《清明》"),
        FeihuaLine(id: "yu3", line: "天街小雨润如酥，草色遥看近却无", source: "韩愈《早春呈水部张十八员外》"),
        FeihuaLine(id: "yu4", line: "渭城朝雨浥轻尘，客舍青青柳色新", source: "王维《送元二使安西》"),
        FeihuaLine(id: "yu5", line: "青箬笠，绿蓑衣，斜风细雨不须归", source: "张志和《渔歌子》"),
        FeihuaLine(id: "yu6", line: "溪云初起日沉阁，山雨欲来风满楼", source: "许浑《咸阳城东楼》"),
        FeihuaLine(id: "yu7", line: "水光潋滟晴方好，山色空蒙雨亦奇", source: "苏轼《饮湖上初晴后雨》"),
        FeihuaLine(id: "yu8", line: "七八个星天外，两三点雨山前", source: "辛弃疾《西江月·夜行黄沙道中》"),
        FeihuaLine(id: "yu9", line: "黑云翻墨未遮山，白雨跳珠乱入船", source: "苏轼《六月二十七日望湖楼醉书》"),
        FeihuaLine(id: "yu10", line: "东边日出西边雨，道是无晴却有晴", source: "刘禹锡《竹枝词》"),
    ])

    // 柳
    static let liu = FeihuaTopic(id: "fh_liu", char: "柳", lines: [
        FeihuaLine(id: "liu1", line: "昔我往矣，杨柳依依", source: "《诗经·采薇》"),
        FeihuaLine(id: "liu2", line: "今宵酒醒何处？杨柳岸，晓风残月", source: "柳永《雨霖铃》"),
        FeihuaLine(id: "liu3", line: "羌笛何须怨杨柳，春风不度玉门关", source: "王之涣《凉州词》"),
        FeihuaLine(id: "liu4", line: "此夜曲中闻折柳，何人不起故园情", source: "李白《春夜洛城闻笛》"),
        FeihuaLine(id: "liu5", line: "两个黄鹂鸣翠柳，一行白鹭上青天", source: "杜甫《绝句》"),
        FeihuaLine(id: "liu6", line: "杨柳青青江水平，闻郎江上唱歌声", source: "刘禹锡《竹枝词》"),
        FeihuaLine(id: "liu7", line: "最是一年春好处，绝胜烟柳满皇都", source: "韩愈《早春呈水部张十八员外》"),
        FeihuaLine(id: "liu8", line: "庭院深深深几许，杨柳堆烟，帘幕无重数", source: "欧阳修《蝶恋花》"),
        FeihuaLine(id: "liu9", line: "月上柳梢头，人约黄昏后", source: "欧阳修《生查子·元夕》"),
        FeihuaLine(id: "liu10", line: "春城无处不飞花，寒食东风御柳斜", source: "韩翃《寒食》"),
    ])
}
