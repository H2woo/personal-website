BEGIN TRANSACTION;
INSERT INTO words (word, meaning, learning_content) VALUES ('stem', '茎  
干  
词干  
茎干  
阻挡  
堵塞  
遏制  
起源  
来源于', '') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('sonder', '深刻共鸣  
偶然共情  
过客之思  
他人即世界', '') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('righteously', '正义地', '') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('sun', '太阳
阳光', '') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('soluble', '可溶的  
可溶解的  
能解决的', '') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('reverent', '虔敬的  
恭敬的  
虔诚的', '') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('ephemeral', '短暂的  
短暂存在的  
转瞬即逝的  
朝生暮死的  
短命的  
昙花一现的', '') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('vindicate', '平反
洗冤
证明正确
辩护', '') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('evict', '驱逐
赶走
收回（房产）
搬离', '') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('tropic', '热带的
热带地区', '') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('deliberating', '斟酌
审议
考虑
深思', '') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('tier', '层级  
级别  
等级  
层  
梯队  
层次', '') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('clause', '从句  
条款  
子句  
分句  
条文', '') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('derive', '获取  
接收  
源自', '**词源：**
源自拉丁语 *derivare*，由 *de-*（从、离开）和 *rivus*（小溪、河流）组成，字面意为“从河流中引水”。该词经古法语 *deriver* 进入中古英语，最初指“引导水流”，后引申为“从某源头获得”或“追溯起源”。

**发音：**
英式：/dɪˈraɪv/，美式：/dɪˈraɪv/
发音技巧：重音在第二音节，*ri* 发短促的 /ɪ/，*ve* 以长元音 /aɪ/ 结尾，注意区别于 *drive*（/draɪv/）的起始辅音。

**含义：**
1. 获得（从某源头）：从某个来源或基础中取得或产生。
2. 起源（于）：表示某事物来源于另一事物。
3. 推导（数学/逻辑）：通过逻辑推理或计算得出结论。
4. 衍生（语言/化学）：由另一词或物质形成新词或新物质。

**例句：**
1. Many English words **derive** from Latin and Greek roots.（许多英语单词源自拉丁语和希腊语词根。）
2. We **derive** most of our energy from fossil fuels.（我们大部分能量来自化石燃料。）
3. From these equations, we can **derive** the value of x.（从这些方程中，我们可以推导出 x 的值。）
4. The company **derives** substantial profits from its overseas operations.（该公司从其海外业务中获得巨额利润。）
5. The word “submarine” is **derived** from the Latin prefix “sub-” and “marina”.（单词“submarine”源自拉丁语前缀“sub-”和“marina”。）

**联想记忆：**
想象一条河流（*rivus*）从源头（如雪山）流淌而出，你从河中“引水”（*de-* + *rivus*）到自己田里——即“获取”资源。更直观地，可记住：*derive* 与 *river*（河流）共享 *riv-* 词根，“从河里引水”就是“起源”或“获得”。也可联想谐音“抵赖”——但真相从源头推导出来，无法抵赖。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('compostable', '可堆肥的', '') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('indispensable', '不可或缺  
必不可少  
绝对必要  
必需', '') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('happiness', '幸福
快乐
愉快
欢喜
喜悦', '') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('whopping', '巨大的  
庞大的  
惊人的  
巨额的', '') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('abandon', '抛弃  
放弃  
遗弃  
舍弃  
离弃', '') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('logistic line', '逻辑线', '') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('spin', '旋转
自旋
纺纱
扭转
眩晕
飞速行驶
甩干', '') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('apple', '苹果', '') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('hurdle', '障碍
栏架
困难
跨栏', '') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('tenuous', '脆弱的  
微弱的  
纤细的  
稀薄的', '') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('abrasion', '磨耗、磨损、磨除；摩擦耗损', '**1. 词��**  
源自拉丁语 *abrasio*，由前缀 *ab-*（意为“离开、脱离”）+ *radere*（意为“刮、擦”）构成。字面意思为“刮去、擦掉”。英语通过中古法语 *abrasion* 借入，16世纪首次记载，最初用于医学描述皮肤擦伤，后扩展至地质学等领域的物理磨损过程。

**2. 发音**  
英式音标：/əˈbreɪʒən/  
美式音标：/əˈbreɪʒən/  
发音技巧：重音在第二音节“-bra-”。首字母“a”读作短元音/ə/（类似汉语“额”的轻音）；“b”后紧接卷舌音/r/；“-sion”结尾发/ʒən/，注意声带振动，舌尖接近上颚，类似汉语“日”的浊化音。

**3. 含义**  
1. 擦伤（医学）：皮肤表层因摩擦导致的破皮或损伤。  
2. 磨损（地质/机械）：岩石、物体表面因持续摩擦、刮擦而逐渐变薄或剥落的过程。  
3. 磨砂（技术）：材料表面通过研磨或喷砂等工艺产生的粗糙纹理。

**4. 例句**  
- 医学：The cyclist suffered minor abrasions on his knees after falling off the bike.（骑车人摔倒后膝盖有几处轻微擦伤。）  
- 地质：Over centuries, wind and sand cause the abrasion of stone monuments, gradually smoothing their surfaces.（几个世纪的风沙导致石碑表面磨损，逐渐变得光滑。）  
- 机械：Regular oil changes help reduce internal engine abrasion and prolong engine life.（定期换油有助于减少发动机内部磨损，延长寿命。）  
- 技术：The dentist used a fine drill to create a precise abrasion on the tooth before filling the cavity.（牙医在补牙洞前用精细钻头在牙齿上制造精确的磨砂面。）  
- 比喻：The constant criticism was a slow abrasion of her self-esteem, leaving her feeling worn down.（持续的批评像缓慢的磨损一样削弱了她的自尊，让她感到筋疲力尽。）

**5. 联想记忆**  
- 拆分联想：“ab”像“阿伯”（伯伯），加上“rasion”近似“rosion”（侵蚀）→ 阿伯的手被砂纸磨擦（abrasion），皮肤表面像被“侵蚀”掉一层。  
- 画面记忆：想象一块岩石被海浪（wave）反复冲刷，岩石表面被“刮擦”（abrade）成光滑的鹅卵石——核心就是“摩擦导致物质脱离”。  
- 谐音记忆：“额布雷仁”→ 额头（额）上突然被“布雷”（比喻布满小伤口）像“仁”（花生仁）一样凸起的擦伤。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('dissipate', '驱散  
驱离', '**词源**  
源自拉丁语 *dissipare*，由前缀 *dis-*（分开、四散）和 *supare*（投掷、撒）构成，原意为“向不同方向投掷”。进入英语后，词义从物理上的“驱散”扩展至抽象层面的“浪费、消散”。

**发音**  
英式音标：/ˈdɪsɪpeɪt/  
美式音标：/ˈdɪsɪpeɪt/  
发音技巧：重音在第一个音节“dis”，第二个音节“si”轻读且短促，结尾“-pate”中的元音为长音/eɪ/，口型由半开过渡到扁平。

**含义**  
1. 驱散（云雾、烟雾等）：使某物从聚集状态向四周散开消失。  
2. 浪费（时间、金钱、精力）：毫无节制地消耗资源，尤指挥霍无度。  
3. 消散（情绪、疑虑等）：使负面情感或抽象事物逐渐消失。  
4. 消遣（古义）：通过娱乐或放纵来转移注意力。  

**例句**  
1. 物理驱散：The morning sun **dissipated** the thick fog over the valley.  
2. 资源浪费：He **dissipated** his entire inheritance on gambling and partying.  
3. 情绪消散：Her words of encouragement **dissipated** all my doubts about the project.  
4. 抽象消失：The tension in the room quickly **dissipated** after the boss announced the bonuses.  
5. 物理与抽象结合：As the concert ended, the crowd began to **dissipate** like morning dew.

**联想记忆**  
- 形象法：想象“dis”（分开）加上“sip”（啜饮）——你边喝酒边把钱分开花掉，酒会“消散”，钱也会“浪费”。  
- 词根法：*dis-*（分开） + *sup/sip*（投掷），联想成“把一团雾扔向四面八方”，对应“驱散”；“把一把金币撒向空中”，对应“浪费”。  
- 同音谐音：“dis sip ate” → “分开吸，吃完了”，常用于描述人“大吃大喝，把钱消散完”。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('pier', '码头', '**词源**  
pier 源自古法语“piere”（意为“石头”），进一步追溯至拉丁语“petra”（岩石）。原始意义与“坚固的石头结构”相关，14世纪进入英语后，逐渐特指栈桥、桥墩等支撑或延伸入水的建筑。

**发音**  
英音：/pɪə(r)/  
美音：/pɪr/  
发音技巧：双唇微开，舌尖抵下齿，发短元音/ɪ/，随后卷舌或略微延长（英音有/r/音，美音清晰卷舌）。注意与“peer”（同龄人）同音。

**含义**  
1. 码头、栈桥：一种从海岸伸出到水面的平台，供船只停靠或人们散步、垂钓。  
2. 桥墩：支撑桥梁或建筑结构的立柱或墙体。  
3. 支柱、扶壁：建筑中用于承重的垂直结构物。

**例句**  
1. Tourist walked along the wooden pier to watch the sunset.（游客沿着木制栈桥散步观看日落。）  
2. The engineer inspected the concrete piers of the highway bridge.（工程师检查了公路桥的混凝土桥墩。）  
3. Local fishermen gathered at the end of the pier to cast their lines.（当地渔民聚集在码头尽头抛线钓鱼。）  
4. The ancient pier was reinforced with metal braces to withstand storms.（古老的码头用金属支架加固以抵御风暴。）  
5. The building’s side pier supports the weight of the upper floors.（建筑的侧壁支柱支撑着上层楼板的重量。）

**联想记忆**  
将“pier”与“peer”（凝视）结合：想象一群人“凝视”（peer）着海浪的方向，而他们脚踩的正是“栈桥”（pier）。也可拆解为“p+ier”：联想“p”像桥的竖立支柱，“ier”谐音“依岸”，即“依靠在岸边的结构”。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('pillar', '大柱子', '**词源**  
源自拉丁语 *pila*（柱子），经古法语 *piler* 进入中古英语。早期指建筑中的支撑柱，后引申为比喻义“核心支撑者”。其词根与“pillage”（掠夺）无直接关联，但存在民间词源混淆。

**发音**  
英式 /ˈpɪlə(r)/ 美式 /ˈpɪlər/  
发音技巧：双元音 /ɪ/ 短促清晰，舌尖轻触上齿龈发 /l/，尾部 /ə(r)/ 自然弱化。避免重音后移（非ˈpaɪlə）。

**含义**  
1. 柱子：用于支撑建筑的直立结构  
2. 核心人物：组织或系统中不可或缺的关键成员  
3. 核心原则：支撑体系的基础理念或制度  
4. 柱状物：自然或人造的细长垂直物体  

**例句**  
1. The ancient temple’s marble **pillars** have stood for over two thousand years.  
   （这座古庙的大理石柱子已矗立两千年。）  
2. She is a **pillar** of the local community, organizing charity events for decades.  
   （她是本地社区的支柱，几十年组织慈善活动。）  
3. Freedom of speech is a **pillar** of democratic society.  
   （言论自由是民主社会的基石。）  
4. A **pillar** of smoke rose from the burning factory.  
   （一股烟柱从燃烧的工厂升腾而起。）  

**联想记忆**  
- 图像法：想象古希腊神庙的圆柱（pillar）撑起屋顶，用指尖顶住书角体会“支撑感”。  
- 谐音法：“劈了”——柱子被劈开依然笔直挺立，象征“坚固支撑”。  
- 词链法：pill（药丸）→pillar（柱子）→“药丸般坚硬的柱子”（药丸小却坚不可摧）。  
- 故事法：睡前想象自己是一根石柱，双脚扎根地底，脊柱笔直如柱——每日三秒练习强化对“支撑”意象的记忆。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('mire', '深泥；湿软土', '**词源**  
源自中古英语 *mire*，来自古诺尔斯语 *mýrr*（沼泽、泥潭），与古英语 *mos*（苔藓、沼泽）同源，最终追溯至原始日耳曼语 *mus-*（湿地、腐烂物）。词根意象为“潮湿、陷落的泥地”。

**发音**  
英音 /ˈmaɪə(r)/，美音 /ˈmaɪər/  
发音技巧：双元音 /aɪ/ 从“阿”滑向“衣”，舌尖轻抵下齿；末尾 /r/ 需卷舌（美音）或仅作提示（英音）。注意与 *my* 区分，*mire* 的 /aɪ/ 更短促紧收。

**含义**  
1. 泥沼，泥潭：表面看似可踏足、实则会下陷的湿软泥地。  
2. 困境，窘境：指使人困住、难以脱身的复杂或糟糕局面（常带隐喻）。  
3. 陷入泥沼：动词用法，指人或物在泥地中下陷。  
4. 使陷入困境：用于比喻，如被责任、债务或琐事拖累。

**例句**  
1. The wagon’s wheels sank deep into the mire after the storm.  
   （暴风雨后，马车轮子深深陷入泥沼。）  
2. The country’s economy is stuck in a mire of debt and inflation.  
   （该国经济深陷债务与通胀的困境。）  
3. Hikers were advised to avoid the swampland, lest they mire themselves up to the knees.  
   （徒步者被建议避开沼泽地，以免陷入泥沼没到膝盖。）  
4. I don’t want to mire myself in endless paperwork today.  
   （我今天不想被无休止的文书工作拖垮。）  
5. His attempt to help only dragged him deeper into legal mire.  
   （他试图帮忙，反而让自己更深地陷入法律泥潭。）

**联想记忆**  
1. 谐音法：“迈啊”——迈步踏入“泥沼/困境”，脚一踩就发出“迈啊”的惊呼。  
2. 词根链接：*mire* 与 *marsh*（沼泽）、*mould*（霉菌/腐土）共享“湿、腐”意象，可联想潮湿发霉的土地。  
3. 场景画面：想象一只鹿在泥潭中挣扎，四蹄被黏稠的淤泥吸住 —— 即为 *mire* 的核心画面“陷落与挣扎”。  
4. 词汇网络：*quagmire*（沼泽/绝境）由 *quag*（泥沼）+ *mire* 构成，记住 *mire* 即可掌握 *quagmire*。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('arduous', '耗能巨大  
考验耐力', '**词源**  
源自拉丁语 *arduus*（陡峭的、困难的），与印欧语词根 *ered-*（高耸、垂直）相关。古法语借入为 *ardu*，后进入中古英语演变为 *arduous*，最初指“陡峭难爬的”，后引申为“艰难的、费力的”。

**发音**  
英式 /ˈɑːdʒuəs/，美式 /ˈɑːrdʒuəs/  
发音技巧：重音在首音节 *ar*，*du* 发 /dʒu/ 类似“纠”的短促音，*ous* 发 /əs/ 轻读。注意不要读成“阿-杜-厄斯”（*d* 后需带出轻微 *ʒ* 音）。

**含义**  
1. 艰巨的：需要大量精力和努力才能完成的任务或过程。  
2. 费力的：体能耗竭或精神压力巨大的行动状态。  
3. 陡峭的（古义或文学用法）：描述地形险峻难以攀登。

**例句**  
1. The climbers faced an **arduous** ascent up the ice-covered ridge.  
   （攀登者们面临一次覆盖冰雪的山脊的艰难登顶。）  
2. Writing a thesis in three months proved to be an **arduous** undertaking.  
   （在三个月内完成论文证明是一项艰巨的任务。）  
3. Despite the **arduous** journey, the refugees refused to give up hope.  
   （尽管旅途艰辛，难民们拒绝放弃希望。）  
4. The recovery from the surgery was slow and **arduous**.  
   （手术后的恢复缓慢而费力。）  
5. He undertook the **arduous** task of learning a new language at age sixty.  
   （他在六十岁时承担起学习一门新语言的艰巨任务。）

**联想记忆**  
拆分记忆：**arduous** = **ard**（硬） + **uous**（形容词后缀）→“硬得像石头一样的工作”→艰巨的。  
谐音联想：“阿，就饿死”→（任务）太难了，饿着肚子还得拼命做→费力的。  
图像联想：想象一个人咬着牙爬陡峭的楼梯，楼梯上写满“arduous”，每一步都气喘吁吁。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('dilapidated', '陷落  
荒废  
弃用', '## 词源
源自拉丁语动词 *dilapidare*，由前��� *di-*（意为“分开、分散”）+ *lapidare*（意为“投掷石头、用石头毁坏”，源自 *lapis* “石头”）构成。字面意思是“像扔石头一样四散毁坏”。进入英语后，引申为建筑或物体的“破败、坍塌”，后也用于形容人的外表或状态。

## 发音
**英音**: /dɪˈlæpɪdeɪtɪd/  
**美音**: /dɪˈlæpɪdeɪtɪd/  
**发音技巧**: 重音在第二个音节“lap”。第一个音节 *di-* 轻而短（类似“迪”）；中间 *-lap-* 张嘴发 /æ/，类似“拉普”； *-i-* 读作短 /ɪ/（类似“伊”的短音）； *-de-* 是 /deɪ/，类似“得”；最后 *-ted* 读作 /tɪd/，类似“替德”。整体连读为“迪-拉普-伊-得-替德”。

## 含义
1. 破旧的，残破的：形容建筑物、家具等因年久失修或缺乏维护而处于衰败、快要倒塌的状态。  
2. 颓败的，衰落的：比喻某人的外貌、精神状态或机构组织等因长期损耗而显得衰老、衰弱或崩溃。

## 例句
1. The photographer captured the haunting beauty of the *dilapidated* castle, its walls covered with ivy and its roof half-collapsed.  
   摄影师捕捉到了那座破败城堡的动人之美，墙上爬满常春藤，屋顶已半塌。  
2. Despite his *dilapidated* appearance—threadbare coat and haggard face—he spoke with surprising intellectual vigor.  
   尽管他外表颓败——衣衫褴褛、面容憔悴——他说起话来却带着惊人的理智活力。  
3. The school building had become so *dilapidated* that the ceiling leaked every time it rained.  
   这栋教学楼已经破败不堪，每次下雨天花板都会漏水。  
4. A small community garden now grows in the lot where a *dilapidated* factory once stood.  
   在一块曾经矗立着破旧工厂的空地上，如今长起了一个小型社区花园。  
5. His health was *dilapidated* after years of neglect and poor diet.  
   经过多年的忽视和不良饮食，他的健康状况已极度衰颓。

## 联想记忆
**拆字联想**：将 *dilapidated* 分解为“di（地）+ lap（膝）+ i + dat（打）+ ed”。想象一处房屋“地”板上有个“膝”盖大的洞，雨水“打”进来，整个房子“破旧不堪”。  
**图像记忆**：联想“一堆散落的石头”（对应词源 *lapis* 石头），像是被炸毁的石头废墟，自然联想到“破败”的图像。  
**谐音记忆**：取“地拉皮带的”（dì lā pí dài de），想象一间破房子连水管都得用“地”上的“皮”带绑着来“拉”，借此记住“残破”的状态。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('coerce', '1. 武力压制  
2. 依法制止  
3. 权威管控  
4. 镇压  
5. 抑制', '**词源**  
源自拉丁语 *coercēre*，由前缀 *co-*（一起）与动词 *arcēre*（限制、包围）组合而成，字面意为“一起限制”。古法语借入为 *cohercier*，中古英语时期演变为 *coercen*，最终定型为现代英语 *coerce*，核心逻辑是“通过外力迫使服从”。

**发音**  
英音：/kəʊˈɜːs/  
美音：/koʊˈɜːrs/  
发音技巧：重音在第二音节“-erce”。先发轻快的 /kəʊ/（或 /koʊ/），接着舌尖轻抵下齿发 /ɜː/（类似“鹅”的长音），最后以清辅音 /s/ 收尾，避免拖沓。

**含义**  
1. 强制，胁迫：通过威胁或武力迫使某人做违背意愿的事  
2. 压制，控制：以压力或权力手段约束或支配某人的行为  

**例句**  
1. Protesters claimed the government tried to *coerce* them into silence.  
2. He felt *coerced* into signing the contract under threat of losing his job.  
3. No one should be *coerced* into a marriage they do not wish to enter.  
4. The police officer was accused of using violence to *coerce* a confession.  
5. Economic sanctions were designed to *coerce* the regime into changing its policies.

**联想记忆**  
拆分为“co-”（共同）+ “erce”（谐音“遏制”）：一群人共同遏制你，让你服��。  
图像联想：想象一个场景——几个人围住你，手臂交叉成墙（co-共同），步步逼近，嘴里喊着“遏制！遏制！”（erce谐音），你的选择空间被完全堵死，只能按他们说的做。这个画面能立刻触发“强迫、胁迫”的含义。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('salvage', '救助  
船舶  
船员  
货物  
脱离  
危险  
境地', '## 词源
源自拉丁语 *salvare*（意为“拯救、保全”），经由古法语 *salver* 进入中古英语。其词根与 *safe*（安全的）同源，原始印欧语词根为 *sol-*（完整的、完好的）。最初用于海事领域，指从海难中抢救货物或船只，后扩展至更广泛的“挽救、回收”情境。

## 发音
英式：/ˈsælvɪdʒ/  
美式：/ˈsælvɪdʒ/  
发音技巧：重音在第一音节。元音“a”发短促的/æ/音，类似中文“爱”的短音，但嘴型更扁平；“v”需上齿轻咬下唇；结尾的“-age”发/ɪdʒ/，类似“一之”快速连读，但“之”音需浊化。

## 含义
1. 打捞（名词/动词）：从灾难（如海难、火灾、事故）中抢救财物或资源。  
2. 挽救（动词）：从可能的损失或失败中尽力挽回有价值的部分。  
3. 回收利用（名词/动词）：从废弃物品中提取可用的材料或部件。  
4. 精神或情感上的挽救（名词）：在绝境中保留尊严、希望或关键部分。

## 例句
1. The divers managed to **salvage** the sunken treasure from the shipwreck.  
   （潜水员们成功从沉船中打捞了宝藏。）  
2. After the fire, we could only **salvage** a few family photos from the rubble.  
   （火灾后，我们只从废墟中抢救出几张家庭照片。）  
3. The company tried to **salvage** its reputation by issuing a public apology.  
   （公司通过发布公开道歉来挽救声誉。）  
4. He spent the weekend **salvaging** old car parts from the scrapyard.  
   （他整个周末都在废车场回收旧汽车零件。）  
5. **Salvage** operations were halted due to bad weather.  
   （打捞作业因恶劣天气暂停。）

## 联想记忆
- **方法一：谐音法** “萨尔维基” → 想象一个叫“萨尔”的船长在“维基百科”上查攻略，最终成功打捞沉船。  
- **方法二：词根拆解** *salv-*（拯救）+ *-age*（动作或结果） → “拯救的动作或产物”。可联想 *save*（拯救），字母 *v* 代表“价值”（value），即“挽救有价值的东西”。  
- **方法三：场景挂钩** 把 *salvage* 与电影《泰坦尼克号》中的打捞情节绑定——潜水员寻找“海洋之心”钻石的过程就是 *salvage*。  
- **方法四：押韵记忆** 与 *cabbage*（卷心菜）押韵 → 想象从火灾中抢救出一棵被烧焦的卷心菜，虽然丑但还能吃，这就是 *salvage*。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('permeate', '乳清', '**词源**  
源自拉丁语 *permeare*，由前缀 *per-*（意为“穿过、彻底”）和动词 *meare*（意为“移动、流动”）组成。原意是“去穿越、去通过”，进入英语后保留“渗透、弥漫”的核心概念，强调液体、气体或抽象事物（如思想、气味）逐渐扩散并充满整个空间。

**发音**  
英式 /ˈpɜː.mi.eɪt/ 美式 /ˈpɝː.mi.eɪt/  
发音技巧：重音在第一个音节“per”，嘴唇微圆发长音/ɜː/（类似“饿”但嘴形更扁）；第二音节“mi”读作/miː/（类似“咪”）；第三音节“ate”读作/eɪt/（类似“艾特”）。整体需流畅衔接，结尾/t/可与后词连读。

**含义**  
1. 渗透（液体、气体）：指液体或气体缓慢穿过或扩散到多孔物质的每个部分。  
2. 弥漫（气味、味道）：指某种气味或味道逐渐充满整个空间或物体。  
3. 传播（思想、影响）：指抽象事物（如观点、信仰、情绪）逐渐扩散并普遍存在于群体或领域内。  
4. 贯穿（特征、元素）：指某种特质或���素存在于某事物的所有组成部分中。

**例句**  
1. The rainwater began to *permeate* the old wooden floorboards, causing them to warp. （雨水开始渗透进旧木地板，导致它们翘曲。）  
2. A warm, spicy aroma *permeated* the kitchen as the stew simmered on the stove. （厨房里弥漫着温热的香料气味，因为炖菜在炉子上慢煮。）  
3. Cynicism has *permeated* every level of the organization, undermining trust. （愤世嫉俗的情绪已渗透到该组织的各个层级，破坏了信任。）  
4. The theme of resilience *permeates* the entire novel, from the first chapter to the last. （坚韧的主题贯穿整部小说，从第一章到最后一章。）  
5. Social media allows trends to *permeate* different cultures within hours, not years. （社交媒体让潮流能在几小时而不是几年内渗透到不同文化中。）

**联想记忆**  
拆解单词：*per*（贯穿）+ *me*（我）+ *ate*（吃）→ 想象“贯穿我的身体，把我吃掉”的过程，如同气味或水逐渐充满并占据整个空间。  
形象画面：把 *permeate* 想象成“海绵泡水”——水分子沿着细小通道慢慢推进，直到每一处纤维都湿透。当你看到这个词，立刻联想海绵被水从外部逐渐充盈至内部每个角落的画面。  
谐音助记：读作“泼墨让”——想象泼洒的墨汁在宣纸上慢慢向外晕染、渗透，最终填满整张纸。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('trait', '识别特征  
习惯  
趋势', '**词源**  
源自中古法语 *trait*，意为“箭矢、线条”，进一步追溯至拉丁语 *tractus*（拖曳、描绘），词根 *trahere*（拉、拖）。原义“一笔勾勒出的线条”，引申为“个人独特的特征或品质”，如同箭矢般鲜明而直接。

**发音**  
英音 /treɪt/，美音 /treɪt/  
发音技巧：双元音 /eɪ/ 需从/e/滑向/ɪ/，嘴唇由扁平微张过渡到稍收拢，结尾/t/轻而短，不送气（舌尖抵上齿龈后迅速弹开）。

**含义**  
1. 特征、特点：个人或事物在行为、外貌等方面具有的显著属性。  
2. （遗传）性状：由基因决定的生物体可观察到的生理或行为特性。  
3. 笔触、一笔（罕见，文学或艺术语境）：描绘中的单一线条动作。

**例句**  
1. Honesty is a rare **trait** in today’s competitive business world.（诚实是当今竞争激烈的商界中罕见的特质。）  
2. Researchers are studying the genetic **trait** that links eye color to skin sensitivity.（研究人员正在研究连接眼睛颜色与皮肤敏感度的遗传性状。）  
3. The painter’s final **trait** of the brush gave the sky a luminous glow.（画家最后的一笔使天空散发出明亮的光辉。）  
4. A positive attitude is a **trait** shared by most successful entrepreneurs.（积极态度是大多数成功企业家共有的特征。）  
5. The wolf’s most distinctive **trait** is its pack-oriented social structure.（狼最显著的特征是其以群体为导向的社会结构。）

**联想记忆**  
将 *trait* 拆解为“t”+“rait”：想象“T”形直尺在纸上画出“一条直线”（rait 类似 *straight* 的变形），这条线代表一个人最“鲜明的一条特征”。此外，与英文 *trace*（痕迹）同源——特质就是一个人留在世界上的独特痕迹。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('intrinsic', '内置函数  
编译器直接  
实现该功能  
无需中间  
调用库', '**词源**  
源自拉丁语 *intrinsecus*，由 *intra*（在内）和 *secus*（跟随）组合而成，原意为“跟随在内部”，后演变为“内在固有的”。中古英语时期经由法语 *intrinsèque* 进入英语，拼写逐渐固定为 *intrinsic*。

**发音**  
英音 /ɪnˈtrɪnzɪk/ 美音 /ɪnˈtrɪnzɪk/  
发音技巧：重音在第二音节“trin”，第一个元音发短音/ɪ/，第二个元音发短音/ɪ/，末尾辅音/k/需清晰但不爆破。注意区分 /tr/ 与 /tʃr/ 的差异，舌位抵住上齿龈后部送气。

**含义**  
1. 固有的、内在的：指事物本身所具备的、不依赖外部条件的特性或价值。  
2. 本质的、根本的：涉及事物核心构成的部分，区别于附加或偶然属性。

**例句**  
1. The intrinsic value of a book lies in its ideas, not its cover design.  
（一本书的内在价值在于其思想，而非封面设计。）  
2. She has an intrinsic sense of right and wrong that never wavers.  
（她天生具备一种永不摇摆的是非感。）  
3. Intrinsic motivation drives students to learn for the joy of discovery.  
（内在动机促使学生因探索的乐趣而学习。）  
4. The metal’s intrinsic hardness makes it ideal for cutting tools.  
（这种金属的固有硬度使其成为切割工具的理想材料。）  
5. Their differences are intrinsic to the design, not a manufacturing error.  
（这些差异是设计本身的特性，而非制造误差。）

**联想记忆**  
- 拆分法：将 *intrinsic* 拆解为 **in**（在内）+ **trinsic**（谐音“尝试”）→ “内在的尝试”：想象一件物品内部隐藏着本质，需要尝试才能发现其核心特性。  
- 对比法：对比 *extrinsic*（外在的），记作“ex-（向外）+ trinsic”，与 *intrinsic* 形成反义对，通过“内/外”对照加深记忆。  
- 图像联想法：想象一颗钻石，其**内在**（in）的光芒是天然生成的（tricky→trinsic），而非外部加工赋予。  
- 词根串联：*intra-*（在内）+ *secus*（跟随）→ “跟随在内部” → 本质如影随形，永不脱离。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('sustenance', '支撑物  
营养源', '**词源**
源自拉丁语“sustinentia”，意为“支撑、支持”，由“sub-”（从下往上） + “tenere”（持有、支撑）构成。古法语形式为“sustenance”，14世纪进入英语，最初指“维持生命的行为或物质”，后延伸为“食物、生计”。

**发音**
英音：/ˈsʌstɪnəns/
美音：/ˈsʌstɪnəns/
发音技巧：重音在第一个音节“sʌs”，第二个音节“tɪ”轻而短，末尾“nəns”舌尖抵上颚，鼻腔发声。注意“s”与“t”之间不要加元音。

**含义**
1. 食物；营养物：维持生命所需的饮食或能量来源。
2. 生计；生活资料：维持生存的经济或物质基础。
3. 精神支持：情感或精神上的维系力量。

**例句**
- The refugees were given basic sustenance, including rice and clean water.（难民得到了基本的食物，包括大米和清洁水。）
- For many artists, public recognition is as important as financial sustenance.（对许多艺术家而言，公众认可与经济支持同等重要。）
- The forest provides sustenance for a wide variety of wildlife.（森林为多种野生动物提供生存所需的食物。）
- Hope was her only sustenance during the long illness.（在漫长的病痛中，希望是她唯一的精神支撑。）
- A balanced diet is essential for the long-term sustenance of good health.（均衡饮食是长期维持健康的关键。）

**联想记忆**
拆解为“sus-”（向上） + “ten-”（持有） + “-ance”（名词后缀） → 向上托住生命的东西。可联想“ten”像“十”，十根手指托住一个“sus”（谐音“萨斯”吹奏者），手里捧着食物（sustenance）活下去。另一方法：将“sustenance”与“sustain”（维持）关联，加“-ance”变名词，记住“维持生命之物就是sustenance”。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('trespass', '故意干扰  
他人财产  
或人身', '**词源**  
源自中古英语 *trespassen*，借自古法语 *trespasser*（越过、侵犯），由拉丁语前缀 *trans-*（横过、超越）与 *passus*（步伐、通行）组合而成。最初指“非法越过边界”，后引申为“侵犯他人权利或领地”。  

**发音**  
英式 /ˈtrespəs/ 美式 /ˈtrɛspæs/  
发音技巧：重音在首音���“tres-”，末尾“-pass”中美式发音的元音更开阔，类似“tres-pas”（英式）或“tres-pæs”（美式），注意“t”不送气，与“树梢”的“梢”声调区别。  

**含义**  
1. 非法侵入：未经允许进入他人土地或财产。  
2. 侵犯（权利）：不当干涉他人隐私、权利或领域。  
3. 冒犯：尤指在道德或宗教上的过失（古用法）。  
4. 违规：违反规则或协议（法律术语中较少见）。  

**例句**  
1. The hiker ignored the “No Trespassing” sign and entered the private forest. （徒步者无视“禁止入内”标志，进入了私人林地。）  
2. Posting her medical records online was a clear trespass on her privacy. （在网上公布她的病历，明显侵犯了她的隐私。）  
3. “Forgive us our trespasses, as we forgive those who trespass against us.” （“免我们的债/过犯，如同我们免了人的债/过犯。”——基督教主祷文译文。）  
4. The court ruled that the company’s drone surveillance constituted trespass to land. （法院裁定，该公司使用无人机监视构成了对土地的非法侵入。）  
5. If you trespass on the military zone, you may face immediate arrest. （如果你闯入军事区，可能立即被捕。）  

**联想记忆**  
拆解为“tres”（谐音“踹死”）+“pass”（通过）——想象一个标牌上写着“敢踹死这个门通过？就是非法闯入！”  
或关联《圣经》短语“trespasses”（过犯），在教堂告解时常听到“forgive our trespasses”，可强化“越界”的含义。  
对比“transgress”（违规）与“trespass”（侵入），前者侧重打破规则，后者侧重闯入边界，可通过单词中“pass”（通过路径）记住“踏入他人地盘”。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('subside', '沉底  
沉落  
沉淀  
渣滓', '**词源：**  
来自拉丁语 *subsidere*，由前缀 *sub-*（向下）和动词 *sidere*（坐下，安放）组合而成，原意为“坐下去”或“沉降下去”。16世纪进入英语，最初指洪水、风暴等“减退”，后引申为情绪、疼痛、价格等的“平息、回落”。  

**发音：**  
英式 /səbˈsaɪd/，美式 /səbˈsaɪd/  
发音技巧：重音在第二音节“side”，先轻读“sub-”（/səb/），再清晰发出“side”（/saɪd/），类似“塞布-赛德”的连读。注意结尾/d/音要轻而短。  

**含义：**  
1. 减弱，消退：指强度、力量或程度逐渐降低至正常水平。  
2. 下沉，沉降：指物体整体向下移动或地面向下塌陷。  
3. 平息，平复：用于比喻情绪、争议或风暴等停止或变得温和。  
4. 沉淀：液体中固体颗粒沉到底部（较少用，多见于科技语境）。  

**例句：**  
1. The floodwaters finally began to subside after three days of heavy rain.  
   （连续三天暴雨后，洪水终于开始消退。）  
2. When his anger subsided, he apologized for his rude words.  
   （怒气平息后，他为自己的粗鲁言辞道了歉。）  
3. The ground subsided slightly due to the underground mining activity.  
   （由于地下采矿活动，地面出现了轻微沉降。）  
4. Wait for the foam to subside before pouring the beer into the glass.  
   （等泡沫消下去再把啤酒倒入杯中。）  
5. Scientists observed that the storm’s wind speed subsided rapidly near the coast.  
   （科学家观察到，风暴的风速在靠近海岸时迅速减弱。）  

**联想记忆：**  
- 拆解记忆：把 *subside* 拆成 *sub*（向下） + *side*（侧边） → “向下侧躺” → 事物向下降、消退。  
- 场景联想：想象一杯刚倒上的啤酒，泡沫慢慢“沉降”消退（subside），水位随之“下降”。  
- 谐音法：“塞布-赛德” → “塞布尔赛后得意” → 比赛后的得意情绪总会慢慢平息（subside）。  
- 对比联想：与 *subdue*（征服，使平静）同前缀，都���“向下降服”的意象；与 *subway*（地铁）中的 *sub-* 同理，强调“向下运动”。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('reap', '一把稻禾  
一束割禾', '**1. 词源**  
源自原始日耳曼语 *ripōną，与古英语 *ripan（割、收）同源，后演变为中古英语 repen。其核心义“收割作物”延伸至比喻义“获得（行为的结果）”，与古诺尔斯语 ripa（撕、割）有深层关联。  

**2. 发音**  
英式 /riːp/，美式 /riːp/  
发音技巧：长元音 /iː/ 需将舌位抬高至口腔前部，双唇向两侧展开呈微笑状；末尾/p/为清爆破音，发音时气流突然冲破双唇，不振动声带。  

**3. 含义**  
1. **收割（庄稼）**：指用工具或机械采集成熟的谷物或植物。  
2. **获得（成果或报应）**：比喻因自身行为而得到相应结果，尤指长期努力后的回报或负面后果。  
3. **清除（特定对象）**：尤指通过死亡或疾病大规模减员（文学化用法）。  

**4. 例句**  
- They reaped a rich harvest of corn this autumn.（他们今秋收割了丰硕的玉米。）  
- Those who invest in education will reap long-term benefits.（投资教育的人将获得长期收益。）  
- The invaders soon reaped the consequences of their cruelty.（入侵者很快为他们的暴行付出了代价。）  
- The plague reaped thousands of lives in the village.（瘟疫夺走了村中数千条性命。）  
- You reap what you sow—this principle applies to relationships too.（种瓜得瓜，种豆得豆——这个原则也同样适用于人际关系。）  

**5. 联想记忆**  
- **拆分法**：reap = r（像镰刀） + eap（heap堆） → 用镰刀割出一堆庄稼。  
- **谐音法**：“瑞普” → 想象收割时“瑞雪兆丰年，普天同庆”的场景。  
- **短语连锁**：“reap a reward”（收获回报）——类似“rip”（撕开）的动作，“撕开成果的包装袋”。  
- **对比记忆**：reap（收割）与 reep（古语哭泣）无关，但可联想“丰收时笑着收割，歉收时哭着reap”。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('recline', '座椅倾放  
倾放机制', '## 词源
源自拉丁语 *reclinare*，由前缀 *re-*（向后）和动词 *clinare*（倾斜、弯曲）组合而成。字面意思为“向后倾斜”。古法语借入为 *recliner*，最终进入中古英语。与 incline（倾向）、decline（下降）等同源，核心意象都与“弯曲、倾斜”相关。

## 发音
**音标**：英 /rɪˈklaɪn/ 美 /rɪˈklaɪn/  
**发音技巧**：重音在第二音节“-cline”；“cli”发/klaɪ/，类似“克莱”的快速连读；“-ne”末尾的/n/要清晰，舌尖抵上齿龈。注意不要吞掉结尾的鼻音。

## 含义
1. 向后斜靠：将身体或物体的上部向后倾斜，呈放松或休息姿势。  
2. 倚靠：使身体的一部分靠在一个支撑物上以获取支撑。  
3. （座位等）可调斜：指椅子、沙发等家具的靠背能够向后调节角度。  
4. 躺卧：处于接近平躺的休息状态（通常指部分支撑下的斜躺）。

## 例句
1. She reclined in the garden chair, closing her eyes to the warm sun. （她向后靠在花园椅上，闭眼感受温暖的阳光。）  
2. The seat on the airplane reclines slightly, but not fully flat. （飞机座位可以稍微向后倾斜，但不能完全放平。）  
3. He reclined his head against the headrest and sighed with relief. （他把头向后靠在头枕上，如释重负地叹了口气。）  
4. After dinner, they would recline on the sofa and watch TV. （晚饭后，他们总会斜靠在沙发上看电视。）  
5. The reclining Buddha statue lies on its side, with the head supported by a hand. （卧佛雕像侧身躺卧，头部枕在手肘上。）

## 联想记忆
**关键词法**：re-（向后）+ cline（倾斜） = “向后倾斜”。  
**场景联想法**：想象你坐在一把可调节的办公椅上，疲惫时伸手拉下调节杆——��背“咔嗒”一声向后倾斜，你整个人随之“recline”。记住这个“向后倒”的动作。  
**对比记忆**：incline（向前/内倾斜，倾向于） vs. decline（向下倾斜，衰落） vs. recline（向后倾斜，倚靠）。前缀方向不同，动作完全不同。  
**谐音梗**：“瑞克莱因”——“瑞”谐音“relax”，克莱因像人名，“瑞克·莱因躺下放松了”。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('quench', '失超', '**词源**  
源自中古英语 *quenchen*，古英语 *cwencian* 意为“熄灭、扑灭”，与古英语 *cwincan*（消失、死亡）同源。其原始印欧语根 **gwen-** 意为“熄灭、消亡”，与德语 *verschwinden*（消失）、拉丁语 *vanescere*（消失）相关联。

**发音**  
英音: /kwentʃ/  美音: /kwentʃ/  
发音技巧: 以/kw/双唇收圆后短暂爆破，接/e/舌位中前唇形扁平，/n/舌尖抵上齿龈，/tʃ/舌尖抵上齿龈后部弹开送气。

**含义**  
1. 熄灭（火焰、光等）：通过施加物理手段使燃烧物停止发光或热。  
2. 解渴：通过饮水消除口渴感。  
3. 抑制、压制（情感或欲望）：强行阻止某冲动或需求。  
4. 冷却（金属加工）：将灼热金属浸入液体中以快速降温硬化。  
5. 抵消（化学作用）：通过化学手段中和或终止反应。

**例句**  
1. Firefighters worked for hours to quench the raging forest fire.（消防员耗时数小时扑灭猛烈的森林大火。）  
2. A cold glass of lemonade perfectly quenched my thirst on the hot afternoon.（炎热的午后，一杯冰柠檬水完美解了我的渴。）  
3. He struggled to quench his burning ambition for revenge.（他努力抑制心中燃烧的复仇欲望。）  
4. The blacksmith quenched the red-hot sword in oil, creating a hardened blade.（铁匠将烧红的剑浸入油中淬火，打造出坚硬的剑刃。）  
5. Adding baking soda to the acidic mixture will quench the reaction.（向酸性混合物中加入小苏打会终止反应。）

**联想记忆**  
将 *quench* 拆解为“queen + ch”：想象“女王（queen）口渴了，‘吃（ch）’掉了一杯柠檬水”——女王姿态优雅地“解渴”；或联系场景：消防员用水管“qué（快）！nch（摁熄）”火焰。手写时注意开头 *qu* 形似水龙头的弯曲管口，暗示液体流动。对比同义词：*quench* 强调彻底消除（如口渴/火），而 *extinguish* 仅指熄灭物理火源。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('torrent', '急流  
岩浆流  
陡增水流  
奔泻而下', '**词源**  
源自拉丁语 *torrentem*（主格 *torrens*），原为动词 *torrere*（燃烧、干燥）的现在分词，指“因炎热而干涸的溪流”，后引申为“急流、洪流”。进入古法语为 *torrent*，13世纪中期进入英语，借喻意“狂潮般的话语或情绪”。

**发音**  
英音 /ˈtɒrənt/，美音 /ˈtɔːrənt/  
发音技巧：重音在第一音节，*tor* 的元音需短促有力，双辅音 *r* 轻微卷舌，末尾 *-ent* 发 /ənt/，勿拖长。

**含义**  
1. 急流，洪流：指水势猛烈、湍急的水流，常伴随暴雨或雪融。  
2. （话语、感情等的）迸发，狂潮：形容连续不断且难以控制的言语或情绪。  
3. （信息技术）种子文件的下载方式：指通过 BitTorrent 协议进行点对点文件共享。

**例句**  
1. The heavy rain turned the gentle stream into a destructive torrent. （暴雨将温和的小溪变成了具有破坏力的急流。）  
2. She poured out her anger in an uncontrollable torrent of words. （她以无法控制的连珠炮般的话语倾泻着怒气。）  
3. I downloaded the software via a torrent to avoid server congestion. （我通过种子文件下载了该软件，以避免服务器拥堵。）  
4. A torrent of applause greeted the speaker as she stepped onto the stage. （演讲者走上舞台时，迎来了一阵雷鸣般的掌声。）  
5. The mountain torrent swept away everything in its path during the flood. （洪水期间，山洪席卷了沿途的一切。）

**联想记忆**  
将 *torrent* 拆解为“tor（拖） + rent（租金）”，联想为“拖着租金逃难的急流”：洪水淹没房屋，人们拖拽租金账单奔逃。或谐音“掏润”，想象掏出一把湿漉漉的钱币，被湍急水流冲走。也可借助 BitTorrent 标志性图标——连接的小立方体，联想“数据如洪水般涌来”。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('piracy', '海上抢劫，违反国际法；  
劫夺船只，脱离合法控制。', '**词源**  
源自拉丁语 *pirata*（海盗），经由古法语 *piraterie*（海上掠夺行为）进入英语。其希腊语词根 *peira* 意为“尝试、攻击”，与“冒险”相关。最初特指海上抢劫，17世纪后扩展至非法复制（如书籍、音乐）等领域。

**发音**  
英式 /ˈpaɪrəsi/ ；美式 /ˈpaɪrəsi/  
发音技巧：重音在第一音节“pai”，/aɪ/ 如“eye”；第二音节“rə”轻读，/ə/ 同“about”中的弱音；第三音节“si”清晰短促，/s/ 不振动声带。整体连贯，避免将“rə”读成“ru”。

**含义**  
1. 海盗行为：在公海上非法抢劫船只或沿海地区的暴力犯罪活动。  
2. 版权盗版：未经授权复制、传播或销售受版权保护的作品（如电影、软件、书籍）。  
3. 知识产权侵权：擅用他人专利、商标或设计以牟利。  
4. （比喻）掠夺性行为：对某个领域资源的非法、粗暴占有（如“专利权海盗”）。

**例句**  
1. The government deployed naval forces to combat piracy in the Gulf of Aden.  
（政府派遣海军力量打击亚丁湾的海盗行为。）  
2. Online piracy of movies costs the film industry billions of dollars annually.  
（电影在线盗版每年使影视业损失数十亿美元。）  
3. The company sued the competitor for software piracy after code duplication was discovered.  
（在发现代码重复后，该公司起诉竞争对手软件盗版。）  
4. Historical records describe the Golden Age of Piracy in the Caribbean during the 17th century.  
（历史文献描述了17世纪加勒比海的海盗黄金时代。）  
5. Some critics argue that corporate patent piracy stifles innovation among small startups.  
（一些批评者认为企业专利掠夺行为压制了小创业公司的创新。）

**联想记忆**  
- 词中“pirate”（海盗）+“cy”（表行为状态）= 海盗干的事 → 引申为任何“偷用他人成果”的行为。  
- 场景联想法：想象一个海盗眼罩的图标（☠️）印在盗版光盘上，一边是骷髅旗，一边是DVD标志。  
- 口诀：“海上的强盗，版权的贼”——把“海上”与“数字盗版”关联，记住其双重核心含义。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('precipice', '非常陡峭的悬崖', '**词源**  
源自拉丁语 *praecipitium*（悬崖、坠落），由前缀 *prae-*（向前）与词根 *caput*（头）组合而成，字面意为“头朝下的状态”。古法语 *precipice* 继承此义，14世纪进入英语，最初指“陡峭的悬崖”，后引申为“危险的境地”。

**发音**  
英式音标：/ˈpresɪpɪs/  
美式音标：/ˈpresɪpɪs/  
发音技巧：重音在第一音节 *pre*，发/ˈpre/，类似“普瑞”；*ci* 发/sɪ/，类似“西”；*pice* 发/pɪs/，类似“匹斯”。注意结尾清辅音/s/要干脆，勿拖音。

**含义**  
1. 悬崖：垂直或近乎垂直的陡峭岩壁，多指向下延伸的深渊。  
2. 危机边缘：比喻极度危险、可能导致毁灭的境地或抉择时刻。

**例句**  
1. The hikers stood at the edge of a thousand-foot precipice, dizzy from the height. （徒步者站在千英尺高的悬崖边缘，因高度而头晕目眩。）  
2. The company’s reckless spending pushed it to the precipice of bankruptcy. （公司的挥霍无度将其推到了破产的边缘。）  
3. She felt her marriage teetering on a precipice after the betrayal. （背叛之后，她感到自己的婚姻摇摇欲坠，处于崩溃边缘。）  
4. Political tensions brought the two nations to the precipice of war. （政治紧张局势将两国带到了战争边缘。）  
5. A single misstep on the precipice could mean instant death. （在悬崖上一步走错就可能意味着立即死亡。）

**联想记忆**  
- 拆解记忆：pre（预先）+ cip（落下）+ ice（冰）→ 预先看到冰从悬崖落下，画面感强化“危险陡坡”。  
- 谐音技巧：“普瑞西匹斯” → 谐音“普瑞（劝）西（你）匹（怕）死” → 劝你别往前走，因为会怕死（悬崖边）。  
- 场景联想：想象自己站在《指环王》里刚铎城外的黑色悬崖上，脚下深渊呼啸，一步之差就是毁灭——这个词就是那个瞬间的“紧迫感”。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('scratch', '刮痕
擦伤
划印
浅沟', '## 词源
“scratch”源自古英语“*scræccan*”，意为“用爪子抓、挠”，与古诺尔斯语“*skrapa*”（刮、擦）及中古荷兰语“*schrappen*”（刮掉）同源。其拟声特性模仿了尖锐物体划过表面时发出的声音。14世纪后，词义扩展至“刮擦痕迹”、“潦草书写”等，20世纪在音乐领域衍生出“搓碟”（scratching）的技术术语。

## 发音
- 英式音标：/skrætʃ/  
- 美式音标：/skrætʃ/  
- 发音技巧：  
  1. 起始辅音簇“skr-”需连续发音，嘴唇微张，舌根抵软腭发“sk”，随即卷舌发“r”。  
  2. 元音“a”发短音/æ/，口型扁平，舌尖抵下齿。  
  3. 结尾“-tch”为清辅音/tʃ/，需用舌尖抵上齿龈后部爆破送气。

## 含义
1. 抓、挠：用指甲或尖锐物在皮肤表面反复摩擦（如止痒或造成痕迹）。  
2. 刮擦、划出痕迹：用硬物在表面上用力摩擦留下线状印记。  
3. 取消、删除（非正式）：划掉书写内容或放弃计划。  
4. 凑合、勉强完成：通过应急手段实现某个目标（如“scratch a living”勉强糊口）。  
5. 刮擦声：物体摩擦时发出的刺耳噪声。  
6. 起跑线（体育）：赛车或赛跑中标记出发位置的线（“from scratch”一词由此引申出“从零开始”）。

## 例句
1. The cat will scratch the sofa if you don’t give it a scratching post. （如果你不给猫准备抓柱，它会抓沙发。）  
2. He scratched his name into the tree bark with a knife. （他用刀在树皮上刻下了自己的名字。）  
3. We had to scratch the entire project due to budget cuts. （由于预算削减，我们不得不取消整个项目。）  
4. She managed to scratch together enough money for a bus ticket. （她勉强凑够了买一张汽车票的钱。）  
5. “Start from scratch” means beginning something without any prior preparation or advantage. （“从零开始”意味着毫无准备或优势地开始某事。）

## 联想记忆
- 象形记忆法：“scratch”像猫（cat）伸出爪子（claw）的动作——字母*scr*可拆解为“s”（蛇形）、“c”（弯曲）、“r”（钩状），组合后仿佛爪子在物体表面钩出痕迹。  
- 场景谐音法：发音类似“死磕它”——想象你痒得难受时“死磕”皮肤挠抓，或考试从零开始“死磕”知识点（from scratch）。  
- 音乐联想：DJ搓碟的“scratch”声如同轮胎急刹“咔嗤”一声，将单词与刺耳摩擦声绑定（如黑胶唱片旋转时的“嘶—咔”声）。  
- 词根前缀：*s-*（加强动作）+ *cratch*（拟声源自古法语*crechier*“抓”），可联想成“反复用力抓”。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('shatter', '碎片  
任何  
破碎  
之物', '**词源**  
源自中古英语 *shatteren*，可能与古英语 *scāterian*（分散、碎裂）同源，进一步追溯至原始日耳曼语 *skaut-*（突出、分裂）。其拟声特性模仿物体破碎时的尖利声响，与德语 *schmettern*（粉碎、猛击）��亲缘关系。

**发音**  
英式音标：/ˈʃætə(r)/  
美式音标：/ˈʃætər/  
发音技巧：首音 /ʃ/ 类似中文“嘘”的声母，但嘴唇更圆；元音 /æ/ 是短元音，口型打开至上下齿约两指宽，舌尖抵下齿；结尾舌边音 /r/ 需卷舌（美式）或省略（英式），避免用力读成“特”。

**含义**  
1. 粉碎：使硬物突然破碎成许多碎片。  
2. 破灭：彻底摧毁抽象事物，如希望、信念、信心。  
3. 使震惊：强烈打击或震动人的心理状态。  
4. （非正式）体力耗尽：使人极度疲惫（常见于英式俚语）。

**例句**  
1. The glass vase shattered into a thousand pieces when it hit the marble floor.  
   （玻璃花瓶掉到大理石地板上，碎成了千百片。）  
2. The sudden news of his dismissal shattered all his career plans.  
   （他被解雇的突发消息，粉碎了他所有的职业规划。）  
3. The explosion shattered the quiet of the night, sending residents running into the streets.  
   （爆炸声划破了夜晚的宁静，居民们纷纷跑到街上。）  
4. After running the marathon, I was absolutely shattered and collapsed on the grass.  
   （跑完马拉松后，我彻底累垮了，瘫倒在草地上。）  
5. The betrayal by her closest friend shattered her trust in people.  
   （最亲密的朋友的背叛，使她对他人的信任彻底破灭。）

**联想记忆**  
- 谐音法：发音近似“沙特”，想象沙子捏成的雕像被一拳打碎，声音“沙——特——”地散落一地。  
- 场景法：回忆电影中玻璃窗被子弹击中的瞬间——裂纹以冲击点为中心放射，伴随尖利声响，这就是 *shatter* 的动态形象。  
- 词根链接：同源词 *scatter*（分散）暗示碎片飞溅的方向，而 *shatter* 侧重结果（成为碎片）。  
- 肢体记忆：双手握拳猛地向两侧张开，同时发“shatter”音，模拟物体炸裂时能量向外释放的动作。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('scatter', '散布  
分散', '**词源**  
源自中古英语 *scateren*，可能源自古英语 *sceaterian*（散开、分裂），与古诺尔斯语 *skatra*（碎片）同源。原义为“使碎片飞散”，后引申为“使人群或物体向不同方向分散”。  

**发音**  
英 /ˈskætə(r)/ 美 /ˈskætər/  
发音技巧：重音在第一音节，/sk/ 连读时保持清辅音爆破，/æ/ 为短元音（类似“爱”短促音），末尾 /ə(r)/ 轻读，美音中 /r/ 需卷舌。  

**含义**  
1. 使分散：使人或物朝不同方向分开  
2. 撒播：将细小物体（如种子、纸屑）随意抛洒  
3. 驱散：迫使聚集的人群或动物离开  
4. 物理散射：使光线、声波等向不同方向偏转  

**例句**  
1. The wind **scattered** the leaves across the lawn.（风把叶子吹散到草坪各处。）  
2. She **scattered** flower seeds along the garden path.（她沿着花园小径撒下花种。）  
3. Police used tear gas to **scatter** the protestors.（警方用催泪瓦斯驱散抗议人群。）  
4. The prism **scatters** white light into a rainbow.（棱镜将白光色散成彩虹。）  
5. His belongings were **scattered** all over the room.（他的物品散落了一屋子。）  

**联想记忆**  
- **拆解谐音**：s（散）+ cat（猫）+ ter（特）→ 想象“特别散乱的猫群”突然受惊，四处逃窜。  
- **视觉画面**：Scatter 类似 “skater”（滑冰者），滑冰者在冰面上突然摔倒，碎片“飞散”一地。  
- **词根关联**：同源词 *scatterbrain*（注意力分散的人），可联想“脑子像被撒开的米粒”。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('plummet', '铅锤坠  
测深器  
铅垂线  
铅锤  
重垂线', '**1. 词源与原型**  
- **词源**：来自拉丁语 *plumbum*（铅），因铅坠常用于测量水深或悬挂作垂直基准，后引申为“垂直落下”。  
- **原型**：plummet（动词/名词）  
- **变形**：  
  - 动词：plummet（原形） → plummeted（过去式） → plummeting（现在分词） → plummets（第三人称单数）  
  - 名词：plummet（铅坠；骤降） → plummets（复数）  
  - 无形容词/副词形式，常用分词作定语（如 *plummeting prices*）。  

**2. 发音**  
- **英式音标**：/ˈplʌm.ɪt/  
- **美式音标**：/ˈplʌm.ɪt/  
- **发音技巧**：重音在首音节；“pl”为双唇爆破接舌边音，“um”发 /ʌm/（类似“啊姆”的短音），“met”结尾轻而短，/ɪt/ 如“伊特”的弱读。  

**3. 含义**  
1. **动词（暴跌/骤降）**：尤指数值、价格或水平在短时间内急剧下降。  
2. **动词（垂直坠落）**：物体不受控地从高处垂直掉下。  
3. **名词（铅坠/测深锤）**：绑在绳索上用于测量水深的铅制重物。  
4. **名词（骤降）**：突然且大幅的下跌或下落。  

**4. 例句**  
- **动词（数值）-股价**：The company’s stock price **plummeted** after the scandal broke. （丑闻曝光后，该公司股价暴跌。）  
- **动词（物理坠落）-鸟**：The injured bird **plummeted** to the ground from the tree. （受伤的鸟从树上笔直坠落到地面。）  
- **动词（抽象）-声誉**：His reputation **plummeted** following the leaked emails. （邮件泄露后，他的声誉一落千丈。）  
- **名词（具体）-工具**：The fisherman used a **plummet** to check the depth of the lake. （渔夫用铅坠测量湖的深度。）  
- **名词（抽象）-数据**：The graph showed a sharp **plummet** in sales during winter. （图表显示冬季销售额出现骤降。）  

**5. 联想记忆**  
- **视觉联想**：想象一个铅球（*plumb*）从空中垂直掉进水里，溅起水花——动作就是 *plummet*。  
- **谐音助记**：读作“普拉米特”，可拆解为“普拉（猛拉）米特”——“猛拉扯米（粮食）的特价”，意思是价格被猛拉下来，暴跌。  
- **对比记忆**：*plummet* 像字母 *U* 形跌落的轨迹（从高到低），而 *skyrocket*（如火箭飞升）则相反。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('obscure', '使模糊；使黑暗；使昏暗；隐藏；遮蔽；削弱其清晰、可懂、可读、光辉、美丽或显赫。', '1. 词源与原型  
词源：源自拉丁语“obscurus”，由前缀“ob-”（意为“朝向、覆盖”）与词根“scurus”（与“scutum”盾牌相关，引申为“阴影、黑暗”）组合而成，字面意思为“被覆盖在阴影之下”。  
原型：obscure（形容词/动词）  
变形：obscured（过去式/过去分词）、obscuring（现在分词）、obscurer（比较级）、obscurest（最高级）、obscurely（副词）、obscurity（名词，意为“晦涩、无名”）、obscuration（名词，意为“遮蔽、模糊”）。  

2. 发音  
英式音标：/əbˈskjʊə(r)/  
美式音标：/əbˈskjʊr/  
发音技巧：重音在第二音节“skjʊə”上；注意“b”后紧跟“sk”，需连读成轻微的爆破音；“ʊə”为双元音，由“ʊ”滑向“ə”，嘴唇从收圆到微张。美音中“r”需卷舌。  

3. 含义  
1. 形容词 - 晦涩难懂的：因不被广泛理解或表达不清晰而难以掌握。  
2. 形容词 - 不著名的、无名的：指人或事物缺乏知名度或重要性。  
3. 形容词 - 昏暗的、模糊不清的：因光线不足或轮廓模糊而难以看清。  
4. 动词 - 使模糊、遮蔽：通过覆盖或掩盖使变得不清晰或难以理解。  
5. 动词 - 使失色、掩盖：比另一事物更突出从而使其显得不重要。  

4. 例句  
1. The professor’s explanation was so obscure that none of the students could follow it.  
2. He was an obscure poet, known only to a handful of literary scholars.  
3. The path through the forest became obscure as the sun set behind the mountains.  
4. The fog obscured the entire city skyline, leaving only a gray haze.  
5. Her brilliant performance obscured the efforts of the rest of the team.  

5. 联想记忆  
技巧：将“obscure”拆解为“ob-”（覆盖） + “scure”（谐音“死酷”，想象“酷”到被阴影覆盖）。  
联想：想象一个昏暗的角落里，一位“死酷”的冷门歌手（obscure）戴着兜帽，歌词模糊不清（obscure），连粉丝都记不住名字（obscurity）。  
助记口诀：Ob加scure，黑暗遮住；冷门难懂，全被模糊。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('vigilant', '警惕  
警觉  
戒备', '## 词源与原型
词根：来自拉丁语“vigil”（清醒、警觉），同源词有“vigil”（守夜）、“vigilance”（警惕性）。  
后缀：-ant 为形容词后缀，表示“具有…性质的”。  
原型：vigil（n. 守夜，监视）  
变形：  
- vigilance（n. 警惕，警戒）  
- vigilantly（adv. 警惕地）  
- vigil（n. 守夜，监视）  
- vigilante（n. 义务警员）  

## 发音
音标：英 /ˈvɪdʒ.ɪ.lənt/，美 /ˈvɪdʒ.ə.lənt/  
发音技巧：重音在第一个音节“vig”，其中“vi”发短元音/ɪ/，“gi”发/dʒ/音（类似“知”的声母），“lant”中“l”清晰发音，末尾“t”轻读不吞音。注意与“violence”（暴力）区分开端音节。  

## 含义
1. 警惕的；警觉的：指对潜在危险或困难保持高度关注和准备状态。  
2. 机警的：形容人观察力敏锐，不易被欺骗或偷袭。  

## 例句
1. Security guards must remain **vigilant** against any suspicious activity.  
2. The mother was **vigilant** about her toddler’s safety near the pool.  
3. A **vigilant** driver scanned the road for pedestrians in the rain.  
4. The watchdog’s **vigilant** bark alerted the family to the intruder.  
5. In cybersecurity, being **vigilant** means monitoring networks for abnormal data traffic.  

## 联想记忆
- 词根拆分法：“vigil”（守夜） + “ant”（蚂蚁）→ 想象一只蚂蚁在夜里守夜，眼睛睁得大大的，时刻警惕天敌。  
- 谐音法：“vigilant”音似“威鸡兰特”→ 威武的鸡（公鸡）在田野里警惕地巡视，防备狐狸偷袭。  
- 场景联想法：想起电影中保安夜间持手电筒巡逻的画面，动作缓慢却目光锐利——就是**vigilant**的状态。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('manacle', '手铐  
腕锁  
连环  
镣铐  
(引申)脚镣  
限制  
自由', '**词源与原型**
词源：源自拉丁语 **manicula**（小手），是 **manus**（手）的指小形式，后经古法语 **manicle** 进入英语，原指“手铐”。词根 **man-** 表示“手”，**-acle** 为工具/事物后缀，核心意象为“束缚手的东西”。  
原型：**manacle**  
变形：  
- 名词复数：**manacles**（镣铐）  
- 动词：**manacle**（给……戴镣铐，束缚）  
- 动词过去式/分词：**manacled**  
- 现在分词：**manacling**  
- 形容词：**manacled**（被束缚的）  
- 副词：无常见派生形式，可使用 **manacledly**（罕见）表达“被束缚地”  

**发音**
音标：英音 /ˈmæn.ə.kəl/  美音 /ˈmæn.ə.kəl/  
发音技巧：三音节，重音在首音节 **ˈman-**，发音类似“曼”；中间 **-ə-** 是弱读短元音，类似“呃”；结尾 **-kəl** 发音清晰但不重读，类似“抠”。连读时注意 /k/ 不吞音。常见错误：误读为四音节或重音后移。

**含义**
1. **名词**：手铐、脚镣：一种用于束缚手腕或脚踝的金属器具，通常成对使用。  
2. **动词**：给……戴上镣铐：指用镣铐物理限制某人四肢的行动。  
3. **动词**（比喻义）：束缚、限制：用于抽象语境，指权力、规则或处境对自由、行动的强烈约束。  

**例句**
1. The prisoner was led into the courtroom, **manacles** clanking with every step.  
（囚犯被带进法庭，每一步手铐都叮当作响。）  
2. The guards **manacled** the suspect before escorting him to the van.  
（警卫在押送���犯上车前给他戴上了手铐。）  
3. Strict regulations **manacle** the creative freedom of young artists.  
（严格的规章制度束缚了年轻艺术家的创作自由。）  
4. She felt **manacled** by the demands of her high-pressure job.  
（她感到自己被高压工作的要求束缚住了。）  
5. Historical records show ancient slaves were often **manacled** in pairs.  
（历史记录显示，古代奴隶常被两人一组戴上镣铐。）  

**联想记忆**
记忆技巧：拆解单词——**man**（男人）+ **acle**（音似“艾蔻”），联想为“一个男人（man）被手铐（manacle）困住后，哭着喊‘哎哟（acle）’”。  
更高效法：词根 **man-** = hand（手），**acle** 像 **icicle**（冰柱）的尾巴，想象“手上挂着冰柱般的镣铐”。  
情景联想法：电影《辛德勒的名单》中囚犯戴的金属镣铐，与 **manacle** 的冰冷感完美对应。或回忆字母形状——单词中间有 **nac**，可看作“nail（钉子）+ ac（酸）”，生锈的镣铐又硬又腐蚀皮肤。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('brink', '边缘，边沿，陡峭处边界（如悬崖）；岸或边缘。', '**词源与原型**
词源：来自中古英语 **brink**，源自古丹麦语 **brink** 意为“边缘、陡坡”，与古弗里斯兰语 **brenk**（堤岸）同源。原始日耳曼语根 **bren-* 表示“突出、陡峭”，无拉丁或希腊词根，属日耳曼语系核心词汇。
变形：名词（**brink**）无动词或形容词变形；相关短语 **on the brink of**（在…边缘）、**to the brink**（到极限）。无副词形式，派生词 **brinkmanship**（边缘政策，名词）指冒险将局势推向危机边缘的策略。
**发音**
英式音标：/brɪŋk/；美式音标：/brɪŋk/。发音技巧：先发 **br-** 爆破音，双唇闭合后爆破，舌尖抵上齿龈；**-i-** 发短元音 /ɪ/，类似“比”的短音；**-nk** 为鼻音软腭音 /ŋ/ 结尾，舌后部抬起贴软腭，气流从鼻腔通过，避免发成 /n/ 或 /k/ 的独立音。
**含义**
1. 边缘（尤指悬崖、河岸的陡峭边缘）：指一个物体或地形的**最外沿**，常伴随危险或坠落风险。
2. （喻）濒临、临界点：指某个**重大事件、状态或结果即将发生**的瞬间，通常带有紧张或危险意味。
**例句**
1. The old house stood on the **brink** of a deep ravine, its foundation barely holding. （那座老房子矗立在深谷的**边缘**，地基几乎要塌了。）
2. Climate change has pushed many species to the **brink** of extinction. （气候变化将许多物种推向了**灭绝的边缘**。）
3. With the deadline approaching, we were on the **brink** of giving up when the data finally arrived. （截止日期临近，我们正**濒临**放弃，数据终于到了。）
4. The two nations were on the **brink** of war after the border incident. （边境事件后，两国处于**战争边缘**。）
5. Her reckless spending brought the company to the **brink** of bankruptcy. （她的挥霍无度把公司带到了**破产边缘**。）
**联想记忆**
- 视觉联想：想象一个人站在悬崖**边（brink）**，双脚前就是万丈深渊，后退是安全——**边缘**的危险感立刻浮现。
- 词中词：**brink** 形似 **brittle**（脆弱的）+ **ink**（墨水），联想“脆弱的墨水笔迹走到纸**边缘**，随时断裂”——强化“临界点”概念。
- 谐音记忆：“**布林克**”——谐音“不林克”，联想“树林（林）**边缘（克）**，再走一步就出林”，英语同义词 **edge** 更普通，而 **brink** 带戏剧性“悬而未决”的张力。
- 短语关联：记住 **on the brink of** 等于 **on the verge of**，但 **brink** 更强调“随时可能坠落或爆发”的危机感。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('brew', '冲泡所得  
酿造之物  
饮品（如茶或啤酒）', '**词源与原型**
源自原始日耳曼语 ***breuwaną**（意为“煮沸、发酵”），与古英语 **brēowan** 同源，后演变为中古英语 **brewen**。词根 **brew-** 隐含“通过加热或发酵混合”的核心概念。变形：**brew** (v. 酿造；泡制；策划；n. 酿造物；饮品)；**brewer** (n. 酿造者)；**brewery** (n. 酿造厂)；**brewing** (n. 酿造过程；adj. 正在酿造的)；**brewed** (v. 过去式/分词)。
**发音**
英式音标：/bruː/ ；美式音标：/bruː/。发音技巧：**br** 双唇紧闭后快速弹开，发出爆破音 **/b/** ，舌尖卷起靠近上颚发 **/r/** ，随后**长元音 /uː/** 嘴唇收圆并向前突出，保持舌后部抬高，注意音长充足，避免读成短元音 /ʊ/。
**含义**
1. 酿造（啤酒、麦酒等）：通过发酵、煮沸等工艺制作酒精饮料
2. 冲泡（茶或咖啡）：用热水浸泡茶叶、咖啡粉等提取味道
3. 酝酿（坏事或不祥之事）：指事件、天气或麻烦正在逐渐形成或迫近
4. 泡制饮品：泛指一杯酿造或冲泡好的饮料（如茶、咖啡、啤酒）
**例句**
1. My grandfather used to **brew** his own beer in the basement.（我祖父过去常在地下室自己酿造啤酒。）
2. Would you like me to **brew** a fresh pot of tea for the guests?（需要我为客人们冲泡一壶新茶吗？）
3. A storm is **brewing** off the coast, so all fishing boats have returned to port.（海岸外正在酝酿风暴，所有渔船都已返回港口。）
4. She ordered a dark **brew** at the local café to wake herself up.（她在当地咖啡馆点了一杯浓咖啡来提神。）
5. There’s trouble **brewing** between the two departments over the budget cuts.（两个部门之间因预算削减正在酝酿麻烦。）
**联想记忆**
想象单词 **brew** 像水壶（**b** 像壶嘴，**rew** 像热水声），泡茶时水蒸气上升形成 **B** 形气泡。亦可拆解：**b**（beer 啤酒的开头）+ **rew**（类似“揉”音），揉搓啤酒花进行酿造。关联短语“**Brewing storm**”（酝酿风暴），将“搅拌”动作与“酝酿”结合，画面感强。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('toil', '劳动、工作，尤指艰辛。', '**词源与原型**
词源：源自拉丁语 **tudiculare**（搅拌、剧烈运动），经由古法语 **toiller**（搅拌、弄脏）进入中古英语，最终演变为现代英语 **toil**。核心概念“长时间艰苦劳作”与“搅拌泥土/用力”的意象关联，词根 **tud-**（击打）提示动作的费力度。变形：动词 **toil**（过去式 **toiled**，现在分词 **toiling**，第三人称单数 **toils**），名词 **toil**（不可数），形容词 **toilsome**（费力的，形容词）、**toilworn**（因劳作而疲惫的），副词 **toilsomely**（费力地）。
**发音**
英式音标：/tɔɪl/；美式音标：/tɔɪl/。发音技巧：双元音 **ɔɪ** 发音时，从 **ɔ**（类似“奥”但舌位更低）滑向 **ɪ**（类似“衣”但短促），嘴唇从圆唇到扁平，舌尖轻触下齿；末尾 **l** 是清晰的舌边音，舌尖抵上齿龈，气流从舌侧流出。**toil** 只有一个音节，重音自然落在该音节上。
**含义**
1. **长时间辛苦劳作**：指长时间、高强度地从事体力或脑力工作，强调过程的艰辛与持续。  
2. **艰难跋涉**：指费力地移动或穿越，通常用于描述在恶劣条件下缓慢前进。  
3. **（复数 toils）陷阱、罗网**：古语用法，指困住人或动物的网或圈套，常引申为困境。
**例句**
1. Farmers **toil** in the fields from dawn to dusk during harvest season.（农民在收获季节从早到晚在田里**辛苦劳作**。）  
2. The hikers **toiled** up the steep mountain trail under the scorching sun.（徒步者们顶着烈日**艰难跋涉**，攀爬陡峭的山路。）  
3. She **toiled** over the report for three days, checking every detail.（她为那份报告**辛勤工作**了三天，核对了每一个细节。）  
4. The prisoner was caught in the **toils** of the law after years of crime.（该罪犯多年犯罪后，终于落入了法律的**罗网**。）  
5. He **toiled** away at his desk, trying to meet the project deadline.（他在书桌前**埋头苦干**，试图赶上项目截止日期。）
**联想记忆**
联想记忆法：将 **toil** 拆解为“**to**（去）+ **il**（像‘ill’生病）”——想象自己“带着病痛去干活”，画面感强烈，直接关联“辛苦劳作”；或谐音“拖油瓶”——拖着一个沉重的油瓶（象征负担）费力移动，对应“艰难跋涉”。更高效的记忆：结合同源词 **torture**（折磨），两者共享“用力、扭拉”的核心意象，**toil** 便是“自我折磨般的苦干”。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('overwrought', '过度紧张  
兴奋  
紧张  
愤怒  
焦虑  
不安  
情绪化  
非常不安', '**词源与原型**  
词源：由 **over-**（过度） + **wrought**（古英语过去分词，意为“制造、工作”，源自work的过去分词形式）构成，字面义为“过度工作的”。  
原型：**overwrought**（adj.）  
变形：  
**overwrought**（adj.）  
**overwroughtness**（n.）  

**发音**  
英式 /ˌəʊvəˈrɔːt/ 美式 /ˌoʊvərˈrɔːt/ 发音技巧：重音在第三音节 **-wrought**，注意“ough”在美式中发 /ɔː/，类似“law”的元音，且末尾 **t** 需清晰爆破；英式“over”中/r/弱化，美式需卷舌。  

**含义**  
1. 过度紧张的：形容因压力或激动而精神疲惫、情绪不稳。  
2. 过度修饰的：指文学或艺术风格过于复杂、矫揉造作。  
3. 过度劳累的：指身体因过度工作而疲惫不堪。  

**例句**  
1. After the funeral, she was emotionally **overwrought** and couldn’t speak.  
2. The article’s **overwrought** prose made it difficult to take seriously.  
3. He became **overwrought** from working 16-hour shifts for a week.  
4. The director’s **overwrought** melodrama annoyed the critics.  
5. Her voice was **overwrought** with panic as she called for help.  

**联想记忆**  
拆分法：**over**（过度） + **wrought**（与“wrestle”扭打谐音） → 想象一个人过度扭打在情绪中，导致 **神经质**。  
场景法：联想到莎士比亚戏剧《仲夏夜之梦》中角色因爱而 **overwrought**（情绪崩溃）的夸张表演。  
对比法：近义词 **upset**（一般性不安） vs **overwrought**（更强调“过度”导致的失控状态）。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('languid', '缺乏热情  
精力不足  
虚弱无力  
萎靡不振  
因倦怠垂  
因乏力垂', '**1. 词源与原型**
词根：**langu-** 源自拉丁语 **languere**，意为“虚弱、倦怠、失去活力”。**-id** 为形容词后缀，表示“具有…性质的”。
原型：**languid**（形容词）
变形：
**languid**（adj.）
**languidly**（adv.）
**languidness**（n.）
**languish**（v. 凋萎、渴望）
**languor**（n. 倦怠、沉闷）

**2. 发音**
音标：英 /ˈlæŋ.ɡwɪd/  美 /ˈlæŋ.ɡwɪd/
发音技巧：首音节 **lan-** 发 **/læŋ/**，舌后部抬起抵软腭发鼻音 **ŋ**，类似“朗”但张口更扁；第二音节 **-guid** 发 **/ɡwɪd/**，**ɡw** 为唇化软腭爆破音，类似“古”+“威”的连读，注意不要漏掉 **w** 音。

**3. 含义**
1. **倦怠的**：因缺乏能量或兴趣而表现出缓慢、无力的状态。
2. **慵懒的**：带有一种从容、不紧不慢的优雅感，多形容动作或姿态。
3. **萎靡不振的**：指环境、气氛或精神上的沉闷与缺乏活力。

**4. 例句**
1. *After a heavy meal, he felt **languid** and unwilling to move.*（饱餐一顿后，他感到**倦怠**，不想动弹。）
2. *She stretched her arms with a **languid** grace, like a cat waking from a nap.*（她**慵懒而优雅**地伸展手臂，像一只刚从午睡中醒来的猫。）
3. *The heat of the afternoon made the whole city seem **languid** and drowsy.*（午后的炎热让整个城市显得**萎靡不振**、昏昏欲睡。）
4. *He spoke in a **languid** drawl, as if every word cost him effort.*（他用一种**无精打采**的拖腔说话，仿佛每个字都耗费了力气。）
5. *The **languid** river barely rippled under the still air.*（在静止的空气下，那条**迟缓的**河流几乎不起波澜。）

**5. 联想记忆**
**记忆技巧**：分解为 **lan**（懒）+ **guid**（引导）→ “懒到需要引导才动”→ 形容**慵懒倦怠**的状态。
**谐音法**：**懒鬼的**（languid → “懒鬼的”谐音）→ 懒鬼总是**无精打采**。
**场景联想**：夏日午后，你躺在沙发上，四肢**沉重**（languid），连抬手拿遥控器的力气都没有，像被热浪抽走了筋骨。这个画面中的感觉就是 **languid**。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('neglect', '忽视行为', '**词源与原型**  
词源：源自拉丁语 **neglegere**，由 **neg-**（不）和 **legere**（选择、收集）组成，原义为“不去挑选、忽视”。  
原型：**neglect**（动词/名词）  
变形：  
**neglected**（形容词，被忽视的）  
**neglectful**（形容词，疏忽的、不关心的）  
**negligent**（形容词，疏忽的、渎职的，较正式）  
**negligence**（名词，疏忽、玩忽职守）  
**neglectfully**（副词，疏忽地）  

**发音**  
英音：/nɪˈɡlekt/，美音：/nəˈɡlekt/  
发音技巧：重音在第二音节 **-glect**；首音节弱读为 **/nɪ/** 或 **/nə/**，嘴唇放松；**g** 发 /ɡ/ 音，不送气；**lect** 发 /lekt/，**l** 舌尖抵上颚，**e** 短音 /e/，尾音 **t** 清晰但不爆破。  

**含义**  
1. **忽视、疏忽**：指未能给予某人或某事应有的关注或照顾。  
2. **遗漏、未做**：指故意或无意地没完成应尽的职责或任务。  
3. **（名词）忽略、被忽视的状态**：指被冷落或无人照管的情况。  

**例句**  
1. Parents should not **neglect** their children’s emotional needs.  
2. He **neglected** to lock the door, and the house was burgled.  
3. The garden fell into a state of **neglect** after the owner moved away.  
4. Long-term **neglect** of your health can lead to serious illness.  
5. The report highlighted the **neglect** of rural education in the region.  

**联想记忆**  
- **拆解记忆**：**neg-**（否定） + **lect**（= **legere** 选择） → “不选择”→ 不去管，即 **忽视**。  
- **谐音联想**：“你搁累了”→ 你把它搁在那儿不管，因为太累了，结果 **neglect**（疏忽）了。  
- **场景记忆**：想象一个 **neglected**（被忽视的）玩具熊被丢在角落，沾满灰尘 —— **neglect** 就是“冷落、不关注”。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('amplifier', '放大器  
增强物  
扩大器  
强化剂  
增能器', '### 词源与原型
- **词源**：源自拉丁语 **amplificare**（扩大），由 **amplus**（大的，广阔的）+ **facere**（做，制造）组合而成。进入英语后通过法语 **amplifier** 定型。
- **原型**：**amplifier**
- **变形**：
- **n.** **amplifier**（扩音器，放大器）
- **v.** **amplify**（放大，详述）
- **n.** **amplification**（扩大，详述）
- **adj.** **amplified**（放大的，增强的）
- **adj.** **ampliative**（扩大的，扩充的）

### 发音
- **英式音标**：/ˈæmplɪfaɪə(r)/  
- **美式音标**：/ˈæmplɪfaɪər/  
- **发音技巧**：重音在第一个音节 **ˈæm**；**pl** 发清晰，舌尖抵上齿龈后弹开；**i** 发短元音 /ɪ/；**faɪ** 中的 **a** 双元音需突出，类似“爱”的发音；**ər** 卷舌（美式）或不卷舌（英式）。

### 含义
1. **放大器**：用于增强电信号（如声音、电流）的电子设备。
2. **扩音器**：特指将音频信号放大以推动扬声器的装置。

### 例句
1. The guitarist plugged his instrument into the **amplifier** to make the sound fill the entire arena.  
2. This **amplifier** can boost a weak radio signal from hundreds of miles away.  
3. Without a proper **amplifier**, the microphone’s output is too quiet for the auditorium.  
4. Scientists use a specialized **amplifier** to measure tiny changes in voltage.  
5. He adjusted the **amplifier**’s gain knob until the music was loud but clear.

### 联想记忆
- **词根联想法**：**am**（像“大”的中文拼音“大”的缩写）+ **plif**（近似 **plus** 更多）= 让东西变得更大的机器。
- **场景联想法**：想象一只小蚂蚁对着麦克风说话，声音只有蚊子般大，把它放进 **amplifier** 里再出来，声音变大成狮子吼——**放大器** 就是“声音的健身教练”。
- **谐音记忆**：“安普来法” → 安心普及声音扩大的方法。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('denote', '指示；标记', '**词源与原型**
- **词源**：源自拉丁语 **denotare**，由 **de-**（向下、完全） + **notare**（标记、指示）组成，本义为“标记出来、明确指示”。
- **原型**：**denote**（动词原形）
- **变形**：
**denotes**（第三人称单数）
**denoted**（过去式/过去分词）
**denoting**（现在分词）
**denotation**（名词，意为“指示、符号的外延意义”）
**denotative**（形容词，意为“指示的、外延的”）
**denotatively**（副词，意为“指示性地”）  

**发音**
- **音标**：英 /dɪˈnəʊt/  美 /dɪˈnoʊt/
- **发音技巧**：重音在第二音节 **-note**。开头 **de-** 读作 /dɪ/，短促轻快；**-note** 的英音为长元音 /əʊ/（类似“欧”），美音为双元音 /oʊ/（类似“欧乌”），舌尖不触上颚，结尾 **t** 清晰爆破，不拖音。  

**含义**
1. 表示、意指：用符号、词语或标志来指示或代表某事物。
2. 意味着、表明：作为某事存在的标志或迹象。
3. 逻辑学/语言学中指外延意义：**denote** 指词语直接指向的对象集合，区别于 **connote**（内涵意义）。  

**例句**
1. The red traffic light **denotes** that drivers must stop.  
2. In mathematics, the symbol “∞” **denotes** infinity.  
3. His sudden silence **denotes** deep embarrassment.  
4. The term “dog” **denotes** a species of domestic animal, but it can **connote** loyalty or friendship.  
5. An asterisk in the text **denotes** a footnote.  

**联想记忆**
- **联想拆分**：**de**（向下）+ **note**（笔记、标记） → 向下做标记 → 把某个意思“标记”出来 → 即“表示、指示”。
- **谐音记忆**：de-note → “弟诺特”，可联想为：“弟弟（弟）承诺（诺）特别（特）的事” → 弟弟发誓说“我**表示**一定做到”。
- **对比记忆**：与 **connote**（隐含、内涵）对照。**denote** 是“直接表面意思”，如“玫瑰**表示**爱情”；**connote** 是“附加暗示的意思”，如“玫瑰**暗含**浪漫情感”。记住 de- 表示“向下彻底标记”，所以是字面意义。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('ostensible', 'Apparent, evident; meant for open display.', '### 词源与原型
**词源**：来自拉丁语 *ostendere*（展示、显露），由 *ob-*（在前、朝向）+ *tendere*（伸展）组成，字面意为“放在前面展示”，引申为“表面上的、声称的”。  
**原型**：*ostensible*（adj.）  
**变形**：  
*ostensibly*（adv.）  
*ostensibility*（n.）  
*ostensive*（adj.，同源但侧重“直接展示的”）  
*ostensively*（adv.）  

### 发音
**音标**：英 /ɒˈstensəbl/；美 /ɑːˈstensəbl/  
**技巧**：重音在第二音节 **sten**，读作 /sten/，注意 **o** 在英式英语中发短音 /ɒ/，在美式英语中发长音 /ɑː/；末尾 **-ible** 读作 /əbl/，舌尖轻触上齿龈，快速带过。

### 含义
1. **表面上的，假装的**：指事物声称或被表现得像是某事，但实际可能并非如此。  
2. **明显的，可见的**：指事物被公开显示或声称，带有“一眼看去”的意味（较少用，且常与“实际”对比）。

### 例句
1. His **ostensible** reason for leaving was a family emergency, but everyone knew he had quit out of frustration.  
2. The charity’s **ostensible** goal is to help the poor, yet most funds go to administrative costs.  
3. She took the job with the **ostensible** aim of gaining experience, though secretly she wanted the relocation bonus.  
4. The treaty was signed for the **ostensible** purpose of peace, while both sides continued amassing weapons.  
5. Under the **ostensible** leadership of the manager, the team actually functioned via a hidden committee.

### 联想记忆
**记忆技巧**：拆解为 **ost-**（联想“哦，在舞台上”，表演）+ **-ensible**（类似“sensible”合理的），合为“表面合理的表演”——即“表面上的”。  
**联想场景**：想象一场魔术表演，魔术师把手帕放在桌上（**ostendere**“展示”），声称手帕会消失，但实际是藏在了袖子里——这个“声称”就是 **ostensible**。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('fastidious', '过分讲究  
要求严苛  
苛求细节  
尤其整洁  
尤其洁净', '**词源与原型**  
源自拉丁语 **fastīdiōsus**（厌恶的，挑剔的），由 **fastīdium**（厌恶，反感）构成，其中 **fastus**（傲慢）与 **taedium**（厌倦）结合。  
**单词原型**：fastidious（adj.）  
**变形**：  
fastidiously（adv.）  
fastidiousness（n.）  
fastidiousness（n. 挑剔，讲究）  

**发音**  
音标：英 /fæˈstɪdiəs/ 美 /fæˈstɪdiəs/  
发音技巧：重音在第二音节 **-sti-**；注意 **-di-** 发短元音 /ɪ/，末尾 **-ous** 发 /əs/；可分解为 **fas·ti·di·ous** 连读，避免吞音。  

**含义**  
1. 一丝不苟的，挑剔的：对细节或标准要求极其严格，难以满足。  
2. 爱整洁的，讲究的：对清洁、秩序或外表有极高要求。  
3. 难侍候的（尤指对食物、环境）：因过度敏感而不易取悦。  

**例句**  
1. The chef is **fastidious** about the freshness of every ingredient. （这位厨师对每种食材的新鲜度都**一丝不苟**。）  
2. She maintained a **fastidious** wardrobe, ironing even her socks. （她保持着**讲究**的衣橱，连袜子都要熨烫。）  
3. His **fastidiousness** made him a brilliant editor but a difficult roommate. （他的**极度挑剔**让他成为出色的编辑，却是个难相处的室友。）  
4. The bacteria can only survive in a **fastidious** culture medium with precise pH and temperature. （这种细菌只能在具有精确pH值和温度的**严格**培养基中生存。）  
5. Stop being so **fastidious**; perfection is the enemy of progress. （别这么**吹毛求疵**了；完美是进步的敌人。）  

**联想记忆**  
**谐音法**：想象“**法斯提迪厄斯**” → 一个对法律（法）细节（斯提）极度执着的人，连“地”（di）上的“厄”（厄运）灰尘都不能容忍。  
**词根联想法**：**fasti-**（厌恶）+ **-dious**（充满…的）→ 对不完美充满厌恶 → 挑剔。  
**场景记忆**：想象一位追求极致的米其林大厨，用镊子摆盘——他 **fastidious** 到连一道菜里香菜的摆放角度都要统一。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('perturb', '打扰', '**词源与原型**  
词源：源自拉丁语 *perturbare*，由前缀 **per-**（完全、彻底）和词根 **turbare**（扰乱、混乱）组成，本义为“彻底搅乱”。  
原型：**perturb**（动词）  
变形：  
**perturbed**（形容词，心烦意乱的）  
**perturbing**（形容词，令人不安的）  
**perturbation**（名词，扰动、不安）  
**perturbedly**（副词，慌乱地）  

**发音**  
音标：英 /pəˈtɜːb/ 美 /pərˈtɜːrb/  
发音技巧：重音在第二音节 **turb**，第一个音节 **per** 发轻弱音 /pə-/ 或 /pər-/，结尾 **b** 需清晰双唇闭合爆破。  

**含义**  
1. 使烦恼/不安：使某人感到焦虑、担忧或内心失衡。  
2. 扰乱（系统、秩序等）：干扰原本平稳的状态或过程。  
3. 物理学/天文学 扰动：因外力影响使轨道或运动轨迹发生微小偏离。  

**例句**  
1. The sudden change in policy **perturbed** the entire workforce.  
（政策的突然变化让全体员工感到不安。）  
2. A minor noise can **perturb** the delicate balance of the experiment.  
（微小的噪音就会扰乱实验的精密平衡。）  
3. The astronomer observed that the planet''s orbit was slightly **perturbed** by a nearby star.  
（天文学家观测到这颗行星的轨道因附近恒星而受到轻微扰动。）  
4. She was deeply **perturbed** by his mysterious disappearance.  
（她因他的神秘失踪而深感不安。）  
5. Do not let trivial matters **perturb** your peace of mind.  
（别让琐事扰乱你的内心平静。）  

**联想记忆**  
**拆解**：**per**（每个）+ **turb**（搅动）→ 把每件事都搅乱 → 让人心烦意乱。  
**谐音**：“怕特伯” → 怕特别糟糕的事情发生 → 焦虑不安。  
**图像联想法**：想象一杯平静的水被一根棍子 **彻底搅动**（per- + turb），水面瞬间变得混乱，就像内心被扰乱的状态。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('perennial', '多年生植物  
全年存活  
生存两季以上', '**词源与原型**  
- **词源**：源自拉丁语 **perennis**，由 **per-**（贯穿）+ **annus**（年）组合，意为“贯穿全年的”或“持续的”。  
- **原型**：**perennial**（形容词/名词）  
- **变形**：  
**perennially**（副词）  
**perenniality**（名词，极少用）  
**perennial**（形容词：多年生的/持久的；名词：多年生植物）  

**发音**  
- **音标**：英 /pəˈreniəl/，美 /pəˈreniəl/  
- **发音技巧**：重音在第二音节 **-ren-**，读作 **/ren/**，注意 **-ennial** 结尾的 **-ial** 发音为 /iəl/，双唇微张，舌尖抵下齿。  

**含义**  
1. **持久的**：形容事物持续存在或反复出现，不会很快结束。  
2. **多年生的**：指植物生命周期超过两年，年复一年生长。  
3. **永恒的**：强调长期性，常用于抽象概念（如问题、挑战）。  

**例句**  
1. The debate over education reform is a **perennial** issue in politics.  
（关于教育改革的争论是政治中一个**持久**的问题。）  
2. **Perennial** flowers like peonies bloom every spring without replanting.  
（像牡丹这样的**多年生**花卉无需重新种植，每年春天都会开花。）  
3. Her optimism seemed **perennial**, even in the face of setbacks.  
（她的乐观似乎是**永恒的**，即使在挫折面前也是如此。）  
4. Climate change poses a **perennial** challenge to global agriculture.  
（气候变化对全球农业构成了一个**持久的**挑战。）  
5. The garden is filled with **perennials** that return year after year.  
（花园里种满了每年都会重新生长的**多年生植物**。）  

**联想记忆**  
- **记忆技巧**：拆分词根 **per-**（贯穿）+ **ennial**（与 year 相关）→ “贯穿全年”即**持久**；想象一株植物（如玫瑰）每年重复开花，永不休止。  
- **联想方法**：  
  - 与 **annual**（一年生的）对比：**annual** 仅生存一年，**perennial** 则“年复一年”。  
  - 谐音“**跑累呢**”，反复“跑”（持续）到“累呢”（长久），对应“持久的”。  
  - 记短语：“**永久**的 **perennial** 植物” → 把 **p** 视为“plant”（植物），结合 **annual** 记忆。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('vogue', '流行风尚', '**词源与原型**
词源：源自法语的 **vogue**（意为“划船、潮流”），最初指“在波浪上漂浮”，后引申为“流行趋势”。词根 **vog-** 与拉丁语 **vehere**（意为“运送、移动”）相关，暗示“事物被传播”的概念。
原型：**vogue**（名词/动词/形容词）
名词变形：**vogue**（流行、时髦）
动词变形：**vogue**（使流行、风行）——较少单独使用，通常作为名词派生
形容词变形：**voguish**（时髦的、流行的）
副词变形：**voguely**（时髦地、流行地）

**发音**
英式音标：/vəʊɡ/  美式音标：/voʊɡ/
发音技巧：双唇微收，牙齿轻触下唇发 **v** 音，然后舌根抬起，圆唇发 **əʊ/voʊ** 的滑动音，结尾 **ɡ** 为不送气软腭爆破音。

**含义**
1. 名词：流行、风尚 —— 指特定时期或群体中普遍流行的事物或风格。
2. 名词：时髦、时尚 —— 尤指服装、艺术或行为方式上的最新潮流。
3. 形容词（in vogue）：流行的、风行一时的 —— 形容某事物正被广泛接受或追捧。

**例句**
1. **Long skirts** are back in **vogue** this season.（长裙本季再次流行。）
2. The magazine *Vogue* has chronicled fashion trends for over a century.（《Vogue》杂志记录了超过一个世纪的时尚潮流。）
3. His minimalist style is **vogue** among young professionals.（他的极简风格在年轻专业人士中很流行。）
4. The term "sustainability" has come into **vogue** recently.（“可持续性”这一术语最近成了流行词。）
5. She always follows the **vogue** in **voguish** accessories, but never loses her own identity.（她总是追逐时髦配饰的潮流，但从未失去自我。）

**联想记忆**
记忆技巧：将 **vogue** 拆解为 **V**（胜利手势） + **ogue**（音似“哦哥”），想象一个人比着“V”字手势说“哦哥，这波**潮流**赢麻了！”
联想方法：与 **fashion** 同义，但 **vogue** 更强调“风行一时”的动态感。可关联**Vogue杂志**标志——一个穿**时髦**裙子的女性剪影，每次看到这个标志就想起“**vogue** = **流行**”。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('responsive', '回答、回复或响应', '**词源与原型**
词根：**re-**（向后、再次）+ **spons**（承诺、回应）+ **-ive**（形容词后缀，表示“有...性质的”），字面义为“能够回应的”。
原型：**responsive**（adj.）
变形：
**responsively**（adv.）
**responsiveness**（n.）
**unresponsive**（adj.）
**respond**（v.）
**response**（n.）

**发音**
英式音标：/rɪˈspɒnsɪv/；美式音标：/rɪˈspɑːnsɪv/。重音在第二音节 **-spon-**；注意元音 **o** 在英式发短元音 **ɒ**，美式发长元音 **ɑː**；结尾 **-ive** 读作 **ɪv**，舌尖轻抵上齿龈。

**含义**
1. 反应迅速的：对外界刺激或询问能快速给出反馈。
2. 积极响应（治疗/管理）：指疾病或问题对特定措施有良性反应。
3. 富有同情心的：能敏锐感知他人需求并做出体贴回应。
4. （技术）响应式的：指界面或系统能根据用户操作即时调整。

**例句**
1. The company’s **responsive** customer service team resolved my issue within minutes.
2. Her cancer was **responsive** to the new chemotherapy drug, showing significant shrinkage.
3. A **responsive** teacher notices when a student is struggling and adjusts the lesson accordingly.
4. The website design is fully **responsive**, so it looks perfect on both phones and laptops.

**联想记忆**
将 **responsive** 拆解为 **re**（重复）+ **spons**（与“sponge海绵”谐音）+ **ive**（形容词）：想象一块海绵 **（spons）** 反复 **（re）** 挤压后能立刻吸满水，以此象征“快速回应”。也可联想英文短语 **“respond with a sponge”** ——听到问题立刻像海绵吸水一样给出反馈，强调速度和敏锐。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('avert', '避开', '**词源与原型**  
拉丁词根 **a-**（离开） + **vert**（转）→ 转开视线或方向，避免接触。  
- **原型**：avert（动词）  
- **变形**：  
**averted**（过去式/过去分词/形容词）  
**averting**（现在分���）  
**avertable**（形容词，可避免的）  
**avertible**（形容词，可回避的）  
**averter**（名词，避免者/预防物）  

**发音**  
英式音标：/əˈvɜːt/  
美式音标：/əˈvɜːrt/  
发音技巧：重音在第二音节，**a-** 读短弱音/ə/，**-vert** 读长音/vɜːt/，舌尖轻触上齿龈后，振动声带。

**含义**  
1. **避免，防止**：采取措施阻止某事（尤指坏事）发生。  
2. **转移（目光、思想等）**：将视线或注意力从某物上移开，通常因厌恶或不愿面对。  

**例句**  
1. The quick evacuation **averted** a major disaster.  
（快速疏散避免了一场重大灾难。）  
2. She **averted** her eyes from the gruesome scene.  
（她将目光从那可怕的场景上移开。）  
3. Diplomats worked hard to **avert** an armed conflict.  
（外交官们努力避免武装冲突。）  
4. He tried to **avert** the conversation away from politics.  
（他试图将对话从政治上转移开。）  
5. Regular maintenance can **avert** costly repairs later.  
（定期维护可避免日后昂贵的维修。）

**联想记忆**  
- **词根联想法**：**a-**（离开） + **vert**（转）→ 把危险“转开”，即“避免”；把目光“转走”，即“转移视线”。  
- **谐音记忆**：“饿沃特”→ 赶紧把饿狼引向沃特（水），以免它攻击你。  
- **场景记忆**：想象看到恐怖画面，你迅速 **avert**（转开）目光；或开车时急打方向盘 **avert**（避免）撞到行人。  
- **同义词群**：**prevent**（预防，强调行动阻止）、**avoid**（避开，强调主动远离）、**divert**（转移，强调方向改变）。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('overt', '公开  
不隐瞒  
或秘密', '**词源与原型**
- 词源：源自拉丁语 **aperire**（打开），经由古法语 **overt**（打开的，公开的）进入英语，与 **cover**（覆盖）相对，字面意为“未覆盖的，公开的”。
- 原型：overt（形容词）
- 变形：
**overt**（adj. 公开的，明显的）
**overtly**（adv. 公开地，明显地）
**overtness**（n. 公开，明显）
**covert**（adj. 隐蔽的，秘密的；反义词）

**发音**
- 音标：英 /ˈəʊvɜːt/，美 /oʊˈvɜːrt/
- 发音技巧：英式重音在首音节，读作 **OH-vert**，美式重音在第二音节，读作 **oh-VURT**；注意结尾的 **-t** 要清晰爆破，不要吞音。

**含义**
1. 公开的：指行为、态度等不加以隐藏，明显可见或易于察觉。
2. 明显的：形容某事物清晰可辨，无需猜测或推断。

**例句**
1. The government’s **overt** support for the policy surprised many opponents.（政府对这项政策的**公开**支持让许多反对者感到惊讶。）
2. Her **overt** hostility made the meeting awkward for everyone.（她**明显的**敌意让会议气氛尴尬。）
3. In contrast to the **covert** operations, the military launched an **overt** assault on the enemy base.（与隐蔽行动不同，军方对敌方基地发动了**公开**攻击。）
4. The advertisement contained **overt** references to competitors’ flaws.（这则广告包含对竞争对手缺点的**明显**指涉。）
5. His **overt** nervousness betrayed his lack of confidence before the speech.（他**明显的**紧张暴露了演讲前的缺乏自信。）

**联想记忆**
- 记忆技巧：将 **overt** 拆解为 **o**（像张开的口） + **vert**（源自 **verte**，意为“转”），想象一个人把原本遮盖的东西“转开”，露出内幕，即“公开的”。
- 联想方法：与反义词 **covert**（秘密的，隐蔽的）成对记忆——**overt** 是“打开天窗说亮话”（o-像打开，vert像打开的动作），**covert** 是“藏在角落”（co-像角落，vert像遮盖）。通过对比强化记忆。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('mediate', '调解分歧  
或促和解  
于冲突方之间', '### 词源与原型
- **词源**��源自拉丁语 **mediatus**（“处于中间”），来自 **medius**（“中间”），与**medium**（媒介）、**median**（中间的）同源。词根 **medi-** 意为“中间”。
- **词根词缀**：**medi-**（中间）+ **-ate**（动词后缀，表示“使…”），核心义为“使处于中间状态”，引申为“调停、仲裁”。
- **原型及变形**：
**mediate** (v./adj.)
**mediator** (n. 调解人)
**mediation** (n. 调解；仲裁)
**mediative** (adj. 调解的；斡旋的)
**immediate** (adj. 立即的，直接的；前缀 **im-** = 否定，“无中间环节的”)
**intermediate** (adj./v. 中间的；调解；前缀 **inter-** = 在…之间)

### 发音
- **英音**：/ˈmiːdieɪt/ (v.)；/ˈmiːdiət/ (adj.)  
- **美音**：/ˈmiːdieɪt/ (v.)；/ˈmiːdiət/ (adj.)  
- **发音技巧**：动词重音在第一个音节 **ˈmiː-**，末尾 **-ate** 发长音 /eɪt/（如“ate”）；形容词末尾 **-ate** 发短音 /ət/（如“it”）。注意 **di** 发 /di/，不要吞音为 /dʒi/。

### 含义
1. **调解，调停**（v.）：作为中立第三方促使冲突双方达成协议。
2. **斡旋，促成**（v.）：通过中间作用帮助实现某结果。
3. **传递，传达（通过媒介）**（v.）：借助中间过程或工具将效果或信息从一方传递到另一方。
4. **间接的，居间的**（adj.）：通过中间环节进行或发生的（常见于哲学术语，如“mediate knowledge 间接知识”）。

### 例句
1. The UN was asked to **mediate** between the two warring factions. （联合国应邀在交战双方之间进行**调停**。）
2. A skilled negotiator can **mediate** a compromise that satisfies both sides. （一位熟练的谈判者能够**促成**双方都满意的妥协方案。）
3. Our perception of reality is **mediated** by language and culture. （我们对现实的感知是通过语言和文化**传递**的。）
4. The therapist acted as a **mediator** during the family dispute. （治疗师在家庭纠纷中担任**调解人**。）
5. Emotions are often **mediated** through facial expressions. （情绪常通过面部表情来**传达**。）

### 联想记忆
- **口诀**：“**medi-** 是中间，仲裁人站两边，调解对话不偏袒。” 想象一个**mediate**（调解员）站在**中间**（medi-），双手分开冲突双方。
- **词根串联想**：**medi-** → **medium**（媒介）、**median**（中位数）、**Mediterranean**（地中海——“陆地中间的海”）。所有包含 **medi-** 的词都和“中间”有关。
- **场景记忆**：想象自己是一个幼儿园老师，在两个争抢玩具的孩子中间**mediate**（调解），让他们轮流玩——你**medi-**（在中间）通过沟通**-ate**（促成）和解。
- **变形图**：动词→名词：**mediate** → **mediation**（-ion 表行为）；**mediate** → **mediator**（-or 表“人”）。对比 **immediate**（**im-** = 不，中间无间隔→“立即的”）。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('meditate', '默想；专注；研习。', '**词源与原型**
词源来自拉丁语 **meditari**（思考、深思、练习），与 **mederi**（治愈）同源，暗示“通过思考来治愈或调整心灵”。词根 **medi-**（思考）辅助记忆。  
变形：  
meditate (v.)  
meditation (n.)  
meditative (adj.)  
meditatively (adv.)  
meditator (n.)  

**发音**
音标：英 /ˈmedɪteɪt/ 美 /ˈmedɪteɪt/  
发音技巧：重音在首音节 **med-**，第二个音节 **-i-** 发短音 /ɪ/，第三个音节 **-tate** 发 /teɪt/，注意末尾 /t/ 清晰爆破，不要拖长。  

**含义**
1. 冥想：通过专注呼吸或意念达到内心平静的精神练习。  
2. 深思：长时间专注地思考某个问题或主题。  
3. 计划：在心中反复盘算或打算做某事（较古雅用法）。  

**例句**
1. Every morning, she **meditates** for 20 minutes to clear her mind.  
2. He sat by the river, **meditating** on the meaning of life.  
3. The king **meditated** revenge against his enemies.  
4. To reduce stress, try to **meditate** in a quiet space for just five minutes.  
5. Scientists **meditate** on the data before drawing conclusions.  

**联想记忆**
将 **meditate** 拆解为 **med**（医生）+ **it**（它）+ **ate**（吃），想象“医生（med）吃了（ate）它（it）后思考病情”。或联想英文短语 **“medical treatment for the mind”**（心理治疗），因词源与“治愈”相关。对比 **meditate**（冥想）和 **mediate**（调解），注意后者多一个字母 **a**，词根含义不同。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('outrageous', '违反道德  
或体面；  
激起愤慨  
或冒犯。', '1. **词源与原型**
**词根词缀**: out-（超出，向外）+ rage（愤怒）→ 超出愤怒的程度  
**词源**: 源自中古英语 **outragen**，原指“超越界限”，后延伸为“极端愤怒/恶劣”  
**原型**: **outrage**（n./v. 暴行；激怒）  
**变形**:  
**outrage** (n. 暴行/愤怒；v. 激怒)  
**outrageous** (adj. 令人震惊的/过分的)  
**outrageously** (adv. 极其地)  
**outrageousness** (n. 骇人听闻)  

2. **发音**
**英音**: /aʊtˈreɪdʒəs/  
**美音**: /aʊtˈreɪdʒəs/  
**发音技巧**: 重音在第二音节 **reɪ**；out 发/aʊt/时结尾/t/轻读，与 **reɪ** 连读为 **au-tray-dʒəs**；结尾 -ous 弱读为/əs/  

3. **含义**
1. **令人震惊的**：指行为或事件极端恶劣，让人难以接受。  
2. **极其过分的**：形容程度远超合理范围，如价格、要求等。  
3. **荒唐可笑的**：暗示荒谬到令人愤怒或发笑。  

4. **例句**
- The politician’s **outrageous** lies finally disgusted the entire nation.  
- They charged an **outrageous** $500 for a simple room repair.  
- It is **outrageous** that children should go hungry in a wealthy country.  
- Her **outrageous** outfit turned heads at the formal dinner.  
- The company’s **outrageous** disregard for safety led to multiple lawsuits.  

5. **联想记忆**
**联想技巧**: 拆解为 **out**（出格）+ **rage**（狂怒）→ 想象一个人因某事“怒火冲出体外”（outrage），其行为或后果就是 **outrageous**（令人狂怒/过分到离谱）。  
**口诀**: “出格怒火（outrage）太夸张，加ous更猖狂” → 记住 **outrageous** 即“超出愤怒红线，到荒唐的地步”。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('infest', '敌意', '**词源与原型**  
词源：源自拉丁语 **infestare**（意为“攻击、骚扰”），由前缀 **in-**（进入、使……）与 **festus**（意为“敌意的、攻击性的”）构成，原义为“主动攻击”。  
原型：**infest**  
变形：  
**infestation** (n.) 侵扰、横行  
**infested** (adj.) 受侵扰的、遍布的  
**infesting** (adj./v.现在分词) 正在侵扰的  
**infester** (n.) 侵扰者、害虫  

**发音**  
英式音标：/ɪnˈfest/  
美式音标：/ɪnˈfest/  
发音技巧：重音在第二音节 **-fest**，**in** 读短音 /ɪn/，**fest** 发 /fest/，结尾的 /t/ 需清晰爆破，不要吞音。  

**含义**  
1. 侵扰、横行：指害虫、疾病或麻烦事物大量出现并对某地造成破坏或困扰。  
2. （令人不悦的事物）充斥、遍布：形容某物在某个地方数量庞大且令人讨厌。  

**例句**  
1. Cockroaches **infest** the old basement every summer. （蟑螂每年夏天都会侵扰那个旧地下室。）  
2. The coastal town is **infested** with tourists during the holiday season. （这个沿海小镇在假日季节被游客挤爆。）  
3. Lice can quickly **infest** a child’s hair if not treated promptly. （如果不及时处理，虱子会迅速侵扰孩子的头发。）  
4. The abandoned warehouse was heavily **infested** by rats and spiders. （那座废弃仓库被老鼠和蜘蛛严重侵扰。）  
5. Misinformation often **infests** social media platforms after major events. （重大事件后��错误信息常常充斥社交媒体平台。）  

**联想记忆**  
记忆技巧：拆解为 **in**（进入）+ **fest**（像 **festival** 的缩写），联想为“一群害虫像过节一样涌进（**in**）你的家”——“虫灾狂欢节”即 **infest**。  
谐音联想：发音类似“硬飞死他”，想象害虫“硬要飞进来逼死他”，从而记住“侵扰”的含义。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('infect', '接触病原', '**1. 词源与原型**  
词根：拉丁语 **infect-** 源自 **inficere**（浸入、污染），由前缀 **in-**（向内） + 词根 **facere**（做）构成，字面意为“做进去”，引申为“渗透、传染”。  
变形：  
**infect** (v.)  
**infection** (n.)  
**infectious** (adj.)  
**infected** (adj.)  
**infective** (adj.)  
**infectiously** (adv.)  

**2. 发音**  
音标：英 /ɪnˈfekt/，美 /ɪnˈfekt/  
技巧：重音在第二音节 **-fect**，元音 **ɪ** 短促清晰，**f** 轻咬下唇，**ekt** 结尾爆破清晰，避免吞音。  

**3. 含义**  
1. 传染、感染：病原体侵入生物体并引发疾病。  
2. 污染、玷污：有害物质或思想渗透并破坏原本纯净的状态。  
3. 影响、感染（情感/情绪）：某种情绪或想法迅速传播并影响他人。  

**4. 例句**  
- **The virus can infect humans through respiratory droplets.**（这种病毒可通过呼吸道飞沫传染人类。）  
- **Wash your hands thoroughly to avoid infecting the wound.**（彻底洗手以防感染伤口。）  
- **His pessimism began to infect the whole team.**（他的悲观情绪开始影响整个团队。）  
- **The river was infected with industrial waste.**（河流被工业废物污染。）  
- **An infected file can corrupt your entire operating system.**（受感染的文件可能会损坏整个操作系统。）  

**5. 联想记忆**  
记忆技巧：拆解为 **in**（里面）+ **fect**（做/制造）→ 把病菌“做”到身体里面 → 感染。  
关联联想：想象 **in**（进入） + **effect**（效果） → 病原体进入后产生“效果”→ 感染。  
谐音助记：“硬肺咳”→ 病毒导致肺部僵硬且咳嗽，暗示感染症状。  
情境记忆：手机图标显示 **感染（infected）** 的红色警报，病毒图标从屏幕“渗入”设备内部。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('mundane', '一个平平  
无奇的  
普通人。', '### 词源与原型
词源：源自拉丁语 **mundus**（世界、宇宙），原义为“属于这个世界的”，与“世俗的”相对，后引申为“平凡的、日常的”。
原型：**mundane**（形容词/名词）
变形：
**mundanely**（副词）
**mundanity**（名词，指平凡、世俗的状态）
**mundaneness**（名词，同义词，强调性质）
**mundanities**（名词复数，指平凡琐事）

### 发音
音标：英音 /mʌnˈdeɪn/ 美音 /ˈmʌndeɪn/
发音技巧：重音在第二音节 -**dein**，单词分为 **mun-dane** 两段；注意 **u** 发 /ʌ/ 类似“啊”短音，**a** 发 /eɪ/ 如“诶”的长音；美式中有时重音前移，但标准发音为重读第二音节。

### 含义
1. **平凡的，普通的**：形容事物缺乏趣味或新奇，司空见惯。
2. **世俗的，尘世的**：与精神或神圣领域相对，指现世生活中的事务。
3. **单调的，乏味的**：强调因重复或缺乏变化而令人厌倦。

### 例句
1. After the excitement of the trip, returning to **mundane** chores like laundry felt depressing.  
（旅行兴奋后，回到洗衣服之类的**平凡**家务让人沮丧。）
2. The philosopher argued that we must look beyond **mundane** concerns to find true meaning.  
（哲学家认为我们必须超越**尘世**琐事才能找到真正的意义。）
3. Her job had become so **mundane** that she started daydreaming at meetings.  
（她的工作变得如此**乏味**，以至于她开会时开始做白日梦。）
4. Despite his wealth, he refused to partake in **mundane** gossip and luxury.  
（尽管富有，他拒绝参与**世俗**的闲聊和奢侈品。）
5. The artist transformed a **mundane** coffee cup into a symbol of urban loneliness.  
（这位艺术家将一个**普通的**咖啡杯变成了城市孤独的象征。）

### 联想记忆
1. **词根关联**：拉丁词根 **mund-** 就像“**mund**ane”是“**world**（世界）”的简化版。想象一个发着光的“**monde**（法语词，世界）”，但光芒褪去后只剩“**mundane**”——也即世界最枯燥的一面。
2. **谐音巧记**：“**mundane**”读音近似“漫待”——“漫漫长日，待着做**乏味**的事”。
3. **感官绑定**：想象一个灰色的日历，每天的日程都一模一样——这就是**mundane**的视觉符号：日复一日、毫无波澜。对应“每天（**day**）重复（-**dane**附近音）→ 单调”。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('brash', '皮疹；突发', '**词源与原型**
词源：源自古英语 **bræsc**，拟声词，模仿破裂、断裂的声响，后引申为“鲁莽、急躁”。与 **crash**（碰撞）同源，强调“猛地打破”的冲动感。
原型：**brash**（adj./n.）
变形：
adj. **brash**（鲁莽的/脆的）
adv. **brashly**（鲁莽地）
n. **brashness**（鲁莽/脆性）
v. 无动词形式；相关名词 **brash**（碎屑/骤雨）可作不可数名词

**发音**
音标：英 /bræʃ/ 美 /bræʃ/
发音技巧：**br-** 为双唇爆破音，舌尖抵上齿龈后迅速弹开；**-ash** 发 /æʃ/，下颌下拉，舌后部抬起，气流从舌侧与硬腭缝隙摩擦而出，类似“布-拉-湿”的快速连读，重音在第一音节。

**含义**
1. 鲁莽的：形容人行事冲动、不加思考，缺乏谨慎。
2. 急躁的：指言语或举止仓促粗暴，易冒犯他人。
3. 脆的：描述木材等物体易碎、易断裂的特性。
4. 刺眼的：指颜色或外观鲜艳到不协调，给人以俗气或压迫感。

**例句**
1. His **brash** decision to quit without a backup plan shocked everyone.（他毫无后备计划就辞职的鲁莽决定震惊了所有人。）
2. The new manager’s **brash** tone alienated the entire team.（新经理急躁的语气疏远了整个团队。）
3. The old wooden ladder was **brash** and splintered under weight.（旧木梯质地脆裂，在重压下崩出了碎片。）
4. She wore a **brash** neon dress that clashed violently with the subtle decor.（她穿着一条刺眼的霓虹裙，与雅致的装饰格格不入。）

**联想记忆**
拆分联想：**brash** = **b**（break，打破）+ **rash**（皮疹/急躁）—— 像“长皮疹一样急躁地打破规则”，指人鲁莽行事。
情景记忆：想象**“B**urly **R**ash** A**ctor **S**houts **H**eartily”（粗鲁的皮疹演员大声叫嚷），演员莽撞地冲进场景，演员名字叫“Brash”。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('underwrite', '写下，署名', '**词源与原型**
**underwrite** 源自古英语 **under**（在…之下）+ **writan**（书写），原指在文件下方签名以承担风险或责任。词根 **under-**（在下面）+ **-writ-**（书写，来自原始日耳曼语*writan*）。原型为动词，变形包括：
**underwrite** (v.)
**underwrites** (v. 第三人称单数)
**underwriting** (v. 现在分词/动名词)
**underwrote** (v. 过去式)
**underwritten** (v. 过去分词)
**underwriter** (n.)
**underwriting** (n.)

**发音**
英式音标：/ˌʌndəˈraɪt/ 美式音标：/ˌʌndərˈraɪt/ 发音技巧：重音在第三音节 **-write**，读作长元音 /aɪ/，注意 **under** 的 /ʌ/ 要短促清晰，**write** 的 /r/ 需卷舌。

**含义**
1. 承保：同意承担保险责任，赔偿潜在损失。
2. 包销：同意购买未售出的证券（如股票或债券）以确保发行成功。
3. 签署（文件）：在文件下方签名以示同意或承担责任。
4. 资助/支持：提供资金或资源以支持某项活动或项目。

**例句**
1. The insurance company agreed to **underwrite** the policy for the cargo ship.
   （保险公司同意为这艘货船承保。）
2. A group of banks will **underwrite** the startup’s initial public offering.
   （一组银行将包销这家初创公司的首次公开募股。）
3. The CEO personally **underwrote** the contract, guaranteeing its fulfillment.
   （CEO亲自签署了合同，保证其履行。）
4. The government **underwrote** the entire cost of the new research facility.
   （政府资助了新研究设施的全部费用。）
5. As an **underwriter**, her role is to assess risk before **underwriting** insurance policies.
   （作为一名承保人，她的职责是在承保保单前评估风险。）

**联想记忆**
想象一个场景：**under**（在下面）丢下一支 **write**（笔）——在文件下方“写”下名字，表示你愿意“**承保**”或“**包销**”背后的风险。或者联系“**担保人**（underwriter）”一词：某人站在合约下方（under），用笔（write）签名，承诺为损失兜底。结合“海底”画面：你潜入水下（under），用笔（write）默默“书写”出支撑他人不沉没的承诺。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('circus', '巡回演出团（旅行表演团）', '**词源与原型**  
词源：源于拉丁语 **circus**，意为“圆形、圆圈”，与希腊语 **kirkos**（圆环）同源。古罗马的圆形竞技场称为 circus，后泛指马戏表演。  
原型：circus（名词）  
变形：  
circus（名词单数）  
circuses（名词复数）  
circus-like（形容词复合形式）  
circusy（形容词，口语化的“像马戏团的”）  

**发音**  
英音：/ˈsɜːkəs/；美音：/ˈsɜːrkəs/  
发音技巧：重音在第一音节 **ˈsɜː**，发长音类似“瑟”，第二音节 **kəs** 轻快收尾，舌尖轻抵上齿龈，不要拖长。美音中 **r** 需卷舌。  

**含义**  
1. 马戏团：以杂技、小丑、动物表演等为主的娱乐团体或演出场地。  
2. 圆形竞技场：古罗马用于战车赛、格斗表演的露天圆形建筑。  
3. 喧闹场面：形容混乱、热闹或古怪的场合或活动。  

**例句**  
1. The children laughed with delight as the **circus** parade marched through the town.  
2. In ancient Rome, the **Circus** Maximus could hold over 150,000 spectators.  
3. The press conference turned into a **circus** after the scandal was revealed.  
4. Elephants and acrobats are classic acts you’d see at a traveling **circus**.  
5. Don’t make a **circus** out of this simple disagreement—let’s stay calm.  

**联想记忆**  
想象一个巨大的 **圆形帐篷（circle+tent）**，外面画着彩色圆圈，里面小丑骑着独轮车绕圈表演。**circus** 中的 **circ-** 就像“圆圈（circle）”的前半截，记住这个形状，就记住了马戏团的核心——圆形场地与循环表演。也可联想“**search（搜索）**”发音近似，但把 **sea** 换为 **cir**，意为“在圆圈里搜索欢乐”。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('circuit', '环绕、旋转、圆周、轨道、公转', '### 1. 词源与原型
- **词源**：源自拉丁语 **circuitus**（绕行），由 **circum-**（周围） + **ire**（走）组合，意为“环绕行走”。
- **原型及变形**：
  **circuit** (n./v.)  
  **circuitous** (adj.)  
  **circuitously** (adv.)  
  **circuitry** (n.)  
  **circuital** (adj.)

### 2. 发音
- **音标**：英 /ˈsɜːkɪt/，美 /ˈsɜːrkɪt/  
- **发音技巧**：重音在首音节 **cir-**，/sɜː/ 类似中文“瑟”拖长，/-kɪt/ 轻快收尾，避免将 **-uit** 读成“维特”。

### 3. 含义
1. **电路**：电流流经的闭合路径系统。  
2. **巡回**：按特定路线绕行，如比赛或官方的固定旅程。  
3. **环道**：闭合的几何或物理环形轨迹。  
4. **活动范围**：与某领域相关的人群或场所网络。  

### 4. 例句
- The electrician repaired the **circuit** that caused the power outage.  
- The rock band completed a world **circuit** of concerts in six months.  
- The race driver sped around the wet **circuit** with precision.  
- The judge traveled on a judicial **circuit** to hear cases in multiple towns.

### 5. 联想记忆
- **词根联想**：**circ-** (环绕) + **it** (走) = 绕着走 → 任何“绕圈走”的东西都是 **circuit**。  
- **场景记忆**：想象电流像跑步运动员在环形跑道上 **circ—u—it**（圆圈—你—它）跑一圈，**电回路**和**巡回赛**都是“绕圈子”。  
- **谐音记忆**：谐音“塞给特”——电路故障时“塞给”师傅“特别”的修理费。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('main', '主线简称', '### 词源与原型
**词源**：源自古英语 **mægen**（力量、能力），派生自原始日耳曼语 ***maginą**（力量），与古高地德语 **magan**（能够）同源，核心含义与“主要的、强大的”相关。  
**原型**：**main**（原形）  
**变形**：  
**adj.** **main**（主要的）  
**n.** **main**（总管道、主要部分）  
**adv.** **mainly**（主要地）  
**v.** （无动词变形，但相关词 **maintain** 含此词根）

### 发音
**音标**：英 /meɪn/，美 /meɪn/  
**发音技巧**：双元音 **/eɪ/** 由 **/e/** 滑向 **/ɪ/**，口型从半开到微闭，末尾 **/n/** 舌尖抵住上齿龈，声带振动。注意与 **man**（/mæn/）区分，**main** 的元音更长、音调更高。

### 含义
1. **主要的、最重要的**：指在程度、规模或重要性上占首位。
2. **主干的、总管的**：指系统中承担核心功能的线路或管道（如 **main road** 主干道）。
3. **主要部分、主体**：作为名词，指事物的核心或最显著的部分。
4. **体力、力量**：古英语用法，现代仅出现在短语 **with might and main**（竭尽全力）。

### 例句
1. The **main** reason for the delay was the bad weather. （延迟的主要原因是恶劣天气。）
2. Remember to turn off the **main** water valve before repairing the pipe. （修理管道前记得关闭总水阀。）
3. In the **main**, the project was a success despite minor flaws. （总体而言，这个项目虽有瑕疵但成功了。）
4. He pushed the car with all his **might and main**. （他竭尽全力推车。）

### 联想记忆
**技巧**：将 **main** 拆解为 **m**（大写M像山峰）+ **ain**（谐音“爱嗯”），联想“**M**ountain **爱嗯**（最高点）”——山上最重要的顶峰即 **main peak**（主峰）。  
**场景**：想象家中水管需关闭 **main valve**（总阀），否则全屋漏水——**main** 即“牵一发动全身”的关键。  
**对比**：与 **man**（男人）区分——**main** 是“重要的人”（男人未必是主要的），读时拉长元音强调“主要性”。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('maim', '重伤', '**词源与原型**  
词源：源自古法语 **mahaignier**（意为“伤害、使残废”），进一步追溯至拉丁语 **mancus**（意为“残缺的、受伤的”）。词根 **man-** 与“手”相关，暗示肢体损伤。  
原型：**maim**（动词）  
变形：  
**n.** maimer（致残者）；maiming（致残行为）  
**v.** maims（第三人称单数）；maimed（过去式/过去分词）；maiming（现在分词）  
**adj.** maimed（残废的）  

**发音**  
音标：英 /meɪm/；美 /meɪm/  
发音技巧：发 **/meɪ/** 时，双唇向两侧展开，舌尖抵下齿，过渡到 **/m/** 时闭唇振动鼻腔；注意与 **main**（主要的）发音相同。  

**含义**  
1. 使残废：使身体部位严重受伤，导致永久性功能丧失  
2. 毁坏：严重损害某事物使其无法正常运作  
3. 伤害（比喻）：对他人心理或声誉造成不可挽回的创伤  

**例句**  
1. The explosion **maimed** several soldiers, leaving them without limbs.  
（爆炸使几名士兵致残，失去了四肢。）  
2. Reckless deforestation **maims** the ecosystem for decades.  
（滥砍滥伐会数十年地毁坏生态系统。）  
3. The scandal **maimed** his political career beyond repair.  
（那桩丑闻彻底毁了他的政治生涯。）  
4. A landmine **maimed** the child for life.  
（地雷让这个孩子终身残疾。）  

**联想记忆**  
1. 拆解联想：**maim** 看似 **main**（主要的），联想“触及**主要**身体部位会导致**致残**”。  
2. 谐音法：读作“没目”——想象“没了眼睛（目）”，导致残废。  
3. 场景记忆：**M**（像两只断手） + **aim**（瞄准）——**瞄准**枪口却打中自己的手，**致残**。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('solitary', '独居者  
隐居者  
隐修士  
隐士  
遁世者', '**词源与原型**  
词源：源自拉丁语 **solus**（意为“单独的”），后缀 **-ary** 表示“与……相关的”。  
原型：**solitary**（adj./n.）  
变形：  
**solitary** (adj./n.)  
**solitude** (n. 孤独，独居)  
**solitarily** (adv. 独自地)  
**solitariness** (n. 单独，荒僻)  

**发音**  
音标：英 /ˈsɒlɪtri/，美 /ˈsɑːləteri/  
发音技巧：重音在第一个音节 **sol**，发音时“o”在英式英语中为短音/ɒ/，美式英语中为/ɑː/；后接**li**，**tri**快速连读，末尾**y**保持短元音/i/。  

**含义**  
1. 独居的：形容人喜欢或习惯独自生活，不与他人交往。  
2. 单独的：指事物或人处于孤立状态，没有同伴或伴随者。  
3. 荒凉的：描述地点偏僻、无人居住或冷清。  
4. 唯一的：强调某个事物是单一、无其他同类。  

**例句**  
1. He enjoys a **solitary** walk in the woods every evening.  
2. The old man lived a **solitary** life on the remote island.  
3. A **solitary** figure stood alone on the empty beach.  
4. This is the **solitary** example of its kind in the entire museum.  
5. The prisoner was placed in a **solitary** confinement cell for a week.  

**联想记忆**  
技巧：将 **solitary** 拆解为 **soli**（谐音“锁离”/锁住离开）+ **tary**（谐音“特例”）。想象一个人被“锁”在孤独中“离开”群体，成为一个特别的“例子”——**solitary**（独居的）。  
画面联想：一只孤狼在月光下独行于荒原，四周空无一人，它的状态就是 **solitary**——既孤独又自由。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('inaugurate', '就职典礼', '1. **词源与原型**  
词根：**in-**（进入） + **augur**（占兆官，预示） + **-ate**（动词后缀）→ 通过占卜预示开端，引申为“正式开始”。  
原型：**inaugurate**（动词）  
变形：  
**inauguration**（名词，就职典礼；开幕）  
**inaugural**（形容词，就职的；开幕的；名词，就职演说）  
**inaugurator**（名词，主持就职典礼者；开创者）  
**reinaugurate**（动词，重新就职；重新开创）  

2. **发音**  
音标：英式 /ɪˈnɔːɡjəreɪt/；美式 /ɪˈnɔːɡjəreɪt/  
发音技巧：重音在第二音节 **-nau-**；**g** 发 /ɡ/ 音，**u** 发 /jə/（类似“呀”的轻音）；末尾 **-ate** 读作 /eɪt/，口型由半开到闭合。  

3. **含义**  
1. 为……举行就职典礼：**正式任命某人担任职位并举行仪式**。  
2. 开创；创始：**作为开端引入新事物、系统或时代**。  
3. 开幕；启用：**通过正式仪式宣布（建筑物、项目等）开始使用**。  

4. **例句**  
- The president will **inaugurate** the new hospital next week.（总统下周将为新医院举行启用仪式。）  
- The invention of the internet **inaugurated** a new era of global communication.（互联网的发明开创了全球沟通的新纪元。）  
- She was **inaugurated** as the company’s first female CEO in a grand ceremony.（她在盛大的仪式上就任公司首位女性CEO。）  
- The festival **inaugurates** the spring season with a parade of colorful floats.（节日以彩车游行��式开启春季。）  
- The museum’s new wing was **inaugurated** by the mayor yesterday.（博物馆新翼昨天由市长主持开幕。）  

5. **联想记忆**  
- **拆词记忆**：**in**（进入） + **augur**（“augur”音似“奥古”，联想古罗马的占卜官） + **ate**（吃）→ 古罗马占卜官“边吃边预测”新官上任是否吉利，进而引申为“正式开启”。  
- **场景联想**：想象美国总统就职典礼上，新任总统把手按在《圣经》上宣誓（**inaugurate**），同时天空出现一道“**augur**（预示）”彩虹，象征新时代的“**开端**”。  
- **谐音梗**：“一闹归位”→ 一闹仪式，官员正式归位就职。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('inherent', '自然地  
作为  
某事物  
一部分  
或结果', '### 词源与原型
- **词源**：源自拉丁语 **inhaerēre**（in-“在…里” + haerēre“粘附”），字面意为“粘附在内”，引申为“本质上固有的”。
- **原型**：**inherent**（adj.）
- **变形**：
**inherently**（adv.）内在地，固有地
**inherence**（n.）内在性，固有性
**inhere**（v.）内在存在，固有（常与 in 连用）

### 发音
- **音标**：英 /ɪnˈhɪərənt/，美 /ɪnˈhɪrənt/
- **发音技巧**：重音在第二音节 **-her-**，发“希尔”音（/hɪər/），尾音 **-ent** 轻读为 /ənt/；美音中 **her** 的卷舌音明显，整体读作“因-希尔-恩特”。

### 含义
1. **固有的，与生俱来的**：指某事物作为本质属性不可分割地存在于另一事物中
2. **内在的，根本的**：指特征或风险等源自事物自身结构或本性，非外部添加

### 例句
1. The **inherent** risks of skydiving are unavoidable. 跳伞运动**固有**的风险是无法避免的。
2. She has an **inherent** ability to lead people without force. 她有一种**与生俱来**的不靠强制就能领导他人的能力。
3. There is an **inherent** tension between freedom and security. 自由与安全之间存在**内在的**紧张关系。
4. Many cultures view patience as an **inherent** virtue of wisdom. 许多文化将耐心视为智慧的一种**固有**美德。
5. The errors are not bugs but an **inherent** limitation of the design. 这些错误不是程序漏洞，而是设计本身**固有的**局限性。

### 联想记忆
- **记忆技巧**：拆解为 **in**（在内） + **her**（她） + **ent**（“硬的”谐音）→ 想象“她心里**内在**的东西**硬**得像石头，改不了”，即事物**固有**的属性。
- **联想场景**：钻石的 **inherent** 性质是“硬”，即使切割也无法改变——记住“**in + her + 硬的** = 内在硬性，不可剥离”。
- **反义词对比**：**inherent** ≠ **acquired**（后天获得的），例如“胎记”是 **inherent**，“纹身”是 **acquired**。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('obligate', '约束  
强制  
限制  
义务  
（社会/法律/道德纽带）', '**词源与原型**  
词根：**lig-**（绑，连接），前缀 **ob-**（朝向，加强），原义“绑住、约束”。  
派生：**obligate** (v./adj.) → **obligation** (n. 义务) → **obligatory** (adj. 强制性的) → **obligatorily** (adv. 强制性地) → **obligated** (adj. 有义务的) → **obliging** (adj. 乐于助人的)  

**发音**  
英音：/ˈɒblɪɡeɪt/ 美音：/ˈɑːblɪɡeɪt/  
发音技巧：重音在第一个音节 **ob-**，**-bli-** 中 **b** 和 **l** 连续发音不中断，**-gate** 结尾的 **-e** 不发音，类似“阿布李给特”。  

**含义**  
1. **强迫，迫使**：通过法律、道德或生理需求使某人必须做某事。  
2. **使负有义务**：通过承诺或关系使某人承担责任。  
3. **专性的（生物学术语）**：指生物必须依赖特定环境或宿主才能生存。  

**例句**  
1. The contract **obligates** the company to deliver goods by Friday. （合同迫使公司在周五前交货。）  
2. As a doctor, she feels **obligated** to help the injured. （作为医生，她感到有义务帮助伤者。）  
3. Many parasites are **obligate**, meaning they cannot survive without a host. （许多寄生虫是专性的，意味着没有宿主就无法生存。）  
4. His sense of duty **obligated** him to report the crime. （他的责任感迫使他报告了罪行。）  
5. Parents are legally **obligated** to provide for their children. （父母在法律上有义务供养子女。）  

**联想记忆**  
- **谐音法**：“我不理给他”→ 因为被他“强迫”做事，所以不理他。  
- **词根法**：**ob-**（朝向）+ **lig**（绑）→ 像被绳子“绑着”去做事，即“强迫”。  
- **场景法**：想象一个警察对你说“你必须做”（obligate），就像手铐“绑”住你（lig）。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('oblique', '斜线', '**词源与原型**
词源：源自拉丁语 **obliquus**（“倾斜的”），由前缀 **ob-**（“朝向，反向”）+ **liquis**（“斜的，弯曲的”），原始印欧语根 ***lei-**（“弯曲，倾斜”）。
变形：
- **oblique**（adj. 斜的；间接的）
- **obliquely**（adv. 斜地；拐弯抹角地）
- **obliqueness**（n. 倾斜；不直率）
- **obliquity**（n. 倾斜；道德上的偏差）
- **obligue**（v. 使倾斜；[军事]斜行前进，罕见用法）

**发音**
音标：英 /əˈbliːk/ 美 /oʊˈbliːk/ 或 /əˈbliːk/
发音技巧：重音在第二音节 **-blique**，英式第一个元音弱读为 /ə/，美式开头发饱满的 /oʊ/ 音；结尾/k/清晰不拖音；“bli”部分舌尖抵上颚，快速过渡至长元音/iː/。

**含义**
1. **歪斜的**：不与水平或垂直线平行，呈一定角度倾斜。
2. **间接的**：不直接、不直率，尤指表达或暗示时绕弯子。
3. **[解剖]斜肌的**：指身体中倾斜附着或走向的肌肉（如 **oblique muscle** 腹斜肌）。
4. **[数学]斜的**：既不垂直也不平行于给定参照线（如 **oblique angle** 斜角，非直角）。
5. **[语法]间接格**：指句中非主格的名词形式（如宾格、属格等，即 **oblique case** 间接格）。

**例句**
1. The art critic gave an **oblique** compliment, saying the painting was “unexpectedly colorful.”（艺术评论家给出了一个拐弯抹角的称赞，说这幅画“出乎意料地色彩丰富”。）
2. The mountain road took an **oblique** turn, forcing drivers to slow down sharply.（山路突然呈斜角转弯，迫使司机们急刹车减速。）
3. In geometry, an **oblique** cone has an apex not directly above the center of its base.（几何学中，斜圆锥体的顶点不在底面中心的正上方。）
4. She avoided a direct answer, replying with an **oblique** reference to her schedule.（她避免直接回答，含糊地提及了自己的日程表。）
5. The **oblique** muscles on the side of the abdomen help with rotational movements.（腹部两侧的斜肌有助于躯干的旋转运动。）

**联想记忆**
1. **图像联想**：想象 **O**（字母O）被压向一边变成斜的，类似比萨斜塔的“倾斜”，前缀 **ob-**（朝向）+ **lique** 像“like”但歪着—**oblique** 就是“歪着像什么”。
2. **编故事**：一个叫Oblique的人说话从不直说，总是“斜着”绕弯子；你问他吃了没，他说“今天太阳从东边斜着升起来了”。
3. **谐音梗**：谐音“我必立刻”——但你要“立刻”反应他说的其实是“拐弯抹角”的意思。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('leap', '跳跃动作', '**词源与原型**  
词源：源自古英语 **hlēapan**，意为“跳跃、奔跑”，与古诺尔斯语 **hlaupa**、德语 **laufen**（跑）同源，核心含义为“移动时双脚离地”。  
原型及变形：  
**leap** (v./n.)  
**leaps** (v.第三人称单数)  
**leaping** (v.现在分词)  
**leaped** (v.过去式/过去分词)  
**leapt** (v.过去式/过去分词，常用于英式英语)  
**leaper** (n.跳跃者)  
**leapfrog** (n./v.跳背游戏/跨越)  

**发音**  
英音：/liːp/；美音：/lip/  
发音技巧：长元音 **iː** 要拉长，舌尖抵下齿，双唇向两侧展开；结尾 **p** 轻爆破，不拖音。注意与 **lip** (/lɪp/) 区分，**leap** 元音更长、更紧张。  

**含义**  
1. 跳跃：双脚或四肢用力离开地面或支撑物，向前或向上移动  
2. 猛然行动：迅速或突然地做某事，常带有冒险或突破意味  
3. 急剧增加：数量、价值或程度突然大幅上升  
4. 跨越：跳过或忽略某个阶段、障碍或距离  

**例句**  
1. The cat **leaped** onto the windowsill to catch the butterfly.  
2. She **leaped** at the chance to study abroad, knowing it was a once-in-a-lifetime opportunity.  
3. House prices have **leapt** by 20% in the past year, shocking first-time buyers.  
4. In his speech, the CEO urged the company to **leap** into the digital age without hesitation.  
5. **Look before you leap** — a proverb warning against acting without careful thought.  

**联想记忆**  
记忆技巧：将 **leap** 与 **leaf**（树叶）联想——树叶从树枝上 **leap**（跳跃）落下，或在风中 **leaping** 旋转。  
视觉联想：想象一只兔子 **leap** 过溪流，动作迅捷，四肢腾空瞬间定格。  
词根关联：**-leap-** 与德语 **laufen**（跑）同源，可类比“起跑时的一跃”。  
口诀：**L**ike **E**very **A**nim**P**l, **leap** before you creep（像每种动物一样，先跳跃再匍匐）。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('grate', '水平金属格栅  
可供水、灰  
或小物掉落  
大物则不能', '**词源与原型**
- **词源**：源自拉丁语 *gratus*（令人愉快的、感激的），经古法语 *grate*（格子、栅栏）发展而来，核心语义为“摩擦”或“格子”。
- **原型**：**grate**（动词/名词）
- **变形**：
  - **grated**（v. 过去式/过去分词）
  - **grating**（v. 现在分词 / adj. 刺耳的，令人烦躁的）
  - **grater**（n. 磨碎器，擦菜板）
  - **gratefully**（adv. 感激地，与词根 *gratia* 相关，但注意此词为 *grateful* 派生，与动词 grate 拼写巧合）

**发音**
- **音标**：英式 /ɡreɪt/；美式 /ɡreɪt/
- **发音技巧**：以 **/ɡ/** 开头，舌根抵软腭爆破；双元音 **/eɪ/** 由 /e/滑向 /ɪ/，嘴唇由开变扁；结尾 **/t/** 为清辅音，舌尖抵上齿龈后迅速释放。注意区分同音词 **great**（伟大）——两者发音完全相同，但拼写与含义不同。

**含义**
1. **v. 磨碎，擦碎**：将硬质食物（如奶酪、蔬菜）通过摩擦使其成细丝或碎末。
2. **v. 发出刺耳摩擦声**：指两物相互摩擦产生令人不适的尖锐声响。
3. **v. 使烦躁，使难受**：形容某种行为、声音或情境持续令人不快或恼火。
4. **n. 炉栅，铁栅栏**：用于炉灶支撑燃料或围栏的金属格栅结构。

**例句**
1. Please **grate** the **cheese** before adding it to the pasta sauce. （请先将奶酪擦碎再加入意面酱中。）
2. The sound of the fork scratching the plate really **grates** on my nerves. （叉子刮盘子的声音实在让我烦躁。）
3. He **grates** the **carrots** into thin strips for the salad. （他把胡萝卜擦成细丝用于沙拉。）
4. The rusty gate swung open with a **grating** noise that echoed in the silence. （生锈的大门以一种刺耳的声音打开，在寂静中回荡。）
5. Be careful not to drop the coal through the **grate** while adjusting the fire. （调整炉火时小心别让煤块掉出炉栅。）

**联想记忆**
- **谐音法**：“**grate**” 音似“**格瑞特**”→ 用“格”字记“格子/炉栅”（**n.** ），用“瑞特”联想“揉搓”→ 记“磨碎”（**v.** ）。  
- **词源双关**：拉丁词根 *gratus*（令人愉快）的反向应用→ 粗糙的摩擦声（**v.** 刺耳）与感激无关，但可记：擦��食物（**v.** ）的“**grate**”和“**great**”（很棒）发音相同，然而若擦到手会让感觉从“great”变“grate”（烦躁）。  
- **图像结合**：想象一个 **grater**（擦菜板）上的小孔构成 **metal grate**（金属网），你用力向上推奶酪时发出 **grating**（刺耳）摩擦声——用“格”字网眼联结名词，用“摩擦”声响联结动词。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('tune', '旋律', '### 词源与原型
**词源**：源自古法语 *ton*“音调”，派生自拉丁语 *tonus*，最终来自希腊语 *tonos*（意为“拉伸、音调”），与 **tension**（张力）同源。  
**变形**：  
**名词**：tune（曲调）  
**动词**：tune（调整）→ tuned（过去式/过去分词）; tuning（现在分词/动名词）  
**形容词**：tuneful（悦耳的）; tuneless（不成调的）  
**副词**：tunefully; tunelessly  
**其他派生**：tuner（调音器/调频器）; tune-up（调校/调整）

### 发音
**音标**：英式 /tjuːn/；美式 /tuːn/  
**发音技巧**：英式发音先发 **t** 后轻抿唇发 **juː**（类似“句”拉长），美式直接发 **tuː**（类似“突”拉长），注意 **uː** 是长元音，舌尖不碰下齿，口型扁平。避免发成中文“吞”的短音。

### 含义
1. 曲调：一系列有节奏、有旋律的音符组合，通常可哼唱。  
2. 调整：将设备（如乐器、引擎、收音机）调节至正确状态或频率。  
3. 协调：使系统、关系或思想达到一致或和谐。  
4. 调频：收音机或电视选择特定频道或频率。  
5. 调节心态：改变情绪或态度以符合环境需求（常作 **tune in/out**）。

### 例句
1. He whistled a cheerful **tune** while walking home.（他回家时吹着欢快的曲调。）  
2. The mechanic had to **tune** the engine carefully to fix the vibration.（机械师必须仔细调整引擎以消除振动。）  
3. Please **tune** the radio to station 97.5 FM.（请将收音机调到调频97.5。）  
4. She needs to **tune** her approach to match the team’s workflow.（她需要调整自己的方法以配合团队的工作流程。）  
5. The musician spent hours **tuning** the guitar before the concert.（音乐家在演唱会前花了好几小时调吉他。）

### 联想记忆
**谐音法**：想象“ **tune** ”读音类似“提嗯”，提着一把琴嗯哼——调音“提”升音“嗯”（tune）。  
**场景联想**：打开收音机（radio），旋转旋钮，耳朵靠近，当你听到清晰的音乐时，就是 **tune**（调准）了频道。  
**词根链**： **ton**（音调）→ **tune**（曲调）→ **tone**（音色/语气），三者发音相近，共同记忆：调音时注意 **tone**（音色），才能弹出好 **tune**（曲调）。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('ominous', '预兆的  
属预兆  
呈预兆  
有含义', '**词源与原型**
- 词根词缀分析：源自拉丁语 **ōmen**（预兆），结合后缀 **-ous**（充满…的），即“充满预兆的”，常指不祥之兆。
- 单词原型及变形：
  - **omen** (n.) 预兆，征兆
  - **ominous** (adj.) 不祥的，预兆的
  - **ominously** (adv.) 不祥地，险恶地
  - **ominousness** (n.) 不祥，险恶

**发音**
- 音标：英 /ˈɒmɪnəs/，美 /ˈɑːmɪnəs/
- 发音技巧：重音在第一个音节 **om-**，读作 /ˈɒm/ 或 /ˈɑːm/；第二个音节 **i** 发短音 /ɪ/；末音节 **nous** 发 /nəs/，注意末尾轻读。

**含义**
1. **不祥的，恶兆的**：暗示即将发生坏事或危险，带有威胁或警告意味。
2. **预兆的，预示的**（常指负面）：作为某事（尤指坏事）即将发生的标志。

**例句**
1. Dark clouds gathered, and an **ominous** silence fell over the field.
   （乌云密布，一片**不祥的**寂静笼罩了田野。）
2. The CEO’s **ominous** warning about layoffs made everyone uneasy.
   （首席执行官关于裁员**不祥的**警告让所���人不安。）
3. She noticed an **ominous** crack in the building’s foundation.
   （她注意到地基上一道**不祥的**裂缝。）
4. The sudden drop in stock prices was an **ominous** sign for the economy.
   （股价突然下跌是经济**不祥的**预兆。）
5. His **ominous** laugh echoed through the dark hallway.
   （他**险恶的**笑声在黑暗的走廊里回荡。）

**联想记忆**
- 记忆技巧：分解为 **o (哦) + min (迷你) + ous** → 想象你看到“哦！迷你”的恐怖玩具，小东西却发出“不祥的”警告声。
- 联想方法：关联词根 **omen**（预兆），如古罗马人相信 **omen** 预示吉凶，而 **ominous** 专指“凶兆”，可联想乌鸦（**omen**鸟）在屋顶叫，预示着坏运气。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('gleam', '细小光束  
微弱光柱  
模糊光流', '**词源与原型**  
词源：源自古英语 *glǣm*（光辉、闪光），与古高地德语 *glīmo*（微光）同源，原始日耳曼语词根 *glaim-* 意为“闪烁”。  
原型：**gleam**（动词/名词）  
变形：  
**gleaming**（adj./v.现在分词）  
**gleamed**（v.过去式/过去分词）  
**gleamy**（adj.发光的）  
**gleamless**（adj.无光泽的）  

**发音**  
音标：英 /ɡliːm/ 美 /ɡliːm/  
发音技巧：舌尖抵下齿，双唇向两侧拉开呈微笑状，发长元音 /iː/，最后闭合双唇发 /m/，注意 /ɡ/ 需喉部振动，避免与“glim”混淆（短元音 /ɪ/）。  

**含义**  
1. 闪光：指短暂而微弱的光亮  
2. 闪现：情感或想法突然显露  
3. 闪烁：物体表面反射的柔和光线  

**例句**  
1. A sudden **gleam** of light pierced the dark room.（一道突然的闪光刺破了黑暗的房间。）  
2. Her eyes **gleamed** with mischief as she planned the prank.（她计划恶作剧时，眼中闪过一丝顽皮的光芒。）  
3. The polished silver **gleamed** under the chandelier.（抛光银器在吊灯下闪闪发光。）  
4. A **gleam** of hope appeared when the rescue team arrived.（救援队到来时，闪现了一线希望。）  
5. The cat’s fur **gleamed** after being groomed.（猫咪的毛发梳理后泛着光泽。）  

**联想记忆**  
将 **gleam** 拆解为 **g**（哥）+ **leam**（类似“利姆”），想象“哥”在黑暗中点燃蜡烛，**利**落的火焰泛出微光，立刻充满了“**姆**（房间）”。字母 **g** 形似发光的灯泡，**leam** 谐音“亮目”——光线亮到刺目。对比 **glimmer**（微弱的闪烁），**gleam** 强调短暂而清晰的亮光，如钻石划过的一道光。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('nicety', '细节  
或  
区分', '**词源与原型**
词源：源自拉丁语 **nicētās**（精确、精巧），经古法语 **niceté**（愚蠢、微妙）进入中古英语，原义为“愚蠢”，后演变为“微妙、精细”。
原型：**nicety**（名词）
变形：
**n.** niceties（复数形式）
**adj.** nice（精确的；微妙的；令人愉快的）
**adv.** nicely（精确地；令人满意地）
**adj.** nicened / nicer / nicest（比较级/最高级）

**发音**
音标：英 /ˈnaɪsəti/ 美 /ˈnaɪsəti/
发音技巧：重音在第一个音节 **ˈnaɪ**，类似“奈”；第二音节 **sə** 轻读，类似“瑟”；第三音节 **ti** 发短音 **ti**，整体连读为 **NAI-suh-tee**。注意 **-ety** 结尾不拖音，口型从 **aɪ** 滑向 **ə** 再收紧至 **i**。

**含义**
1. 精确：对细节或差别的极度关注，尤指社会礼仪或技术层面的**细微差异**。
2. 微妙：事物中难以察觉的**精巧之处**或**微妙区别**。
3. 细节：需要特别**谨慎对待的细腻要点**，常复数使用（niceties）。
4. 优雅：行为或生活方式中的**得体与精致**，如社交礼仪中的繁文缛节。

**例句**
1. Social niceties like holding the door for others are often overlooked in rush hour.（为他人扶门之类的**社交细节**在高峰时���常被忽略。）
2. The chef’s recipe requires a **nicety** of timing; even one second over will ruin the sauce.（厨师的食谱要求**精确**的计时；哪怕超过一秒都会毁掉酱汁。）
3. Legal documents must be drafted with **niceties** to avoid ambiguity.（法律文件的起草必须注意**细微之处**以避免歧义。）
4. He lacks the **nicety** to distinguish between a genuine compliment and a sarcastic remark.（他缺乏区分真诚赞美与讽刺话语的**微妙判断**。）
5. The negotiation succeeded thanks to her attention to cultural **niceties** in diplomatic protocol.（得益于她对外交礼仪中文化**细节**的关注，谈判成功了。）

**联想记忆**
**词根分解**：**nice**（精细）+ **-ty**（名词后缀），本质是“精细的状态”。想象一个 **“精细的美食家”**：他用天平精确测量调料（精确），品出红酒中的樱桃味（微妙），吃饭时刀叉摆放一丝不苟（细节/优雅）——这个人就是 **nicety** 的化身。
**谐音记忆**：“奈塞提” → 联想为 **“奈”何必须“塞”进去的“提”醒**：面对生活中的微小规则（如吃饭怎么拿筷子），总感觉“无奈”但还得“塞”着接受，这是**精细的礼仪**。
**图像联想**：一块拼图边缘的 **微小锯齿**（精确的细节），只有严丝合缝才能嵌入整体——这种**恰到好处的吻合**就是 **nicety**。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('commission', '派遣或使命（去做或完成某事）。', '**词源与原型**
* **词源**：来自拉丁语 *commissio*，由 **com-**（共同、一起）+ **mittere**（发送、委托）构成，字面意为“共同发送、委托给某人”。
* **原型**：commission
* **变形**：
* n. **commission** (委员会；佣金；委托)
* v. **commission** (委托制作；任命)
* adj. **commissioned** (受委托的；现役的)
* adj. **commissioning** (委托中的；调试中的)
* n. **commissioner** (专员；委员)
* n. **commissionaire** (门卫；侍者)

**发音**
* 英式音标：/kəˈmɪʃ.ən/  
* 美式音标：/kəˈmɪʃ.ən/  
* 发音技巧：重音在第二个音节 **-mis-**，发短音 **/ɪ/**；结尾 **-sion** 发 **/ʃən/**，口型放松，声带不振动。

**含义**
1. **佣金，回扣**：指销售人员或代理人因完成交易而获得的报酬。
2. **委员会**：被正式任命负责调查、管理或执行特定任务的团体。
3. **委托，授权**：正式委派某人或某个机构完成某项任务或创作作品。
4. **（军官的）任命**：授予某人军队中军官的职位和权力。
5. **（错误、罪行的）犯下**：指故意做某事，尤指违法或不当行为。

**例句**
1. The real estate agent earned a **commission** of 3% on the sale of the house. (这位房地产经纪人从房屋销售中赚取了3%的**佣金**。)
2. The **commission** will investigate the cause of the factory fire. (该**委员会**将调查工厂火灾的原因。)
3. She was **commissioned** to paint a portrait of the mayor. (她被**委托**为市长画一幅肖像画。)
4. After graduating from the academy, he received a **commission** as a second lieutenant. (从军校毕业后，他被**任命**为少尉军官。)
5. The suspect was charged with the **commission** of armed robbery. (该嫌疑人被指控**犯下**武装抢劫罪。)

**联想记忆**
* **拆分法**：**com**（共同）+ **mission**（任务）→ 大家一起带着共同的任务（委员会），或者完成共同任务后分到的钱（佣金）。
* **谐音法**：发音似“可眯神”→ 卖房子拿到**佣金**时，可以眯着眼睛数钱，简直“神”了。
* **场景联想法**：想象一个**委员会**（**commission**）开会，决定**委托**（**commission**）一位艺术家创作雕塑，并支付其**佣金**（**commission**）——同一个词出现在三个场景中，一次记住。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('vulgar', '(classicism) A common, ordinary person.', '**词源与原型**  
源自拉丁语 *vulgus*（平民，大众），原指“属于普通民众的”，后引申为“粗俗、低俗的”。  
**变形**：  
**n. vulgarity**（粗俗，低俗行为）  
**adv. vulgarly**（粗俗地）  
**adj. vulgar**（粗俗的，庸俗的）  
**v. vulgarize**（使庸俗化）  

**发音**  
**音标**：英式 /ˈvʌlɡə(r)/ 美式 /ˈvʌlɡər/  
**发音技巧**：重音在第一音节“vul”，发/ʌ/时口型半开，舌后部抬起；/l/需舌尖抵上颚；/ɡ/为软腭爆破音；美式末尾/r/卷舌清晰。  

**含义**  
1. **粗俗的，低级的**：指缺乏教养或审美，令人反感。  
2. **庸俗的，不雅的**：形容言行、品味或物品显得廉价或下流。  
3. **平民的，大众的**（古义）：与贵族相对，指普通民众的。  

**例句**  
1. His **vulgar** jokes offended everyone at the dinner table.（他粗俗的笑话冒犯了餐桌上的所有人。）  
2. The painting was criticized for its **vulgar** use of bright colors and chaotic forms.（这幅画因庸俗地使用亮色和混乱构图而遭批评。）  
3. She found the reality TV show **vulgar** and refused to watch it.（她觉得这个真人秀低俗，拒绝观看。）  
4. In ancient Rome, the **vulgar** tongue referred to the language spoken by common people.（在古罗马，“平民语言”指普通民众说的语言。）  
5. He tried to impress the guests with expensive wine, but his **vulgar** display of wealth only annoyed them.（他试图用昂贵的葡萄酒给客人留下印象，但这种庸俗的炫富反而惹恼了他们。）  

**联想记忆**  
**谐音**：“挖耳屎”（vulgar）→ 当众做这种不雅动作，非常**粗俗**。  
**词根**：*vulg-*（民众）+ *-ar*（形容词后缀）→ 原指“民众的”，民众常被视为粗鄙→**粗俗的**。  
**对比联想**：**vulgar**（粗俗）↔ **cultured**（有教养的）— 看字母组合：vul→“污”（污秽），cult→“文化”（cultivate）。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('tenacious', '粘附于  
物体或  
表面；  
有粘性', '**1. 词源与原型**  
词源：源自拉丁语 **tenax**（抓牢的），词根 **ten-** 意为“抓住、持有”，与 **tenere**（持有）同源。  
原型：**tenacious**（形容词）  
变形：  
**tenaciously**（副词）  
**tenacity**（名词）  
**tenaciousness**（名词，同义词 **tenacity**）  
无动词形式，相关动词为 **hold**（抓住）或 **cling**（紧紧附着）。  

**2. 发音**  
音标：英 /tɪˈneɪʃəs/，美 /təˈneɪʃəs/  
发音技巧：重音在第二音节 **-na-**，发长元音 /eɪ/；结尾 **-cious** 发 /ʃəs/，类似中文“谢斯”的快速连读。  

**3. 含义**  
1. **坚韧不拔的**：形容人性格或行动上顽强、不轻易放弃。  
2. **紧握不放的**：指物理上牢牢抓住或粘附，难以分离。  
3. **持久的**：形容记忆、影响等持续存在且不易消退。  

**4. 例句**  
1. Despite repeated failures, her **tenacious** spirit drove her to keep trying.  
2. The glue was so **tenacious** that the paper tore before it came loose.  
3. A **tenacious** memory allowed him to recall details from decades ago.  
4. The **tenacious** lawyer refused to settle, fighting the case for three years.  
5. Ivy plants are **tenacious** climbers, clinging to walls with stubborn roots.  

**5. 联想记忆**  
技巧：拆解为 **ten**（十）+ **acious**（形容词后缀），联想“十次尝试都不放手”——**ten** 次失败后仍坚持。  
图像法：想象一只章鱼用 **十** 条触手死死抓住岩石，海浪冲打也不松开，象征 **tenacious**（紧抓、坚韧）。  
谐音法：发音近似“体（tī）内（nài）歇（shē）死”，可联想“体内有信念，歇下就会死，所以必须坚持到底”。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('manifest', '乘客清单  
货物清单  
商业车辆  
船舶运载', '**词源与原型**
词源：源自拉丁语 *manifestus*（“手可触及的”），由 *manus*（手）+ *festus*（击打）组成，原义为“用手触摸到的”，引申为“明显的、清楚的”。
原型：**manifest**（形容词/动词）
变形：
**manifestation**（名词，表现，显现）
**manifestly**（副词，明显地）
**manifested**（动词过去式/过去分词）
**manifesting**（动词现在分词/动名词）
**manifesto**（名词，宣言，声明）

**发音**
英音：/ˈmænɪfest/ 美音：/ˈmænəfest/
发音技巧：重音在第一个音节 **ˈmæn**，注意 **i** 发短音/ɪ/，**fest** 中 **e** 发/ɛ/，末尾 **t** 轻轻收住，不送气。

**含义**
1. 形容词：明显的，显而易见的——指某事物清晰可见，无需争论或证明。  
2. 动词：表明，显示（情感、特征等）——指通过外在行为或迹象使内在事物被感知。  
3. 动词：显现，出现——指事物或现象具体呈现出来。  
4. 名词：货物清单，舱单——指船上或飞机上列明所有货物的官方文件。

**例句**
1. His joy was **manifest** in every smile and gesture. （他的喜悦在每个微笑和手势中都**显而易见**。）  
2. The disease often **manifests** itself as a persistent cough. （这种疾病常常**表现**为持续咳嗽。）  
3. She **manifested** a deep sense of gratitude during the ceremony. （她在仪式上**流露出**深深的感激之情。）  
4. The captain checked the cargo **manifest** before departure. （船长在出发前核对了货物**清单**。）  
5. A new political movement began to **manifest** across the country. （一场新的政治运动开始在全国**显现**。）

**联想记忆**
“**Manifest**”可拆解为 **man**（手）+ **i**（我）+ **fest**（节日）。想象“我用手（*man*）去触摸节日（*fest*）的装饰”，这种触感让一切都变得“**明显**、**可感知**”。  
另一种方法：联想单词 **manifesto**（宣言），一份**宣言**的目的就是把立场“**清楚表明**”，与动词含义完美对应。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('dubious', '(of a statement) Arousing doubt; questionable; open to suspicion.', '**词源与原型**  
- **词源**：源自拉丁语 **dubius**（怀疑的、不确定的），与 **dubitare**（犹豫、怀疑）同根。  
- **原型**：**dubious**（adj.）  
- **变形**：  
**dubiously**（adv.）  
**dubiousness**（n.）  
**dubitate**（v.，罕见，意为“怀疑”）  
**dubitation**（n.，迟疑、怀疑）  

**发音**  
- **音标**：英 /ˈdjuː.bi.əs/，美 /ˈduː.bi.əs/  
- **发音技巧**：重音在首音节 **du-**，发长音 /djuː/ 或 /duː/；第二音节 **bi-** 弱读为 /bi/；末音节 **-ous** 读 /əs/，嘴唇自然收拢。  

**含义**  
1. **怀疑的、不确定的**：指对某事的真实性、可靠性或结果持怀疑态度。  
2. **可疑的、靠不住的**：形容事情或人可能不诚实、有问题或不可信。  
3. **暧昧的、含糊的**：指含义或结果不明确，令人难以判断。  
4. **结果未定的**：指事件尚在发展中，胜负或成败不确定。  

**例句**  
1. I’m **dubious** about his promise to finish the project on time.  
2. The company’s **dubious** financial history made investors hesitate.  
3. His explanation was **dubious** at best, full of contradictions.  
4. The match’s outcome remains **dubious** due to the heavy rain.  
5. She gave him a **dubious** look when he claimed to have seen a UFO.  

**联想记忆**  
- **词根拆解**：**du-** 像“do（做）” + **-bious** 像“bus（公交车）”——想象你坐上公交车突然怀疑：**“这车真的会按路线走吗？”**  
- **谐音法**：读作“丢比饿死”——你怀疑朋友**丢了**你的钱，**比饿死**还难受，自然满心**可疑**。  
- **场景联想**：一个人摸着下巴皱眉头，表情**dubious（怀疑）**，背景是“？”，像在问“这事靠谱吗？”') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('grudge', '深积怀恨  
长期敌意  
针对某事  
或某人  
尤因旧过  
或遭苛待', '**词源与原型**
词源：源自中古英语 **gruggen**，古法语 **grouchier** "抱怨、嘟囔"，拟声词模拟不满的咕哝声。词根 **grud-** 与 **growl**（咆哮）同源。  
原型：**grudge** (n./v.)  
变形：  
**grudging** (adj.)：勉强的、不情愿的  
**grudgingly** (adv.)：勉强地  
**grudger** (n.)：心怀怨恨的人  

**发音**
音标：英 /ɡrʌdʒ/ 美 /ɡrʌdʒ/  
发音技巧：**gr-** 发 /ɡr/，舌头轻抵上颚后弹开；**-udge** 发 /ʌdʒ/，元音短促，口型半开，结尾 **-dʒ** 需振动声带，类似于中文"举"的短促发音。

**含义**
1. 怨恨：长期累积的不满或敌意，常因嫉妒或亏欠而起  
2. 积怨：因过去伤害而怀有的持续反感  
3. 吝惜（动词）：不情愿地给予或允许，常搭配 **not grudge**  

**例句**
1. She still holds a **grudge** against him for forgetting her birthday. （她仍因他忘了她生日而心怀**怨恨**。）  
2. He has no **grudge** against his rival despite the loss. （尽管输了，他对对手毫无**积怨**。）  
3. I don''t **grudge** him his success; he earned it. （我不**吝惜**他的成功——这是他应得的。）  
4. The old man bore a lifelong **grudge** toward the family who cheated him. （老人对欺骗他的家族怀有终生的**仇怨**。）  
5. She **grudgingly** admitted that the plan was clever. （她**勉强**承认这个计划很聪明。）  

**联想记忆**
**gru** 像 "滚" + **dge** 像 "拒" → **滚开拒绝**：想象某人拒绝你的道歉让你**滚**，于是你心里记下**怨恨**。  
谐音记忆："革了挤" → 改革时被**挤**走，心中充满**怨恨**。  
场景联想：把怨气**grudge** 想象成一块**g**（恶意的石）头卡在喉咙**dge**（edge边缘），硬咽不下也吐不出。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('reckon', '计数；列举；编号；兼指；计算；核算', '**词源与原型**
词源：源自古英语 ****recenian**** “计算、数数”，进一步源自原始日耳曼语 *****rekōną**** “说明、计算”，与古斯堪的纳维亚语 **reikna** “计算”同源。
原型：**reckon**（动词原形）
变形：
**reckons**（第三人称单数）
**reckoned**（过去式/过去分词）
**reckoning**（现在分词/名词：“计算、结算、清算”）
**reckoner**（名词：“计算者、计算表”）

**发音**
音标：英式 /ˈrekən/ 美式 /ˈrekən/
发音技巧：第一个音节 **rek-** 重读，发 /rek/，第二个音节 **-on** 轻读，发 /ən/，末尾鼻腔音清晰但不要拖长。注意中间无爆破音，嘴唇自然放松。

**含义**
1. 认为、以为：表达个人看法或判断，语气比 **think** 更口语化。
2. 计算、估算：通过推理或数学方式得出大致数量。
3. 指望、依赖：用于短语 **reckon on**，表示对某事的预期或信赖。
4. 结算、清算：用于短语 **reckon with/without**，表示处理、应对或未考虑。

**例句**
1. I **reckon** it’s going to rain tomorrow. 我认为明天会下雨。
2. She **reckoned** the total cost at about $500. 她估算总花费大约为500美元。
3. We hadn’t **reckoned on** such a long delay. 我们没有预料到会耽搁这么久。
4. You’ll have to **reckon with** the boss if you’re late again. 如果你再迟到，就得面对老板了。
5. The old man **reckoned** his years of service carefully. 老人仔细计算了自己的服务年限。

**联想记忆**
拆分法：**reck**（同音“雷克”，像人名）+ **on**（在…上）→ 联想“雷克在账本上估算成本”，记住“计算/认为”的核心义。
谐音法：**reckon** 类似“热肯”→ 热心地估算价格，强调“估算”动作。
词根钩子：**reckon** 与 **reckless**（鲁莽的）同源区别：**reckon** 是要谨慎“计算”，而 **reckless** 是“不计算后果”。用这组对比帮助记忆。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('pamper', '过分呵护  
过度关注  
纵容溺爱', '**1. 词源与原型**  
词源：中古英语 *pampren*，源自荷兰语 *pamperen*（意为“纵容、娇惯”）；与古法语 *pampre*（“葡萄藤卷须”）无关，现代用法引申为“过度照顾”。  
原型：**pamper**（v. 娇惯）  
变形：  
**pampered**（adj./v. 被纵容的，pamper的过去式）  
**pampering**（adj./n. 纵容的；娇惯行为）  
**pamperer**（n. 纵容者）  

**2. 发音**  
英式音标：/ˈpæmpə(r)/  
美式音标：/ˈpæmpər/  
发音技巧：重音在首音节“pam”，**/pæ/** 短促有力，双唇紧闭后突然爆破；**/pər/** 末尾的 **r** 音在美式英语中需卷舌，英式则轻读为“puh”。注意不要把 **/æ/** 错读为 **/ɑː/**（如“palm”）。  

**3. 含义**  
1. 娇惯、纵容：对某人过度满足需求或给予优待，尤指物质或情感上的溺爱。  
2. 精心呵护：如对待身体或物品时使用舒缓、奢华的方式（如美容、保养）。  
3. 使舒适：通过特别照料让人感到放松、愉悦。  

**4. 例句**  
- Parents who **pamper** their children may unintentionally **pamper** their bad habits.  
（纵容孩子的父母可能无意中娇惯出孩子的坏习惯。）  
- After a long week, she decided to **pamper** herself with a spa day.  
（漫长的一周后，她决定用一次水疗日来犒劳自己。）  
- The hotel staff **pampered** guests with champagne and personalized services.  
（酒店员工用香槟和个性化服务纵容客人。）  
- Don’t **pamper** that stray cat too much, or it will never leave.  
（别太娇惯那只流浪猫，否则它永远不会离开。）  
- He **pampered** his vintage car with weekly waxing and mechanical checks.  
（他精心呵护自己的老爷车，每周打蜡并检查机械。）  

**5. 联想记忆**  
- **谐音法**：发音类似“拍门啪儿”→“拍门哄小孩，啪（宠爱）到溺爱”→“**pamper**”就是过度哄宠。  
- **词根法**：想象 **pam-** 像 **palm（手掌）**，用手掌把某人“捧”在手心，即“娇惯”。  
- **场景法**：联想到 **pampered pet**（被宠坏的宠物）—— 吃高级狗粮、睡羽绒垫，主人像仆人一样伺候。  
- **对比法**：**pamper** ≠ **spoil**（宠坏，带负面结果）；**pamper**更偏中性，可指适度享受（如“pamper oneself”）。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('menace', '感知威胁', '**词源与原型**  
**menace** 源自拉丁语 **minacia**（威胁），经由古法语 **menace** 进入英语，核心词根为 **min-（突出、威胁）**。  
**名词**：menace (威胁/具有威胁的人或物)  
**动词**：menace (威胁，恐吓)  
**形容词**：menacing (威胁的，险恶的)  
**副词**：menacingly (威胁地，险恶地)  

**发音**  
英音：/ˈmenɪs/；美音：/ˈmenɪs/  
发音技巧：重音在第一音节，**men** 发音类似“门”但短促，**ace** 发 /ɪs/ 而非“艾斯”，舌尖轻抵上齿龈，声带不振动。  

**含义**  
1. **名词 - 威胁**：可能造成伤害或危险的人、事物或行为。  
2. **名词 - 具有威胁性的人**：通过言行让人感到惧怕或不安的个体。  
3. **动词 - 威胁**：以伤害、惩罚或破坏来吓唬或警告某人。  
4. **动词 - 构成危险**：对某事物或环境产生潜在的破坏性影响。  

**例句**  
1. The dark clouds were a **menace** to the picnic plans.（乌云对野餐计划是个威胁。）  
2. That speeding driver is a public **menace** on the road.（那个超速驾驶的司机是路上的公共威胁。）  
3. He **menaced** the witness with a gun to force her silence.（他用枪威胁目击者，迫使她沉默。）  
4. Rising sea levels **menace** coastal cities around the world.（海平面上升威胁着全球沿海城市。）  
5. The dog bared its teeth, **menacing** anyone who came near.（那条狗龇牙咧嘴，威胁任何靠近的人。）  

**联想记忆**  
将 **menace** 拆解为 **men（男人）** + **ace（王牌）**，想象一个很有牌面的男人用凶狠表情发出威胁——“王牌男人在**威胁**你”。  
或联系拼音谐音“**闷没事**”：有人总闷着没事找茬，对别人进行**威胁**，显得很“闷没事（menace）”。  
同源词助记：**menace** 与 **minatory（威胁性的）**、**amenable（顺从的，原义为“可被威胁导向的”）** 共享 **min-** 词根，统一感受“威胁、突出”的语义场。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('predisposition', '易感性  
易倾向  
易患病  
易受感  
健康隐患', '### 词源与原型
- 词根词缀：**pre-**（前、预先） + **disposition**（倾向、性情） → 预先形成的倾向
- 原型：**predispose**（动词，使倾向于）
- 变形：
**predisposition**（名词）  
**predisposed**（形容词）  
**predispose**（动词）  
**predisposedly**（副词）

### 发音
- 音标：英 /ˌpriː.dɪs.pəˈzɪʃ.ən/ 美 /ˌpriː.dɪs.pəˈzɪʃ.ən/  
- 发音技巧：重音在 **-si-** 音节；**pre-** 读作 /priː/（长音）；**dis-** 读作 /dɪs/；**-po-** 读作 /pə/（弱读）；**-si-** 读作 /zɪʃ/；**-tion** 读作 /ən/

### 含义
1. 易感性（医学）：指个体对某种疾病或健康问题的先天或后天倾向。  
2. 倾向性：指一个人在性格、行为或反应上的预先存在的偏好或趋势。  
3. 素因（哲学/心理学）：指先于经验存在、影响后续发展的内在条件。

### 例句
1. **Genetic testing can reveal a predisposition to certain cancers.**（基因检测能揭示对某些癌症的易感性。）  
2. **Her childhood experiences created a predisposition for anxiety in new situations.**（她的童年经历使她在新环境中容易焦虑。）  
3. **The team’s winning streak was due to a predisposition for aggressive offense.**（该队的连胜源于其对激进进攻的倾向性。）  
4. **Patients with a family history of diabetes have a higher predisposition for the disease.**（有糖尿病家族史的患者对该病有更高的易感性。）  
5. **His philosophical predisposition led him to question every assumption.**（他的哲学素因使他质疑每一个假设。）

### 联想记忆
- **记忆技巧**：分解为“**pre**（预先）+ **disposition**（布局）”，想象在疾病或性格“布局”前就画好了蓝图——你的 **predisposition** 就是那张预存的“倾向地图”。  
- **联想方法**：联系“**pre-dispose**”（预先放置）：一个小孩被放在钢琴前（pose）很久，就有了成为音乐家的 **predisposition**。  
- **视觉化**：想象一个天平（balance），一边**预先加好**了重物（predisposition），于是天平自然偏向那一侧——任何外界刺激都会朝这个方向倾斜。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('wail', '长声哭嚎  
常为高音  
尤指悲恸  
或极痛苦', '**词源与原型**  
**词源**：源自古北欧语 **ˈvæla**（哀号），拟声词，模仿哭喊声。  
**原型**：wail（动词/名词）  
**变形**：  
**wails**（第三人称单数）  
**wailed**（过去式/过去分词）  
**wailing**（现在分词/动名词）  

**发音**  
**音标**：英 /weɪl/ 美 /weɪl/  
**技巧**：双元音 /eɪ/ 饱满，由/e/滑动到/ɪ/，舌位从低到高；尾音/l/舌尖抵上齿龈，声带振动。  

**含义**  
1. **痛哭；哀号**：因极度悲伤或痛苦而发出长而响亮的哭声。  
2. **（风或警报器）呼啸；尖啸**：形容物体发出高亢、凄厉的声响。  
3. **悲叹；抱怨**：以强烈情绪表达不满或悲痛。  

**例句**  
1. The mourners **wailed** loudly at the funeral.（送葬者在葬礼上放声痛哭。）  
2. The wind **wailed** through the cracked windows all night.（风整夜从破裂的窗缝中尖啸而过。）  
3. She **wailed** that no one ever listened to her.（她哭诉没人听她的心声。）  
4. The baby’s **wailing** kept everyone awake.（婴儿的嚎哭让所有人都无法入睡。）  
5. Sirens **wailed** as the ambulance raced through the city.（救护车疾驰过城市时，警笛呼啸不断。）  

**联想记忆**  
**记忆技巧**：将 **wail** 拆解为 **w**（谐音“呜”）+ **ail**（痛苦）。想象“呜”地发出痛苦哭喊，如“呜呜哀嚎”。  
**联想**：电影《泰坦尼克号》中沉船后漂浮的乘客，因寒冷与绝望发出 **wailing** 声音，凄厉堪比海风声。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('periodical', '定期刊物  
但非日刊', '**词源与原型**  
词根：**period**（周期）+ **-ical**（形容词后缀，表示“与...相关的”）→ 指“与周期性相关的” → 引申为“定期出版的刊物”。  
原型：**periodical**（n. 期刊；adj. 定期的）  
变形：  
**periodical** (n./adj.)  
**periodically** (adv. 定期地)  
**periodicity** (n. 周期性)  

**发音**  
音标：英 /ˌpɪəriˈɒdɪkl/ 美 /ˌpɪriˈɑːdɪkl/  
技巧：重音在第三个音节 **-od-**；**-ical** 结尾的单词常轻读为 /ɪkl/，注意 /ɪə/（英）或 /ɪ/（美）的元音区分，**period** 中 **e** 发音类似“皮”的短音。  

**含义**  
1. 期刊：定期出版的杂志或学术刊物  
2. 定期的：按一定时间间隔发生的  
3. 周期性的：具有规律性循环特征的  

**例句**  
1. She subscribes to a monthly **periodical** about gardening.  
2. The library has a vast collection of historical **periodicals**.  
3. Our team conducts **periodical** safety inspections every quarter.  
4. The machine requires **periodical** maintenance to avoid breakdowns.  
5. **Periodically**, the organization publishes a newsletter to update members.  

**联想记忆**  
- **词中词法**：拆解为 **period**（周期）+ **-ical**（形容词）→ “周期性的东西” → 正好对应“定期出版的刊物”，想象一本杂志每 **period**（时期）准时到来。  
- **场景联想**：把 **periodical** 与 **magazine** 绑定，**period** 像时钟的周期滴答声，**-ical** 像“一摞”纸 → 时钟每滴答一次就多一摞新杂志。  
- **谐音法**：谐音“批阅奥迪科”→ 批阅论文的教授定期开车（奥迪）去取 **periodical**（期刊）。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('wither', '枯萎  
凋零  
干涸  
缺水', '1. **词源与原型**
**词根**：源自古英语 **widerian**（意为“枯萎、干涸”），与德语 **verwittern**（风化、衰败）同源，核心语义为“水分流失导致收缩/衰败”。
**变形**：
**第三人称单数**：withers
**过去式**：withered
**过去分词**：withered
**现在分词**：withering
**形容词**：withered（枯萎的、憔悴的）；withering（使枯萎的、毁灭性的，如“withering look”轻蔑的一瞥）
**名词**：witheredness（枯萎状态）

2. **发音**
**音标**：英式 /ˈwɪð.ər/；美式 /ˈwɪð.ɚ/
**发音技巧**：**/w/** 双唇收圆突出，**/ɪ/** 短促开口音（类似“衣”但舌尖抵下齿），**/ð/** 舌尖轻触上齿背发浊辅音（注意不要读成/z/或/d/），**/ər/** 卷舌音（美式）或非卷舌的非重读元音（英式）。整体重音在第一音节。

3. **含义**
1. **（植物）枯萎、凋谢**：指因缺水、疾病或季节变化而失去水分、变得干枯萎缩。
2. **（生命/活力）衰退、消亡**：比喻人的精力、希望、爱情等逐渐减弱直至消失。
3. **（自信心/力量）使凋萎、使畏缩**：常以被动或及物形式出现，表示用眼神、批评等压倒性力量使对方退缩或难堪。

4. **例句**
- The extreme heat caused the flowers to **wither** within hours.（极端高温使几小时内花朵枯萎。）
- Without proper care, their enthusiasm for the project began to **wither** away.（缺乏妥善照料，他们对项目的热情开始消退。）
- She shot him a **withering** glance that silenced his protest instantly.（她投来一个令人畏缩的目光，立刻让他的反驳哑火。）
- As the drought continued, crops **withered** in the fields, threatening the village’s food supply.（干旱持续，田里的庄稼枯萎，威胁着村庄的粮食供应。）
- The old man’s strength had **withered** with age, yet his spirit remained fierce.（老人的体力随年龄增长而衰退，但精神依然矍铄。）

5. **联想记忆**
**视觉联想**：想象一朵花在烈日下逐渐**萎缩、下垂**，叶片边缘卷曲变黄——图形记忆“**W**”形状像干枯的茎秆弯折，而“**ither**”谐音“一折”，即“一折就断”。
**对比记忆**：**weather**（天气）→ 恶劣**天气**（weather）让植物**枯萎**（wither），区别是“ea”被“i”取代，像“水分（water中的wa）变成‘i’（短小的点）”代表水分蒸发殆尽。
**场景口诀**：“烈日**wither**花凋零，信心遇挫也凋停——轻蔑一瞥使人**wither**，力量全无如枯形。”') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('premise', '前提  
预设  
基础  
条件  
假定', '**词源与原型**  
词源：源自拉丁语 *praemissa*（前置的提议），由前缀 **prae-**（在前）和 **mittere**（发送）构成，原意为“放在前面的陈述”。  
变形：  
**premise** (n.) 前提，假设；  
**premises** (n. 复数) 房屋建筑及附属土地；  
**premise** (v.) 以…为前提，假定；  
**premised** (adj.) 以…为基础的；  
**premising** (v. 现在分词) 假定。  

**发音**  
英音：/ˈpremɪs/；美音：/ˈpremɪs/。重音在第一音节 **pre-**，发音类似“普瑞米斯”，注意 **-mise** 中的 **i** 为短元音，舌位低，嘴微微张开，不要读成长音“米斯”。  

**含义**  
1. 前提：逻辑推理中作为结论依据的假设或陈述。  
2. 前提（复数 premises）：建筑物及其所属的土地，尤指商业或办公场所。  
3. (动词) 以…为前提：在论述或行动前先假定某事实成立。  

**例句**  
1. The argument fails because its **premise** is false.（这个论证不成立，因为它的**前提**是错误的。）  
2. The company moved to new **premises** last month.（公司上个月搬到了新的**办公场所**。）  
3. The theory is **premised** on the idea that all humans are equal.（该理论**以**所有人平等这一理念**为前提**。）  
4. Smoking is banned on the **premises**.（该**场所内**禁止吸烟。）  
5. Before we discuss solutions, let’s establish the basic **premise** of the problem.（在讨论解决方案前，先确定问题的基本**前提**。）  

**联想记忆**  
将 **premise** 拆解为 **pre**（在前面）+ **mise**（音似“迷思”）：推理前先摆在前面的“迷思”（假设）就是**前提**。复数 **premises**（场所）可联想为“前提的房子”→ 假设成立后才能立足的“房屋土地”。逻辑题中常出现“如果前提成立，则结论成立”，记牢 **pre=前**，**mise=放**，即“提前放好的条件”。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('slab', '大块平板  
实心扁平', '### 词源与原型
词源：源自古法语 **escandre**（意为“石板、碎片”），后融入中古英语 **sclabbe**，最终简化为 **slab**，与“片状物体”的概念相关。  
原型：**slab**（名词）  
变形：  
**slab** (n.) 平板、厚片  
**slabbed** (adj.) 铺成平板的  
**slabbing** (n./v.) 切割成厚片（动名词/现在分词）  
**slabstone** (n.) 石板  
**slabby** (adj.) 板状的、黏稠的

### 发音
音标：英式 /slæb/；美式 /slæb/  
发音技巧：发 **/s/** 时舌尖抵住上齿龈，气流从缝隙挤出；**/l/** 时舌尖顶住上颚前部；**/æ/** 时嘴巴张大，舌尖抵下齿，类似“啊”但更短促；**/b/** 双唇紧闭爆破发声。整体连读，结尾 **/b/** 不要拖音。

### 含义
1. 石板/厚板：一块平坦、厚实的材料（如石头、木头、金属）。  
2. 厚片固体：切下的大块固态物质（如蛋糕、肉、肥皂）。  
3. 板状结构：建筑中使用的预制混凝土板。  
4. 石板路面：铺在地上的平整石板。  
5. （俚语）手术台或停尸台：医院中放置尸体的扁平台面。

### 例句
1. The kitchen counter was made of a single **slab** of polished granite.  
2. He cut a thick **slab** of bread and buttered it generously.  
3. Workers lifted the concrete **slab** into place with a crane.  
4. The old pathway was paved with uneven stone **slabs**.  
5. In the morgue, the body lay on a cold metal **slab**.

### 联想记忆
- **记忆技巧**：将 **slab** 拆解为 **s**（蛇）+ **lab**（实验室）——想象实验室里有一条蛇躺在厚厚的石板（**slab**）上。  
- **联想**：“石板”像一块巨大的 **slab**，敲击时会发出“斯拉吧”声（sl-ab）。  
- **对比记忆**：**slab** 侧重“厚而平”，不同于 **slice**（薄片）或 **block**（方块）。可结合蛋糕店场景：点一块厚厚的巧克力蛋糕（**a slab of cake**）。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('shamble', '递升台，逐级台，堆矿阶，层递架', '**词源与原型**
- **词源**：源自中古英语 *schamilen*，可能拟声词，模仿蹒跚行走时脚拖地的声音，与 **shamble**（肉摊、肉铺）同源，原指“肉铺摆肉的木凳”，后引申出“拖沓行走”的姿态。
- **原型**：**shamble**（v./n.）
- **变形**：
- **shambling**（adj./n. 蹒跚的/蹒跚步态）
- **shambled**（v. 过去式/过去分词）
- **shambly**（adj. 蹒跚的）
- **shambler**（n. 蹒跚而行的人/动物）

**发音**
- **音标**：英 /ˈʃæmbl/  美 /ˈʃæmbl/
- **发音技巧**：**ʃ** 如“嘘”的起始音，嘴唇向前突出；**æ** 类似“爱”的短促音，口型较大；**mbl** 连读时 **m** 双唇闭合并振动声带，**b** 双唇爆破，**l** 舌尖抵上齿龈，气流从舌侧流出。整体重音在第一音节。

**含义**
1. **vi. 蹒跚而行**：指身体摇晃、脚步拖沓地行走，常因疲惫、衰老或受伤致姿态不稳。
2. **n. 蹒跚的步态**：形容拖沓、不稳的行走方式。
3. **n. (常用复数shambles) 混乱场面**：指混乱、狼藉或破坏后的状态。

**例句**
1. The old man **shambled** slowly across the street, clutching his cane. （老人拄着拐杖蹒跚地穿过街道。）
2. After the party, the room was a complete **shamble** with broken glasses everywhere. （派对结束后，房间里一片**狼藉**，到处都是碎杯子。）
3. The zombie **shambled** toward the survivors, its arms outstretched. （僵尸伸出双臂，蹒跚地向幸存者走去。）
4. His **shambling** gait suggested he had been walking for hours without rest. （他**蹒跚**的步伐暗示他已不休息地走了数小时。）
5. The project turned into a **shamble** due to lack of planning. （由于缺乏规划，该项目变成了一团**糟**。）

**联想记忆**
- **联想口诀**：“**沙步**”（谐音）——想象双脚像踩在**沙**地里，沉重拖沓，只能“**蹒跚****步**行”。
- **场景记忆**：电影中的**僵尸**（zombie）总是双臂前伸、脚步拖地而行，这种姿态就是典型的 **shamble**。同时，僵尸出没的场所往往一片 **shamble**（混乱）。
- **词根拆分**：**sham**（假装）+ **ble**（能）→ 假装“能”走实则拖沓，或把“**混乱**”场面联想为“**撒谎**（sham）导致的**ble**（烂摊子）”。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('jumble', '混杂之物', '**词源与原型**
词源：可能源自中古英语 **jumelen**（混合），与 **jump** 同源，模仿摇晃混合的动作。
原型：**jumble** (v./n.)
变形：
**jumbled** (adj.)
**jumbling** (adj./v. 现在分词)
**jumbles** (n. 复数 / v. 第三人称单数)
**jumbly** (adj. 杂乱无章的)

**发音**
英式：/ˈdʒʌmbl/ 美式：/ˈdʒʌmbl/ 发音技巧：**j-** 发 /dʒ/ 音，类似“知”的浊化；**-umble** 发 /ʌmbl/，唇部自然张开，舌头抵住上颚发 /m/ 后迅速滑向 /bl/，末尾 **-le** 轻读不卷舌。

**含义**
1. 混乱/杂乱：指物体或思绪杂乱无章地混合在一起的状态。
2. 使混乱：指将东西胡乱地混在一起，导致无序。
3. 混杂的一堆：指一堆杂乱的物品或信息。
4. 旧货义卖：指义卖会上摆放的廉价杂货（英式用法）。
5. 谜语：专指 **jumble** 字谜游戏，需将打乱的字母重组为单词。

**例句**
1. The **jumble** of cables behind the desk made it impossible to find the right charger. (桌上的电缆乱作一团，根本找不到正确的充电器。)
2. Her thoughts were **jumbled** by the sudden news, leaving her speechless. (突如其来的消息让她思绪混乱，说不出话来。)
3. He **jumbled** all the photos together in a box, mixing holiday snaps with work documents. (他把所有照片胡乱塞进一个盒子，假日快照和工作文件混在一起。)
4. She bought a vintage lamp at the church **jumble** sale for only two pounds. (她在教堂的旧货义卖会上只用两英镑就买了一盏复古台灯。)
5. The newspaper’s daily **jumble** puzzle challenges readers to unscramble the letters into a common word. (报纸每日的字母重组谜题挑战读者将打乱的字母拼成常用单词。)

**联想记忆**
记忆技巧：想象 **jumble** 和 **jump** 发音相似——当你把一堆东西 **jump**（跳）起来再落下，它们就会变成 **jumble**（混乱的一堆）。或者用画面法：一个 **J** 字形的手臂把不同颜色的积木（-umble 像umble/umble积木声）胡乱搅拌在一起，形成“混乱景象”。可重复默念口诀：“**jump** 起来就 **jumble**，乱成一团无秩序。”') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('sprawl', '笨拙散漫', '**词源与原型**
词源：源自古英语 **sprawlian**，意为“伸展四肢”，与中古荷兰语 **sprawlen** 同源，本义是“手脚无目的地乱动、伸展开”。
原型：**sprawl**
变形：
n. **sprawl**（散乱延伸的状态/城市无序扩张）
v. **sprawl**（v. 伸展四肢坐或躺；散乱地延伸）
adj. **sprawling**（蔓延的、散乱扩展的）
adv. **sprawlingly**（散乱地、蔓延地）

**发音**
音标：英 /sprɔːl/ 美 /sprɔːl/
发音技巧：注意**/spr/** 连读，先发 **/s/** 后迅速过渡到 **/p/** 再发 **/r/**，舌尖轻卷；元音 **/ɔː/** 类似“奥”但嘴巴略扁，末尾 **/l/** 舌尖抵上颚。

**含义**
1. 伸展四肢坐或躺：手脚随意张开、懒散地坐卧的样子
2. 散乱地延伸：建筑、城市等无计划地向四周杂乱扩展
3. 杂乱的一团：物体或事物毫无秩序地散开分布

**例句**
1. After a long hike, he **sprawled** on the grass, staring at the sky.（长途徒步后，他四肢摊开躺在草地上，望着天空。）
2. The city **sprawls** for miles in every direction, devouring farmland.（城市向四周绵延数英里，吞噬着农田。）
3. Books and papers **sprawled** across the entire desk, leaving no space.（书籍和文件散乱地铺满整个书桌，不留一点空隙。）
4. We sat on the couch, **sprawled** like lazy cats watching TV.（我们像懒猫一样摊坐在沙发上看电视。）
5. The **sprawl** of suburban housing has turned the landscape into a concrete jungle.（郊区住宅的无序蔓延把风景变成了混凝土丛林。）

**联想记忆**
联想画面：一只**蜥蜴**（sprawl 发音类似“四爪了”）趴在石头上，**四爪**尽量分开、贴着石面，显得懒洋洋又无规划。记忆口诀：**“四爪了（sprawl）——四肢一伸，城市散开没边了”**。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('inert', '惰性物质', '**词源与原型**
词根：**in-**（不，无）+ **-ert**（来自拉丁语 *ars/art-*，意为“技能、活力、作用”），字面意思“无活力、不活跃”。
单词原型：**inert**（adj.）
变形：
**inertly**（adv.）
**inertness**（n.）
**inertia**（n.，物理/比喻惯性）
**inertial**（adj.，惯性的）

**发音**
英式音标：/ɪˈnɜːt/
美式音标：/ɪˈnɝːt/
发音技巧：重音在第二音节“-ert”；首音节“in-”弱读为短元音 /ɪ/；美式发音中“er”卷舌明显，读作 /ɝː/，类似中文“额特”但舌尖后卷。

**含义**
1. **惰性的，不活泼的**：指物质缺乏化学反应活性，或物体不易移动或改变状态。
2. **迟钝的，无生气的**：指人或行为缺乏活力、精神或动机，显得呆滞。
3. **无自动力的**：指事物自身不能产生动力或功能，依赖外力驱动。

**例句**
1. **Noble gases are chemically inert**, meaning they rarely form compounds. （惰性气体化学性质不活泼，意味着它们很少形成化合物。）
2. The patient’s body remained **inert** on the hospital bed, barely breathing. （病人的身体在病床上保持**静止**，几乎不呼吸。）
3. Years of office routine had made his mind **inert** and resistant to new ideas. （多年的办公室例行公事使他的思维变得**迟钝**，抗拒新想法。）
4. The car sat **inert** in the garage, its engine dead and tires flat. （那辆汽车**一动不动**地停在车库里，引擎熄火，轮胎瘪了。）
5. **Inert** components in the mixture do not participate in the chemical reaction. （混合物中的**惰性**组分不参与化学反应。）

**联想记忆**
1. **拆分法**：**in**（不）+ **ert**（art“艺术/活力”的变体）→ “没有艺术活力” → **惰性的，无生气的**。
2. **对比法**：**inert** ≈ **inactive**（不活跃），其反义词 **alert**（警觉的）共享词根“-ert”，但前缀不同：**in-** 否定 → 不警觉 = 迟钝；**a-** 朝向 → 警觉。
3. **谐音法**：读作“伊-讷特”，可联想“一**个**人**讷**（迟钝、不说话）**特**别” → 形容人特别**迟钝、不活泼**。
4. **场景法**：想象一块 **inert** 的铁块沉在水底，既不起化学反应也不动，而 **inertia**（惯性）就是它“懒得动”的物理属性。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('revelation', '揭露', '**词源与原型**  
词根：**re-**（回，再次） + **vel**（覆盖，源自拉丁语*velare*“遮盖”） + **-ation**（名词后缀，表行为或结果）。意为“揭开遮盖之物”，引申为“揭露、启示”。  
原型：**revelation**（名词）  
变形：  
**reveal**（动词：揭示）  
**revealer**（名词：揭示者）  
**revelatory**（形容词：启示性的）  
**revealing**（形容词：揭露性的；名词：揭露行为）  
**unrevealed**（形容词：未揭露的）  

**发音**  
英式：/ˌrev.əˈleɪ.ʃən/  
美式：/ˌrev.əˈleɪ.ʃən/  
技巧：重音在倒数第二个音节“**leɪ**”；注意**re-**发短音/rev/，**-ation**结尾发/ʃən/，避免吞掉中间的“ə”音。  

**含义**  
1. **揭示、揭露**：揭开原本隐藏或未知的事物。  
2. **启示、天启**：尤指神或超自然力量传达的真理。  
3. **惊人发现**：令人惊讶或出乎意料的真相。  
4. （《圣经》中的）**《启示录》**：特指新约最后一卷书。  

**例句**  
1. The scientist’s **revelation** about the virus’s origin changed the entire treatment plan.（科学家关于病毒起源的**揭示**改变了整个治疗方案。）  
2. In the Bible, the **Revelation** to John describes the end of the world.（在《圣经》中，约翰得到的**启示录**描述了世界末日。）  
3. Her sudden **revelation** that she had been adopted shocked the family.（她突然**透露**自己是被收养的，震惊了家人。）  
4. The documentary offered a **revelation** into the corrupt practices of the government.（这部纪录片**揭露**了政府的腐败行为。）  
5. For me, learning to meditate was a personal **revelation** about the power of mindfulness.（对我而言，学习冥想是一次关于正念之力的个人**启发**。）  

**联想记忆**  
- **拆解记忆**：“**reveal**（揭露）”+“**tion**（名词后缀）”=“揭露出来的东西”。想象一个魔术师拉开帷幕（**vel-**），露出隐藏的真相——revelation就是“拉开帷幕那一刻”。  
- **场景联想**：电影中侦探掀开白布，尸体真相大白，感叹“This is a shocking **revelation**!”  
- **谐音**：“瑞味来深”——“瑞士的（瑞）味道（味）终于（来）深入（深）”，联想成“瑞士奶酪的真实味道被揭露，令人惊讶。”  
- **词源反义**：词根**vel-**（遮盖）的反义词是**de-**（去掉）+**vel** = **devel**（揭开，但英文develop原本是“揭开卷轴”，引申为“发展”）。记住“revelation是‘把遮盖再（re-）揭开’一次”。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('prescribe', '开具处方  
（针对特定患者，在许可权限下）', '**词源与原型**
词根：**pre-**（在前）+ **scribe**（写），拉丁语 *praescribere* 意为“事先写、命令”，字面指“写在前”，引申为“规定、开处方”。
变形：
**prescribe** (v. 规定，开药方)
**prescriber** (n. 开药者，规定者)
**prescribable** (adj. 可规定的，可开药的)
**prescription** (n. 处方，规定，指示)
**prescriptive** (adj. 规定的，指示性的，约定俗成的)
**prescriptively** (adv. 规定地，约定俗成地)

**发音**
英式音标：/prɪˈskraɪb/ 美式音标：/prɪˈskraɪb/
发音技巧：重音在第二个音节 **-scribe**，**pre-** 读短音 /prɪ/，**scribe** 中 /skraɪb/，结尾 /b/ 需清晰爆破，双唇闭合后突然打开。

**含义**
1. 开药方：医生为治疗疾病而正式建议使用某种药物。
2. 规定，命令：以权威方式指定或制定规则、要求或行为准则。
3. 指定，推荐：由于特定原因而建议或限定某种做法或用法。

**例句**
1. The doctor **prescribed** antibiotics to treat the infection. （医生开了抗生素来治疗感染。）
2. The law **prescribes** strict penalties for drunk driving. （法律对酒驾规定了严厉的处罚。）
3. This guidebook **prescribes** a three-step approach to budgeting. （这本指南推荐了一套三步理财法。）
4. You must follow the dosage exactly as **prescribed** by the pharmacist. （你必须完全按照药剂师规定的剂量服用。）
5. The contract **prescribes** that all disputes be settled through arbitration. （合同规定所有争议应通过仲裁解决。）

**联想记忆**
将单词拆分为 **pre-**（向前/提前）和 **scribe**（写）→“提前写下规则”即为规定；“提前写下用药指示”即为开处方。
联想谐音“劈死快捕”——医生开处方说“快去（用）药，劈死（病菌）快捕（捉）”——记住“开药方”的核心含义。也可联想医生在处方单上“提前写”下药名，所以是“预先写”+“命令”。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('lucid', '一个  
清醒  
的梦', '### 1. 词源与原型  
**词源**: 源自拉丁语 **lucidus**，意为“明亮的、清晰的”，由 **lux**（光）衍生而来。  
**词根**: **luc-** = light（光）。  
**同源词**: **translucent**（半透明的）、**lucid** / **lucidity**（透明、清晰）、**elucidate**（阐明）。  
**变形**:  
**lucid** (adj. 清晰的)  
**lucidly** (adv. 清晰地)  
**lucidity** (n. 清晰、清醒)  
**lucidness** (n. 明亮、透明性)  

### 2. 发音  
**音标**: 英式 /ˈluːsɪd/ 美式 /ˈluːsɪd/  
**发音技巧**: 重音在第一音节，**u** 发长音 /uː/ 如“**food**”，**cid** 发 /sɪd/ 如“**acid**”。注意 **c** 在 **i** 前读 **/s/** 而非 /k/。  

### 3. 含义  
1. **清晰的、易懂的**：指表达或思想容易理解，不模糊（如文字、语言）。  
2. **清醒的、神志明澈的**：指精神状态正常，不是模糊或混乱的（尤指在梦境或疾病中）。  
3. **明亮的、透明的**：指光线充足或可透视（如液体、宝石）。  

### 4. 例句  
- **含义1 - 清晰表达**: Her **lucid** explanation made the complex theory easy to grasp.  
- **含义2 - 神志清明**: After the fever subsided, he became **lucid** again and recognized his family.  
- **含义2 - 清醒梦**: I had a **lucid** dream where I knew I was dreaming and could control the plot.  
- **含义3 - 明亮**: The **lucid** stream revealed every pebble on its bed.  
- **含义1 - 比喻清晰**: The author’s **lucid** prose cuts through bureaucratic jargon.  

### 5. 联想记忆  
- **视觉联想**: 想象 **光（luc-）** 照入迷雾，一切变得 **清晰可见**（**lucid**）。  
- **单词拆分**: **lu**（发音类似“露”）+ **cid**（“sɪd”像“sid”谐音“细的”）→ 露珠冲洗后 **细小透亮**，象征 **透明清晰**。  
- **场景记忆**: 当老师用**lucid**语言解释难题后，你恍然大悟（**Ah, light!**）。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('frugal', '节省开销  
避免浪费', '**1. 词源与原型**  
词源：源自拉丁语 **frugalis**，来自 **frux**（果实、收获），原指“用于果实、有益的”，后引申为“节约的、节俭的”。  
原型：**frugal**（adj.）  
变形：  
**frugality**（n. 节俭）  
**frugally**（adv. 节俭地）  
**unfrugal**（adj. 不节俭的）  
**frugalness**（n. 节俭）  

**2. 发音**  
音标：英 /ˈfruːɡl/，美 /ˈfruːɡl/  
发音技巧：第一个音节 **fru-** 发长音 /fruː/，类似“夫入”连读但轻快；第二个音节 **-gal** 发 /ɡl/，舌尖抵上颚发“苟”的轻声，整体重音在首音节。  

**3. 含义**  
1. **节俭的，节约的**：指在花钱或使用资源时十分节省，不浪费。  
2. **朴素的，简朴的**：形容生活或物品简单、不奢华。  

**4. 例句**  
- **She is a frugal shopper** who always looks for discounts and uses coupons.  
- **Living a frugal lifestyle** allowed him to save enough money for early retirement.  
- The monk’s **frugal meal** consisted of only bread and water.  
- Despite his wealth, he remained **frugal** and never bought expensive cars.  
- **Frugal use of water** is essential during the drought season.  

**5. 联想记忆**  
- **词根联想**：把 **fru-** 联想成 **fruit**（果实），果实是自然的馈赠，要珍惜利用（不浪费=节俭）。  
- **谐音记忆**：发音类似“富入锅”——富有的钱放入锅里（存起来不花）→ **节俭**。  
- **场景联想**：想象一只**青蛙（frog）**在雨中用荷叶接水，只取所需不浪费→ **frugal**（青蛙+节省）。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('crevice', '缝隙  
裂缝  
裂口', '### 1. 词源与原型
**词源**: 源自拉丁语 **crepare**（意为“爆裂、破裂”），后经古法语 **crevace** 演变为中古英语 **crevice**，指岩石或地面的裂缝。
**原型**: **crevice**（名词）
**变形**:  
**crevice** (n.)  
**creviced** (adj.)  
**crevice-like** (adj.)

### 2. 发音
**音标**: 英式 /ˈkrevɪs/；美式 /ˈkrɛvɪs/  
**发音技巧**: 重音在第一个音节 **cre-**，发音时舌尖抵住上齿龈，发 **/kr/** 清晰爆破音；第二个音节 **-vice** 中的 **v** 需上齿咬下唇，**i** 发短元音 /ɪ/，结尾 **s** 轻读不拖音。

### 3. 含义
1. **裂缝、裂隙**：指岩石、墙体或地面上的窄而深的狭缝。  
2. **（皮肤或表面的）小裂口**：如干燥皮肤的细微裂纹。  
3. **（抽象）分歧、裂痕**：比喻人际关系或思想上的微小隔阂。

### 4. 例句
1. The climber wedged his fingers into a **crevice** to gain a foothold.  
（攀岩者把手指塞进一道 **裂缝** 以寻找立足点。）  
2. Water seeped through every **crevice** in the old stone wall.  
（水从旧石墙的每一道 **裂缝** 中渗入。）  
3. Cold wind whistled through the **crevices** of the wooden cabin.  
（冷风穿过木屋的 **裂隙** 呼啸而入。）  
4. He noticed a tiny **crevice** in the vase where the glaze had cracked.  
（他注意到花瓶釉面裂了一道细小的 **裂纹**。）  
5. The argument left a subtle **crevice** in their friendship.  
（那次争论在两人友谊中留下了一道微妙的 **裂痕**。）

### 5. 联想记忆
**象形联想法**: 想象字母 **c** 像一道弯曲的缝隙，**r** 像岩石的棱角，组合成 ** crevice** 就是“岩石裂开的缝”。  
**谐音记忆法**: 发音类似“哭瑞维斯”→ 眼泪哭到瑞维斯（人名）的 **裂缝** 里。  
**场景关联**: 沙漠中干裂的地面（**crevice**）里钻出一只蝎子——强化“窄缝”的印象。  
**词根串联**: 同源词 **creak**（嘎吱响）→ 旧地板 **crevice** 在压力下发出 **creak** 声。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('pathos', '感人性  
动情性  
触情力  
激情感  
悲悯性  
感染性  
哀婉质', '**词源与原型**  
词源：源自希腊语 **pathos**，意为“苦难、情感、经历”，与 **path-**（感受、病痛）相关，同根词有 **sympathy**（同情）、**apathy**（冷漠）、**pathology**（病理学）。  
原型：**pathos**（名词）  
变形：  
**pathetic**（形容词：可怜的、可悲的）  
**pathetically**（副词：可怜地、可悲地）  
**empathy**（名词：共情）  
**apathy**（名词：冷漠）  

**发音**  
音标：英式 /ˈpeɪθɒs/，美式 /ˈpeɪθɑːs/  
技巧：重音在第一个音节 **pei-**，**th** 发音为清齿龈塞擦音 /θ/（舌尖轻触上齿，气流从缝隙挤出），**os** 在美式英语中开口度稍大可读作 /ɑːs/，避免读成“佩索斯”。  

**含义**  
1. **感染力**：指文学、艺术作品中能唤起听众或观众同情、悲伤或共鸣的特质  
2. **怜悯**：一种引发人自然同情或哀伤的情感基调  
3. **痛苦感**：在修辞学中指通过描述苦难来触动情绪的手法  

**例句**  
1. The author’s description of the orphan’s loneliness was filled with such **pathos** that many readers wept.  
2. The politician’s speech relied on cheap **pathos**, manipulating the crowd’s fear rather than reason.  
3. Shakespeare’s tragedies achieve their **pathos** through the eloquence of dying heroes.  
4. There was a quiet **pathos** in the old man’s smile, hinting at a lifetime of losses.  
5. Critics praised the film for balancing **pathos** with humor, avoiding melodrama.  

**联想记忆**  
- 拆分记忆：**path**（路径）+ **os**（操作系统）→ 想象“站在一条悲伤的路径上，系统崩溃了”来记住“痛苦/感染力”。  
- 场景联想：一个孩子丢失了气球（温情场景）→ **pathos** 就是这种“让你心头一紧的哀伤感”。  
- 同根词串联：**sympathy**（同情） + **pathos** → 关键都是“感受”（path-），**pathos** 是艺术中的“情感冲击”，**sympathy** 是来自他人的“共情反应”。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('frantic', '疯子  
疯人  
狂人  
癫者  
疯癫', '**词源与原型**
词源：源自拉丁语 **phreneticus**，意为“精神错乱的”，后经古法语 **frenetique** 演变为中古英语 **frenetik**，最终简化为 **frantic**。
原型：**frantic**（形容词）
变形：  
**frantically**（副词）  
**franticness**（名词）  
**frenetic**（形容词变体，同源近义词）  
**frenzy**（名词，指疯狂状态）

**发音**
音标：英音 /ˈfræntɪk/，美音 /ˈfræntɪk/  
发音技巧：重音在第一个音节 **fran-**，注意字母 **a** 发 /æ/ 类似中文“爱”但不拉长，末尾 **-tic** 轻读为 /tɪk/，舌尖抵上齿龈后快速弹开。

**含义**
1. **狂乱的，疯狂的**：形容因极度焦虑、恐惧或兴奋而失去控制的状态。  
2. **匆忙的，慌乱的**：形容行为急迫、无条理，通常源于时间压力。  
3. **（非正式）极度的，强烈的**：口语中用于强调情绪的强度，如“**frantic** 努力”。

**例句**
1. When the fire alarm rang, the crowd became **frantic** and rushed toward the exits.  
2. She made a **frantic** search for her lost passport just minutes before the flight.  
3. The mother’s voice sounded **frantic** as she called for her missing child.  
4. He worked at a **frantic** pace to meet the midnight deadline.  
5. Their **frantic** attempts to save the drowning dog finally succeeded.

**联想记忆**
拆分法：**frant**（谐音“烦人特”）+ **ic**（形容词后缀）→ 烦人又特别的慌乱状态。  
图像法：想象一只被关在笼子里的**疯狂老鼠**（rat），在有限空间里** frantic** 上蹿下跳——**frantic** 中隐藏着 **rat**（老鼠）的字母组合，且“老鼠”常与慌乱动作关联。  
谐音法：“福兰踢克”→ 为了抢**福**利（兰）疯狂**踢**人，这种**克**制不住的狂乱就是 **frantic**。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('incepient', '起初的  
初始的  
早期的', '') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('incipient', '初学者', '### 词源与原型
- **词根**：源自拉丁语 **incipiens**，由 **in-**（进入） + **capere**（拿取、开始）构成，字面义为“开始进入”。
- **原型**：**incipient**（adj.）
- **变形**：
**incipiently**（adv. 初始地）
**incipience**（n. 初始状态）
**incipiency**（n. 开端）
**incipit**（n. 起始词句，尤指中世纪手稿开头）

### 发音
**音标**：英 /ɪnˈsɪpiənt/ 美 /ɪnˈsɪpiənt/  
**技巧**：重音在第二音节 **-cip-**，读作“sɪ”；尾音 **-ent** 发 /ənt/，类似“sip-ee-uhnt”，注意不要吞掉 /p/ 后的轻微爆破音。

### 含义
1. **初始的，刚开始的**：指事物处于刚刚开始或早期阶段，尚未完全发展。

### 例句
1. The **incipient** **stage** of the disease often shows no symptoms.  
（该疾病的**初始阶段**通常没有症状。）
2. She noticed an **incipient** friendship forming between the two shy children.  
（她注意到两个害羞的孩子之间正在形成**初期的**友谊。）
3. The company is focusing on **incipient** technologies like quantum computing.  
（这家公司正在关注量子计算等**新兴**技术。）
4. Political unrest was **incipient** long before the protests erupted.  
（政治动荡早在抗议爆发之前就已**初现端倪**。）
5. The team acted quickly to extinguish the **incipient** fire before it spread.  
（团队迅速行动，扑灭了**刚燃起的**火焰，防止蔓延。）

### 联想记忆
- **联想拆分**：**in- + cip**（拿取） + **-ient**（…的）→ 刚“拿取”状态 → 刚起步。  
- **可视化记忆**：想象一颗种子刚破土而出（**incipient** sprout），只有一小片嫩芽，代表“初始”。对比 **advanced**（高级的）——植物已长成参天大树。  
- **谐音助记**：“硬撕皮摁头”——撕开果皮刚按到“开始”的头，就是 **incipient**（初始的）。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('redeem', '赎回', '1. 词源与原型
**词源**：源自拉丁语 **redimere**，由 **re-**（回、重新） + **emere**（买、取）构成，字面义为“买回”，指通过支付代价取回已丧失之物。
**原型**：redeem（动词）
**变形**：
**n.** redemption（赎回、救赎）
**adj.** redeemable（可赎回的、可补救的）
**adj.** redemptive（救赎的、补偿的）
**n.** redeemer（救赎者、赎回者）
**v. 过去式/过去分词** redeemed

2. 发音
**音标**：英 /rɪˈdiːm/ 美 /rɪˈdiːm/
**发音技巧**：重音在第二音节 **-deem**。发 **re-** 时，舌尖轻贴上齿龈，气流短促；发 **-deem** 时，双唇向两侧舒展呈微笑状，**ee** 为长元音 /iː/，需拉长声带振动。整词流畅衔接，避免在字母 **r** 后加入多余元音。

3. 含义
1. 赎回：通过支付金钱或交换物品，取回抵押或典当之物。
2. 救赎：从罪恶、错误或困境中解救或弥补。
3. 兑换：将代金券、积分等换成现金或商品。
4. 履行（诺言）：实现或兑现之前的承诺或义务。
5. 弥补：通过某种行为抵消或弥补之前的过失或不足。

4. 例句
1. He had to **redeem** his watch from the pawnshop by paying back the loan plus interest.
2. The protagonist sought to **redeem** himself after years of betrayal and lies.
3. You can **redeem** this coupon for a free coffee at any participating store.
4. The government failed to **redeem** its promise to lower taxes during the crisis.
5. Her late apology could not fully **redeem** the hurt she had caused.

5. 联想记忆
**记忆技巧**：拆解为 **re-**（回）+ **deem**（认为、视作），想象一件被“视为（deem）”失去的东西，通过努力“重新（re）”拿回——**redeem** 即“重新获得认可或所有权”。
**联想方法**：联想到 **red**（红色） + **em**（“恶魔”的拼音首字母），想象“红色恶魔”被勇者用金币“赎买”后变为天使，完成“救赎”。或者用购物场景：超市打折时用 **redeem** 金券（coupon）兑换免费商品，即“兑换”含义。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('confine', '(chiefly in the plural) A boundary or limit.', '**词源与原型**
**词根**：**con-**（共同、一起）+ **finis**（边界、界限）→ 共同划定边界 → 限制、禁闭
**原型**：**confine**（动词/名词）
**变形**：
**confines**（名词复数：范围、界限）
**confined**（形容词：受限制的、狭窄的；动词过去式）
**confining**（形容词：限制性的；动词现在分词）
**confinement**（名词：监禁、限制、分娩期）

**发音**
**音标**：/kənˈfaɪn/（动词）；/ˈkɒn.faɪn/（名词，常用复数）
**发音技巧**：重音在第二音节 **ˈfaɪn**，读时注意 **con-** 弱读为 /kən/，**-fine** 与单词 "fine" 发音相同，嘴唇自然打开后收拢，发出长元音 /aɪ/。

**含义**
1. **限制**：将某事或某人控制在特定范围或界限内。
2. **禁闭**：强制某人待在一个封闭空间内，通常作为惩罚或隔离。
3. **局限于**：使某事物仅适用于特定的领域或主题。
4. **(名词) 边界**：通常用复数 **confines**，指代某个区域或范围的边缘或限度。

**例句**
1. The doctor advised him to **confine** his salt intake to reduce blood pressure.
（医生建议他**限制**盐的摄入以降低血压。）
2. The prisoner was **confined** to a small cell for 23 hours a day.
（这名囚犯每天被**禁闭**在一个小牢房里23小时。）
3. Please **confine** your comments to the topic under discussion.
（请将你的评论**局限于**正在讨论的话题上。）
4. The research was conducted within the **confines** of the university laboratory.
（这项研究是在大学实验室的**范围**内进行的。）
5. She felt too **confined** in the tiny office and longed for open space.
（她在狭小的办公室里感到非常**受限制**，渴望开阔的空间。）

**联想记忆**
**拆解联想**：**con**（共同）+ **fine**（优秀的）→ 大家共同画出一个"优秀"的**边界**，超出就不够优秀了 → 限制。
**场景记忆**：想象动物园的"** confine**"告示牌，上面写着："动物被**限制**在这片区域，请勿跨越**边界**。" 将 **confine** 与封闭、有界限的物理空间（如笼子、围墙）紧密关联。
**谐音助记**："困翻"→ 被**限制**在一个小地方，想出去却被"困住翻不了身"。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('stretch', '伸展动作', '**1. 词源与原型**
**词源**：源自古英语 **streccan**，意为“伸展、铺开”，源自原始日耳曼语 **strakjanan**，与拉丁语 **stringere**（拉紧）相关，核心概念是“拉长或用力扩展”。  
**原型**：**stretch**（动词/名词）  
**变形**：  
**第三人称单数**：stretches  
**过去式**：stretched  
**过去分词**：stretched  
**现在分词**：stretching  
**名词复数**：stretches  
**形容词**：**stretch**（如 stretch fabric 弹性织物）或 **stretchy**（有弹性的）  
**副词**：**stretchily**（有弹性地）

**2. 发音**
**英式音标**：/stretʃ/  
**美式音标**：/stretʃ/  
**发音技巧**：起始辅音组合 **/str/** 需用舌抵住上颚发力，快速过渡至 **/e/** 音（类似“哎”但口型更扁），末尾 **/tʃ/** 如中文“吃”但不送气。注意不要读成“死踹吃”，要保持**短促爆破感**。

**3. 含义**
1. **伸展/舒展**：将身体或物体从弯曲或卷曲状态拉直、张开。  
2. **拉长/使变长**：通过拉伸使材料或物体变得更长或更宽。  
3. **延伸/延续**：某物在空间或时间上持续覆盖一段距离或时期。  
4. **弹性/柔韧性**：物体可被拉长而不损坏的特性。  
5. **勉强维持/灵活应用**：超出常规限度或资源来满足需求（如时间、金钱）。

**4. 例句**
- **伸展身体**：Every morning I **stretch** my arms and legs for five minutes to wake up.  
- **拉伸材料**：You can **stretch** the rubber band until it’s twice its original length.  
- **时间延续**：The meeting might **stretch** into the evening if we don’t stay on schedule.  
- **弹性概念**：This budget is already **stretched** thin; we can’t afford new equipment.  
- **夸张用法**：It’s a **stretch** to call that tiny room a “luxury suite.”

**5. 联想记忆**
**动作记忆**：想象清晨起床做“**伸懒腰**”——双臂举高、全身绷紧再放松，这个动作就是 **stretch**。  
**谐音法**：读作“**死拽吃**”——为了吃到高处的东西，得**死命拽**自己的身体去**拉伸**。  
**词根关联**：**stretch** 和 **straight**（直的）共享“拉直”概念，伸展后身体或物体变**直**。  
**生活场景**：想到**弹性**布料（**stretch fabric**）做的牛仔裤，能 **stretch** 适应不同腿型，而**超长会议**（**stretch of meeting**）让你腰酸背痛时必须起身 **stretch**。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
INSERT INTO words (word, meaning, learning_content) VALUES ('restored', '重建，或恢复存在。', '**词源与原型**
词根词缀：**re-**（回、再次） + **store**（来自拉丁语 *staurare*，意为“建立、放置”） + **-ed**（过去分词后缀），字面义为“被重新放置或复原”。  
**原型**：**restore**  
**变形**：  
**restore** (v. 恢复)  
**restores** (v. 第三人称单数)  
**restoring** (v. 现在分词)  
**restoration** (n. 恢复/修复)  
**restorative** (adj. 有恢复作用的)  
**restorer** (n. 修复者)

**发音**
英音：/rɪˈstɔːd/ 美音：/rɪˈstɔːrd/  
发音技巧：重音在第二个音节 **-stored**，注意 **o** 发长音 /ɔː/，双唇收圆；末尾 **-ed** 读作 /d/，舌尖轻贴上齿龈后弹开。

**含义**
1. 恢复的：使（某物）回到原有的良好状态或位置  
2. 修复的：修理或修补损坏的物品使其重现原貌  
3. 归还的：将（某物）交还给原主  
4. 复位的：将（数据或设置）重新设置为默认值

**例句**
1. After years of hard work, the ancient temple was **restored** to its former glory.  
2. The stolen painting was finally **restored** to the museum last week.  
3. He **restored** his computer to factory settings to fix the virus.  
4. A good night’s sleep **restored** her energy completely.  
5. The historic documents were carefully **restored** by a team of specialists.

**联想记忆**
拆分法：**re**（重新） + **store**（存储） → 把东西重新“存”回原样。  
画面联想：想象一个摔碎的瓷器���“重新存储”胶合，变回完整的样子。  
谐音记忆：“瑞斯道的”→ “瑞”士工匠修复了一条林荫“道”上的古建筑，使其恢复如初。  
场景关联：手机“恢复出厂设置”时，界面上常出现英文 **Restored**，可联系此场景快速记忆。') ON CONFLICT(word) DO UPDATE SET meaning=excluded.meaning, learning_content=excluded.learning_content, updated_at=CURRENT_TIMESTAMP;
COMMIT;
