-- 2024年全国甲卷 物理 真题（理综物理部分）
USE gaokao_practice;
SET @province = '四川'; SET @paper_type = '全国甲卷'; SET @year = 2024; SET @subject_id = 4;

-- 第1题：核反应方程 (原子物理=102)
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 102, 'single_choice', @year, @province, @paper_type, '通用', '氘核可通过一系列聚变反应释放能量，总的反应效果可用 6²₁H → 2⁴₂He + x¹₀n + y¹₁p + 43.15MeV 表示，式中x、y的值分别为(  )', 'C', '质量数守恒：12=8+x+y；电荷数守恒：6=4+y，解得y=2，x=2。故选C。', 2, '2024年全国甲卷物理第1题');
SET @qid = LAST_INSERT_ID();
INSERT INTO t_question_option (question_id, option_key, content, is_correct) VALUES
(@qid,'A','x=1，y=2',0),(@qid,'B','x=1，y=3',0),(@qid,'C','x=2，y=2',1),(@qid,'D','x=3，y=1',0);

-- 第2题：牛顿第二定律 (90)
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 90, 'single_choice', @year, @province, @paper_type, '通用', '如图，一轻绳跨过光滑定滑轮，绳的一端系物块P（置于水平桌面，有摩擦），另一端悬挂轻盘（质量可忽略），盘中放砝码。改变砝码总质量m，测量P的加速度a，得到a-m图像。可能正确的是(  )', 'D', '推导得a=(m-m₀)g/(M+m)，当mg>f时才有加速度，m→∞时a趋近于g。故选D。', 3, '2024年全国甲卷物理第2题');
SET @qid = LAST_INSERT_ID();
INSERT INTO t_question_option (question_id, option_key, content, is_correct) VALUES
(@qid,'A','过原点的倾斜直线',0),(@qid,'B','不过原点的倾斜直线',0),(@qid,'C','递增且上凸曲线',0),(@qid,'D','递增且趋近于g的曲线',1);

-- 第3题：万有引力/嫦娥六号 (91)
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 91, 'single_choice', @year, @province, @paper_type, '通用', '2024年5月，嫦娥六号探测器发射成功。月球表面重力加速度约为地球的1/6。下列说法正确的是(  )', 'D', '环月飞行时合力提供向心力不为零，A错；样品在月球背面受引力，B错；质量是固有属性不变，C错；月球上重力更小，压力更小，D正确。', 2, '2024年全国甲卷物理第3题');
SET @qid = LAST_INSERT_ID();
INSERT INTO t_question_option (question_id, option_key, content, is_correct) VALUES
(@qid,'A','在环月飞行时，样品所受合力为零',0),(@qid,'B','若将样品放置在月球背面，它对月球表面压力等于零',0),(@qid,'C','样品在不同过程中受到的引力不同，所以质量也不同',0),(@qid,'D','样品放置在月球背面时对月球的压力，比放置在地球表面时对地球的压力小',1);

-- 第4题：圆周运动 (91)
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 91, 'single_choice', @year, @province, @paper_type, '通用', '光滑大圆环固定在竖直平面内，质量为m的小环从顶端经Q点（竖直线与圆环切点）自由下滑至底部。小环对大圆环的作用力大小(  )', 'C', '由动能定理+向心力公式得F=mg(2-3cosθ)，当cosθ=2/3时F最小，整体先减小后增大。故选C。', 3, '2024年全国甲卷物理第4题');
SET @qid = LAST_INSERT_ID();
INSERT INTO t_question_option (question_id, option_key, content, is_correct) VALUES
(@qid,'A','在Q点最大',0),(@qid,'B','在Q点最小',0),(@qid,'C','先减小后增大',1),(@qid,'D','先增大后减小',0);

-- 第5题：点电荷电场 (94)
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 94, 'single_choice', @year, @province, @paper_type, '通用', '电荷量分别为Q₁和Q₂的两个点电荷产生的电场的等势线如图中曲线所示（图中数字单位为伏特），则(  )', 'B', '沿电场线电势降低，Q₁>0，Q₂<0；由零电势条件解得Q₁/Q₂=-2。故选B。', 3, '2024年全国甲卷物理第5题');
SET @qid = LAST_INSERT_ID();
INSERT INTO t_question_option (question_id, option_key, content, is_correct) VALUES
(@qid,'A','Q₁<0，Q₁/Q₂=-2',0),(@qid,'B','Q₁>0，Q₁/Q₂=-2',1),(@qid,'C','Q₁<0，Q₁/Q₂=-3',0),(@qid,'D','Q₁>0，Q₁/Q₂=-3',0);

-- 第6题：理想变压器 (98) - 多选
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 98, 'multi_choice', @year, @province, @paper_type, '通用', '理想变压器副线圈匝数可通过触头T调节，S闭合，在原线圈电压U₀不变的情况下，为提高R₁的热功率，可以(  )', 'AC', 'A：电压不变，减小电阻→电流增大→功率增大；C：增匝数升压+减小电阻→双重增大功率；B、D均为降压或增阻→功率减小。选AC。', 3, '2024年全国甲卷物理第6题');
SET @qid = LAST_INSERT_ID();
INSERT INTO t_question_option (question_id, option_key, content, is_correct) VALUES
(@qid,'A','保持T不动，滑动变阻器R的滑片向f端滑动',1),(@qid,'B','将T向b端移动，滑动变阻器R的滑片位置不变',0),(@qid,'C','将T向a端移动，滑动变阻器R的滑片向f端滑动',1),(@qid,'D','将T向b端移动，滑动变阻器R的滑片向e端滑动',0);

-- 第7题：蹦床/动量 (93) - 多选
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 93, 'multi_choice', @year, @province, @paper_type, '通用', '体重60kg的运动员在t=0时落到蹦床上，F-t关系如图所示。g取10m/s²。下列说法正确的是(  )', 'BD', 't=0.15s时弹力最大→最低点→重力势能最小(A×)；t=0.30s离开蹦床，上升1s到最高点，v₀=gt=10m/s(B✓)；t=1.30s到最大高度(C×)；动量定理得平均作用力4600N(D✓)。选BD。', 4, '2024年全国甲卷物理第7题');
SET @qid = LAST_INSERT_ID();
INSERT INTO t_question_option (question_id, option_key, content, is_correct) VALUES
(@qid,'A','t=0.15s时，运动员的重力势能最大',0),(@qid,'B','t=0.30s时，运动员的速度大小为10m/s',1),(@qid,'C','t=1.00s时，运动员恰好运动到最大高度处',0),(@qid,'D','运动员每次与蹦床接触到离开过程中对蹦床的平均作用力大小为4600N',1);

-- 第8题：电磁感应 (97) - 多选
INSERT INTO t_question (subject_id, knowledge_point_id, question_type, year, province, paper_type, math_category, content, answer, analysis, difficulty, source) VALUES
(@subject_id, 97, 'multi_choice', @year, @province, @paper_type, '通用', '绝缘细绳跨过两个光滑定滑轮，一端连接矩形金属线框，另一端连接物块。线框从磁场下方以不同初速度进入磁场。以向上为正方向，v-t图像可能正确的是(  )', 'AC', '线圈进入磁场时安培力向上，加速度向下，做加速度减小的减速运动，B的匀减速不可能；若线框质量等于物块质量，完全进入后匀速，出磁场再减速后匀速，C可能，D不可能。选AC。', 5, '2024年全国甲卷物理第8题');
SET @qid = LAST_INSERT_ID();
INSERT INTO t_question_option (question_id, option_key, content, is_correct) VALUES
(@qid,'A','加速度减小的减速→匀速→再减速→匀速',1),(@qid,'B','匀减速→匀速→匀减速→匀速',0),(@qid,'C','减速→匀速→减速→匀速',1),(@qid,'D','先加速后减速再匀速',0);

SELECT CONCAT('物理真题导入完成！共', COUNT(*), '题') FROM t_question WHERE subject_id=4 AND year=2024;
