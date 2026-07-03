-- ============================================
-- 2024年高考全国甲卷 理科数学 真题
-- 来源：四川省教育考试院 (scdfz.sc.gov.cn)
-- ============================================
USE gaokao_practice;

-- 全国甲卷适用省份
SET @province = '四川';
SET @paper_type = '全国甲卷';
SET @year = 2024;
SET @subject_id = 2;

-- ==================== 选择题 ====================
-- 第1题：复数 (knowledge_point_id=40)
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 40, 'single_choice', @year, @province, @paper_type, '理科', '设 z = 5 + i，则 i(z + z̄) = (  )', 'A', 'z+z̄=10，i×10=10i。故选A。', 2, CONCAT(@year, '年全国甲卷理科数学第1题'));
SET @qid = LAST_INSERT_ID();
INSERT INTO t_question_option (question_id, option_key, content, is_correct) VALUES
(@qid, 'A', '10i', 1), (@qid, 'B', '2i', 0), (@qid, 'C', '10', 0), (@qid, 'D', '-2', 0);

-- 第2题：集合 (knowledge_point_id=21)
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 21, 'single_choice', @year, @province, @paper_type, '理科', '已知集合 A = {1,2,3,4,5,9}，B = {x | √x ∈ A}，则 ∁_A(A∩B) = (  )', 'D', 'B={1,4,9,16,25,81}，A∩B={1,4,9}，在A中的补集为{2,3,5}。故选D。', 2, CONCAT(@year, '年全国甲卷理科数学第2题'));
SET @qid = LAST_INSERT_ID();
INSERT INTO t_question_option (question_id, option_key, content, is_correct) VALUES
(@qid, 'A', '{1,4,9}', 0), (@qid, 'B', '{3,4,9}', 0), (@qid, 'C', '{1,2,3}', 0), (@qid, 'D', '{2,3,5}', 1);

-- 第3题：线性规划 (knowledge_point_id=48)
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 48, 'single_choice', @year, @province, @paper_type, '理科', '若实数x,y满足约束条件 4x-3y-3≥0, x-2y-2≤0, 2x+6y-9≤0，则 z=x-5y 的最小值为(  )', 'D', '作出可行域，在点(3/2,1)处取得最小值-7/2。故选D。', 3, CONCAT(@year, '年全国甲卷理科数学第3题'));
SET @qid = LAST_INSERT_ID();
INSERT INTO t_question_option (question_id, option_key, content, is_correct) VALUES
(@qid, 'A', '1/2', 0), (@qid, 'B', '0', 0), (@qid, 'C', '-5/2', 0), (@qid, 'D', '-7/2', 1);

-- 第4题：等差数列 (knowledge_point_id=42)
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 42, 'single_choice', @year, @province, @paper_type, '理科', '记S_n为等差数列{a_n}的前n项和。已知S_5=S_10，a_5=1，则a_1=(  )', 'B', '由S_5=S_10得a_6+...+a_10=0，即a_8=0，结合a_5=1得公差d=-1/3，a_1=7/3。故选B。', 3, CONCAT(@year, '年全国甲卷理科数学第4题'));
SET @qid = LAST_INSERT_ID();
INSERT INTO t_question_option (question_id, option_key, content, is_correct) VALUES
(@qid, 'A', '7/2', 0), (@qid, 'B', '7/3', 1), (@qid, 'C', '-1/3', 0), (@qid, 'D', '-7/11', 0);

-- 第5题：双曲线 (knowledge_point_id=56)
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 56, 'single_choice', @year, @province, @paper_type, '理科', '已知双曲线的两个焦点分别为(0,4),(0,-4)，点(-6,4)在该双曲线上，则该双曲线的离心率为(  )', 'C', '2c=8，c=4。由双曲线定义|PF₁|-|PF₂|=2a，计算得2a=4，a=2，故e=c/a=2。故选C。', 3, CONCAT(@year, '年全国甲卷理科数学第5题'));
SET @qid = LAST_INSERT_ID();
INSERT INTO t_question_option (question_id, option_key, content, is_correct) VALUES
(@qid, 'A', '4', 0), (@qid, 'B', '3', 0), (@qid, 'C', '2', 1), (@qid, 'D', '√2', 0);

-- 第6题：导数/切线 (knowledge_point_id=29)
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 29, 'single_choice', @year, @province, @paper_type, '理科', '设函数 f(x) = (e^x+2sinx)/(1+x²)，则曲线 y=f(x) 在点(0,1)处的切线与两坐标轴围成的三角形面积为(  )', 'A', 'f''(0)=3，切线方程为y=3x+1，截距为(-1/3,0)和(0,1)，S=1/2×1×1/3=1/6。故选A。', 3, CONCAT(@year, '年全国甲卷理科数学第6题'));
SET @qid = LAST_INSERT_ID();
INSERT INTO t_question_option (question_id, option_key, content, is_correct) VALUES
(@qid, 'A', '1/6', 1), (@qid, 'B', '1/3', 0), (@qid, 'C', '1/2', 0), (@qid, 'D', '2/3', 0);

-- 第7题：函数图像 (knowledge_point_id=24)
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 24, 'single_choice', @year, @province, @paper_type, '理科', '函数 f(x) = -x² + (e^x - e^(-x))sinx 在区间[-2.8, 2.8]的大致图像为(  )', 'B', 'f(x)为偶函数（排除A、C），代入x=1得f(1)>0（排除D）。故选B。', 3, CONCAT(@year, '年全国甲卷理科数学第7题'));
SET @qid = LAST_INSERT_ID();
INSERT INTO t_question_option (question_id, option_key, content, is_correct) VALUES
(@qid, 'A', '图像A（非偶函数）', 0), (@qid, 'B', '图像B（偶函数，f(1)>0）', 1), (@qid, 'C', '图像C（非偶函数）', 0), (@qid, 'D', '图像D（偶函数，f(1)<0）', 0);

-- 第8题：三角恒等变换 (knowledge_point_id=35)
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 35, 'single_choice', @year, @province, @paper_type, '理科', '已知 cosα/(cosα-sinα) = √3，则 tan(α+π/4) = (  )', 'B', '由已知得1/(1-tanα)=√3，tanα=1-√3/3，由两角和正切公式得tan(α+π/4)=2√3-1。故选B。', 3, CONCAT(@year, '年全国甲卷理科数学第8题'));
SET @qid = LAST_INSERT_ID();
INSERT INTO t_question_option (question_id, option_key, content, is_correct) VALUES
(@qid, 'A', '2√3+1', 0), (@qid, 'B', '2√3-1', 1), (@qid, 'C', '√3/2', 0), (@qid, 'D', '1-√3', 0);

-- 第9题：平面向量 (knowledge_point_id=38)
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 38, 'single_choice', @year, @province, @paper_type, '理科', '已知向量 a=(x+1,x)，b=(x,2)，则(  )', 'C', 'a⊥b等价于x(x+1)+2x=0，即x(x+3)=0，得x=0或x=-3。x=0可推出a⊥b，故C正确。', 3, CONCAT(@year, '年全国甲卷理科数学第9题'));
SET @qid = LAST_INSERT_ID();
INSERT INTO t_question_option (question_id, option_key, content, is_correct) VALUES
(@qid, 'A', 'x=-3是a⊥b的必要条件', 0), (@qid, 'B', 'x=-3是a∥b的必要条件', 0), (@qid, 'C', 'x=0是a⊥b的充分条件', 1), (@qid, 'D', 'x=-1+√3是a∥b的充分条件', 0);

-- 第10题：点线面位置关系 (knowledge_point_id=51)
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 51, 'single_choice', @year, @province, @paper_type, '理科', '设α,β为两个平面，m,n为两条直线，且α∩β=m。下述四个命题：①若m∥n，则n∥α或n∥β；②若m⊥n，则n⊥α或n⊥β；③若n∥α且n∥β，则m∥n；④若n与α,β所成的角相等，则m⊥n。其中真命题的编号是(  )', 'A', '①正确（线面平行判定）；②错误（可举反例）；③正确（线面平行性质）；④错误。故选A。', 4, CONCAT(@year, '年全国甲卷理科数学第10题'));
SET @qid = LAST_INSERT_ID();
INSERT INTO t_question_option (question_id, option_key, content, is_correct) VALUES
(@qid, 'A', '①③', 1), (@qid, 'B', '②④', 0), (@qid, 'C', '①②③', 0), (@qid, 'D', '①③④', 0);

-- 第11题：解三角形 (knowledge_point_id=36)
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 36, 'single_choice', @year, @province, @paper_type, '理科', '记△ABC的内角A,B,C的对边分别为a,b,c，已知B=60°，b²=9ac/4，则sinA+sinC=(  )', 'C', '由余弦定理b²=a²+c²-2ac·cos60°结合b²=9ac/4，得a²+c²=13ac/4。由正弦定理可得sinA+sinC=√7/2。故选C。', 4, CONCAT(@year, '年全国甲卷理科数学第11题'));
SET @qid = LAST_INSERT_ID();
INSERT INTO t_question_option (question_id, option_key, content, is_correct) VALUES
(@qid, 'A', '3/2', 0), (@qid, 'B', '√2', 0), (@qid, 'C', '√7/2', 1), (@qid, 'D', '√3/2', 0);

-- 第12题：直线与圆 (knowledge_point_id=54)
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 54, 'single_choice', @year, @province, @paper_type, '理科', '已知b是a,c的等差中项，直线ax+by+c=0与圆x²+y²+4y-1=0交于A,B两点，则|AB|的最小值为(  )', 'C', 'a,b,c成等差数列，2b=a+c，代入得直线恒过定点P(1,-2)。圆心C(0,-2)，r=√5。当PC⊥AB时弦最短，|AB|min=4。故选C。', 5, CONCAT(@year, '年全国甲卷理科数学第12题'));
SET @qid = LAST_INSERT_ID();
INSERT INTO t_question_option (question_id, option_key, content, is_correct) VALUES
(@qid, 'A', '1', 0), (@qid, 'B', '2', 0), (@qid, 'C', '4', 1), (@qid, 'D', '2√5', 0);

-- ==================== 填空题 ====================
-- 第13题：二项式定理 (knowledge_point_id=60)
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 60, 'fill_blank', @year, @province, @paper_type, '理科', '(1/3 + x)^10 的展开式中，各项系数的最大值为____。', '5', '设第k+1项系数最大，通项T_{k+1}=C_{10}^k·(1/3)^{10-k}·x^k，解不等式得k=8，系数为C_{10}^8×(1/3)²=45×1/9=5。', 3, CONCAT(@year, '年全国甲卷理科数学第13题'));

-- 第14题：空间几何体体积 (knowledge_point_id=50)
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 50, 'fill_blank', @year, @province, @paper_type, '理科', '已知圆台甲、乙的上、下底面半径均为r₁,r₂，母线长分别为2(r₂-r₁)和3(r₂-r₁)，则圆台甲与乙的体积之比为____。', '√6/4', 'h_甲=√[4(r₂-r₁)²-(r₂-r₁)²]=√3(r₂-r₁)，h_乙=√[9(r₂-r₁)²-(r₂-r₁)²]=2√2(r₂-r₁)。V_甲/V_乙=h_甲/h_乙=√3/(2√2)=√6/4。', 4, CONCAT(@year, '年全国甲卷理科数学第14题'));

-- 第15题：对数运算 (knowledge_point_id=26)
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 26, 'fill_blank', @year, @province, @paper_type, '理科', '已知 a>1，且 1/log_8_a - 1/log_a_4 = -5/2，则 a = ____。', '64', '换底得log_a_8-log_a_4=-5/2，即log_a_2=-5/2，a^{-5/2}=2，故a=64。', 3, CONCAT(@year, '年全国甲卷理科数学第15题'));

-- 第16题：概率 (knowledge_point_id=61)
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 61, 'fill_blank', @year, @province, @paper_type, '理科', '有6个相同的球，分别标有数字1,2,3,4,5,6，从中无放回地随机取3次，每次取1个球。设m为前两次取出的球上数字的平均值，n为取出的三个球上数字的平均值，则m与n之差的绝对值不大于1/2的概率为____。', '7/15', '总情况A_6³=120。满足|m-n|≤1/2的有56种，P=56/120=7/15。', 5, CONCAT(@year, '年全国甲卷理科数学第16题'));

SELECT CONCAT('2024理科数学真题导入完成！共', (SELECT COUNT(*) FROM t_question WHERE year=2024 AND math_category='理科'), '题') AS result;
