-- 2024年全国甲卷 理综生物（第1-6题 选择题）
USE gaokao_practice;
SET @province = '四川'; SET @paper_type = '全国甲卷'; SET @year = 2024; SET @subject_id = 6;

-- Q1: 细胞 (knowledge_point_id=124)
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 124, 'single_choice', @year, @province, @paper_type, '通用', '细胞是生物体结构和功能的基本单位。下列叙述正确的是( )', 'C', 'A项病毒非细胞生物；B项原核生物有的可进行有氧呼吸(如需氧菌)；C项哺乳动物的红细胞成熟后无细胞核，染色体数目为0，与普通体细胞不同，正确；D项根细胞无叶绿体，ATP主要来自线粒体。故选C。', 2, '2024年全国甲卷生物第1题');
SET @qid = LAST_INSERT_ID();
INSERT INTO t_question_option (question_id, option_key, content, is_correct) VALUES
(@qid,'A','病毒通常是由蛋白质外壳和核酸构成的单细胞生物',0),(@qid,'B','原核生物因为没有线粒体所以都不能进行有氧呼吸',0),
(@qid,'C','哺乳动物同一个体中细胞的染色体数目有可能不同',1),(@qid,'D','小麦根细胞吸收离子消耗的ATP主要由叶绿体产生',0);

-- Q2: ATP (knowledge_point_id=125)
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 125, 'single_choice', @year, @province, @paper_type, '通用', 'ATP可为代谢提供能量，也参与RNA的合成。图中～表示高能磷酸键，下列叙述错误的是( )', 'C', 'β和γ位磷酸基团之间的高能磷酸键在细胞核中也会断裂(如转录过程消耗ATP)，故C错误。A、B、D均正确。故选C。', 3, '2024年全国甲卷生物第2题');
SET @qid = LAST_INSERT_ID();
INSERT INTO t_question_option (question_id, option_key, content, is_correct) VALUES
(@qid,'A','ATP转化为ADP可为离子的主动运输提供能量',0),(@qid,'B','用α位³²P标记的ATP可以合成带有³²P的RNA',0),
(@qid,'C','β和γ位磷酸基团之间的高能磷酸键不能在细胞核中断裂',1),(@qid,'D','光合作用可将光能转化为化学能储存于β和γ位磷酸基团之间的高能磷酸键',0);

-- Q3: 植物激素 (knowledge_point_id=134)
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 134, 'single_choice', @year, @province, @paper_type, '通用', '植物生长发育受植物激素的调控。下列叙述错误的是( )', 'B', '生长素的极性运输是主动运输，需要载体蛋白。B错误。赤霉素诱导酶合成、激素与受体结合、激素间诱导作用均正确。故选B。', 3, '2024年全国甲卷生物第3题');
SET @qid = LAST_INSERT_ID();
INSERT INTO t_question_option (question_id, option_key, content, is_correct) VALUES
(@qid,'A','赤霉素可以诱导某些酶的合成促进种子萌发',0),(@qid,'B','单侧光下生长素的极性运输不需要载体蛋白',1),
(@qid,'C','植物激素可与特异性受体结合调节基因表达',0),(@qid,'D','一种激素可通过诱导其他激素的合成发挥作用',0);

-- Q4: 甲状腺激素 (knowledge_point_id=134)
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 134, 'single_choice', @year, @province, @paper_type, '通用', '甲状腺激素在人体生命活动的调节中发挥重要作用。下列叙述错误的是( )', 'D', '甲状腺激素分泌不足时，通过反馈调节会使TSH分泌增加(而非减少)。D错误。A、B、C均正确。故选D。', 2, '2024年全国甲卷生物第4题');
SET @qid = LAST_INSERT_ID();
INSERT INTO t_question_option (question_id, option_key, content, is_correct) VALUES
(@qid,'A','甲状腺激素受体分布于人体内几乎所有细胞',0),(@qid,'B','甲状腺激素可以提高机体神经系统的兴奋性',0),
(@qid,'C','甲状腺激素分泌增加可使细胞代谢速率加快',0),(@qid,'D','甲状腺激素分泌不足会使血中TSH含量减少',1);

-- Q5: 生态系统 (knowledge_point_id=139)
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 139, 'single_choice', @year, @province, @paper_type, '通用', '某生态系统中捕食者与被捕食者种群数量变化关系如图，→表示数量变化关系如甲增→乙增。下列叙述正确的是( )', 'B', '由图可知乙吃甲，丙吃乙，故乙既是捕食者(吃甲)又是被捕食者(被丙吃)。A项甲影响乙→影响丙；C项丙是次级消费者；D项能量单向流动。故选B。', 3, '2024年全国甲卷生物第5题');
SET @qid = LAST_INSERT_ID();
INSERT INTO t_question_option (question_id, option_key, content, is_correct) VALUES
(@qid,'A','甲数量的变化不会对丙数量产生影响',0),(@qid,'B','乙在该生态系统中既是捕食者又是被捕食者',1),
(@qid,'C','丙可能是初级消费者，也可能是次级消费者',0),(@qid,'D','能量流动方向可能是甲→乙→丙，也可能是丙→乙→甲',0);

-- Q6: 遗传/基因自由组合 (knowledge_point_id=129)
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 129, 'single_choice', @year, @province, @paper_type, '通用', '果蝇翅型、体色和眼色各由1对独立遗传的等位基因控制，弯翅、黄体和紫眼均为隐性性状，控制灰体/黄体的基因位于X染色体上。纯合雌蝇×常染色体基因纯合雄蝇→F₁→F₂。F₂性状分离比不符合9∶3∶3∶1的组合是( )', 'A', '直翅黄体♀×弯翅灰体♂：体色基因在X染色体上，F₁雌雄表型不同，F₂性状分离比不遵循9:3:3:1。A符合题意。B、C、D组合可得到9:3:3:1。故选A。', 5, '2024年全国甲卷生物第6题');
SET @qid = LAST_INSERT_ID();
INSERT INTO t_question_option (question_id, option_key, content, is_correct) VALUES
(@qid,'A','直翅黄体♀×弯翅灰体♂',1),(@qid,'B','直翅灰体♀×弯翅黄体♂',0),
(@qid,'C','弯翅红眼♀×直翅紫眼♂',0),(@qid,'D','灰体紫眼♀×黄体红眼♂',0);

SELECT CONCAT('生物真题导入完成！共', COUNT(*), '题') FROM t_question WHERE subject_id=6;
