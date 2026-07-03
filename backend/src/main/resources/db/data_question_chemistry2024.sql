-- 2024年全国甲卷 理综化学（第7-13题 选择题）
USE gaokao_practice;
SET @province = '四川'; SET @paper_type = '全国甲卷'; SET @year = 2024; SET @subject_id = 5;

-- Q7: 能源 (knowledge_point_id=106 物质的组成与分类 + 115)
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 106, 'single_choice', @year, @province, @paper_type, '通用', '人类对能源的利用经历了柴薪、煤炭和石油时期，现正向新能源方向高质量发展。下列有关能源的叙述错误的是( )', 'C', '燃料电池是将化学能直接转化为电能，而非热能转化为电能。A、B、D均正确。故选C。', 2, '2024年全国甲卷化学第7题');
SET @qid = LAST_INSERT_ID();
INSERT INTO t_question_option (question_id, option_key, content, is_correct) VALUES
(@qid,'A','木材与煤均含有碳元素',0),(@qid,'B','石油裂化可生产汽油',0),
(@qid,'C','燃料电池将热能转化为电能',1),(@qid,'D','太阳能光解水可制氢',0);

-- Q8: 离子方程式 (knowledge_point_id=108)
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 108, 'single_choice', @year, @province, @paper_type, '通用', '下列过程对应的离子方程式正确的是( )', 'D', 'A项玻璃成分为SiO₂非SiO₃²⁻；B项电荷不守恒(应为2Fe³⁺+Cu=2Fe²⁺+Cu²⁺)；C项产物应为SO₄²⁻非SO₃²⁻；D项正确。故选D。', 3, '2024年全国甲卷化学第8题');
SET @qid = LAST_INSERT_ID();
INSERT INTO t_question_option (question_id, option_key, content, is_correct) VALUES
(@qid,'A','SiO₃²⁻+4F⁻+6H⁺=SiF₄↑+3H₂O',0),(@qid,'B','2Fe³⁺+3Cu=3Cu²⁺+2Fe',0),
(@qid,'C','S₂O₃²⁻+2Cl₂+3H₂O=2SO₃²⁻+4Cl⁻+6H⁺',0),(@qid,'D','CaSO₄+CO₃²⁻=CaCO₃+SO₄²⁻',1);

-- Q9: 有机化学/PLA (knowledge_point_id=118)
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 118, 'single_choice', @year, @province, @paper_type, '通用', '我国化学工作者开发了一种回收利用聚乳酸(PLA)的方法，转化路线为PLA→MP→MMA。下列叙述错误的是( )', 'C', 'MP(丙酸甲酯，C₄H₈O₂)含羧基的同分异构体只有2种：正丁酸和异丁酸，非3种。A、B、D均正确。故选C。', 3, '2024年全国甲卷化学第9题');
SET @qid = LAST_INSERT_ID();
INSERT INTO t_question_option (question_id, option_key, content, is_correct) VALUES
(@qid,'A','PLA在碱性条件下可发生降解反应',0),(@qid,'B','MP的化学名称是丙酸甲酯',0),
(@qid,'C','MP的同分异构体中含羧基的有3种',1),(@qid,'D','MMA可加聚生成高分子',0);

-- Q10: 无机推断 (knowledge_point_id=110)
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 110, 'single_choice', @year, @province, @paper_type, '通用', '四瓶无色溶液NH₄NO₃、Na₂CO₃、Ba(OH)₂、AlCl₃，它们之间的反应关系：a+b→e↑(加热)；b+c→f白色沉淀；c+d→f↓+g↑。下列叙述正确的是( )', 'B', '推断：a=NH₄NO₃，b=Ba(OH)₂，c=AlCl₃，d=Na₂CO₃，e=NH₃，f=Al(OH)₃，g=CO₂。Al(OH)₃为两性氢氧化物，可溶于过量强碱Ba(OH)₂。故选B。', 4, '2024年全国甲卷化学第10题');
SET @qid = LAST_INSERT_ID();
INSERT INTO t_question_option (question_id, option_key, content, is_correct) VALUES
(@qid,'A','a呈弱碱性',0),(@qid,'B','f可溶于过量的b中',1),
(@qid,'C','c中通入过量的e可得到无色溶液',0),(@qid,'D','b和d反应生成的沉淀不溶于稀硝酸',0);

-- Q11: 元素周期律 (knowledge_point_id=109)
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 109, 'single_choice', @year, @province, @paper_type, '通用', 'W、X、Y、Z为原子序数依次增大的短周期元素。W和X原子序数之和等于Y⁻的核外电子数，化合物W⁺[ZY₆]⁻可用作化学电源的电解质。下列叙述正确的是( )', 'A', '推断：W=Li，X=N，Y=F，Z=P。N和P同属VA族，A正确。非金属性F>N>P，B错；HF稳定性>PH₃，C错；原子半径Li>N>F，D错。故选A。', 4, '2024年全国甲卷化学第11题');
SET @qid = LAST_INSERT_ID();
INSERT INTO t_question_option (question_id, option_key, content, is_correct) VALUES
(@qid,'A','X和Z属于同一主族',1),(@qid,'B','非金属性：X>Y>Z',0),
(@qid,'C','气态氢化物的稳定性：Z>Y',0),(@qid,'D','原子半径：Y>X>W',0);

-- Q12: 电化学 (knowledge_point_id=123)
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 123, 'single_choice', @year, @province, @paper_type, '通用', '科学家使用δ-MnO₂研制了一种MnO₂-Zn可充电电池。电池工作后MnO₂电极上检测到MnOOH和少量ZnMn₂O₄。下列叙述正确的是( )', 'C', 'A项充电时阳离子移向阴极；B项充电反应为还原反应；C项放电时正极：MnO₂+H₂O+e⁻=MnOOH+OH⁻正确；D项因还有ZnMn₂O₄生成，MnOOH小于0.020mol。故选C。', 4, '2024年全国甲卷化学第12题');
SET @qid = LAST_INSERT_ID();
INSERT INTO t_question_option (question_id, option_key, content, is_correct) VALUES
(@qid,'A','充电时，Zn²⁺向阳极方向迁移',0),(@qid,'B','充电时发生Zn+2MnO₂=ZnMn₂O₄',0),
(@qid,'C','放电时正极：MnO₂+H₂O+e⁻=MnOOH+OH⁻',1),(@qid,'D','Zn减少0.65g则MnO₂生成0.020mol MnOOH',0);

-- Q13: 沉淀溶解平衡 (knowledge_point_id=117)
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 117, 'single_choice', @year, @province, @paper_type, '通用', '将0.10mmol Ag₂CrO₄配制成1.0mL悬浊液，滴加0.10mol/L的NaCl溶液。lg[c(M)]随V(NaCl)变化如图。下列叙述正确的是( )', 'D', 'Ksp(AgCl)=10⁻⁹·⁷⁵，Ksp(Ag₂CrO₄)=10⁻¹¹·⁹⁶，比值为10²·²¹(非10⁻²·²¹)；a点c(Na⁺)≈3c(Cl⁻)；V≤2.0mL时c(Ag⁺)非定值故比值变。y₁=-7.82，y₂=-lg34正确。故选D。', 5, '2024年全国甲卷化学第13题');
SET @qid = LAST_INSERT_ID();
INSERT INTO t_question_option (question_id, option_key, content, is_correct) VALUES
(@qid,'A','交点a处：c(Na⁺)=2c(Cl⁻)',0),(@qid,'B','Ksp(AgCl)/Ksp(Ag₂CrO₄)=10⁻²·²¹',0),
(@qid,'C','V≤2.0mL时c(CrO₄²⁻)/c(Cl⁻)不变',0),(@qid,'D','y₁=-7.82，y₂=-lg34',1);

SELECT CONCAT('化学真题导入完成！共', COUNT(*), '题') FROM t_question WHERE subject_id=5;
