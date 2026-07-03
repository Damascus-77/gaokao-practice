-- ============================================
-- 高考真题在线练习平台 - 数据库建表脚本
-- Database: gaokao_practice
-- ============================================

CREATE DATABASE IF NOT EXISTS gaokao_practice
    DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_unicode_ci;

USE gaokao_practice;

-- ============================================
-- 1. 科目表
-- ============================================
DROP TABLE IF EXISTS t_subject;
CREATE TABLE t_subject (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '科目ID',
    name VARCHAR(50) NOT NULL COMMENT '科目名称',
    code VARCHAR(20) NOT NULL COMMENT '科目编码（如 math, physics）',
    sort_order INT DEFAULT 0 COMMENT '排序',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY uk_code (code)
) COMMENT '科目表';

-- ============================================
-- 2. 知识点表（树形结构）
-- ============================================
DROP TABLE IF EXISTS t_knowledge_point;
CREATE TABLE t_knowledge_point (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '知识点ID',
    name VARCHAR(100) NOT NULL COMMENT '知识点名称',
    subject_id BIGINT NOT NULL COMMENT '所属科目ID',
    parent_id BIGINT DEFAULT 0 COMMENT '父知识点ID，0为根节点',
    level INT DEFAULT 1 COMMENT '层级（1/2/3）',
    sort_order INT DEFAULT 0 COMMENT '排序',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_subject_id (subject_id),
    INDEX idx_parent_id (parent_id)
) COMMENT '知识点表';

-- ============================================
-- 3. 省份-年份-卷型映射表
-- ============================================
DROP TABLE IF EXISTS t_region_mapping;
CREATE TABLE t_region_mapping (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT 'ID',
    province VARCHAR(50) NOT NULL COMMENT '省份',
    year INT NOT NULL COMMENT '年份',
    paper_type VARCHAR(100) NOT NULL COMMENT '卷型名称（如：全国三卷、新高考I卷）',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uk_province_year (province, year)
) COMMENT '省份-年份-卷型映射表';

-- ============================================
-- 4. 题目表
-- ============================================
DROP TABLE IF EXISTS t_question;
CREATE TABLE t_question (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '题目ID',
    subject_id BIGINT NOT NULL COMMENT '所属科目ID',
    knowledge_point_id BIGINT COMMENT '所属知识点ID',
    question_type VARCHAR(30) NOT NULL COMMENT '题型：single_choice/multi_choice/fill_blank/problem_solving/essay/reading_comp',
    year INT NOT NULL COMMENT '年份',
    province VARCHAR(50) DEFAULT '全国' COMMENT '省份',
    paper_type VARCHAR(100) COMMENT '卷型（由系统根据省份+年份自动映射）',
    math_category VARCHAR(10) DEFAULT '通用' COMMENT '数学文理分类（文科/理科/通用，仅数学科目使用）',
    content TEXT NOT NULL COMMENT '题目内容',
    answer TEXT COMMENT '答案',
    analysis TEXT COMMENT '解析',
    difficulty INT DEFAULT 3 COMMENT '难度 1-5',
    source VARCHAR(200) COMMENT '来源（如：2018年全国卷I第5题）',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_subject_id (subject_id),
    INDEX idx_knowledge_point_id (knowledge_point_id),
    INDEX idx_question_type (question_type),
    INDEX idx_year (year),
    INDEX idx_province (province),
    INDEX idx_math_category (math_category)
) COMMENT '题目表';

-- ============================================
-- 5. 题目选项表（选择题用）
-- ============================================
DROP TABLE IF EXISTS t_question_option;
CREATE TABLE t_question_option (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '选项ID',
    question_id BIGINT NOT NULL COMMENT '题目ID',
    option_key VARCHAR(5) NOT NULL COMMENT '选项标识（A/B/C/D/E）',
    content TEXT NOT NULL COMMENT '选项内容',
    is_correct TINYINT DEFAULT 0 COMMENT '是否为正确答案',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_question_id (question_id)
) COMMENT '题目选项表';

-- ============================================
-- 6. 试卷表
-- ============================================
DROP TABLE IF EXISTS t_exam_paper;
CREATE TABLE t_exam_paper (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '试卷ID',
    name VARCHAR(200) NOT NULL COMMENT '试卷名称',
    subject_id BIGINT NOT NULL COMMENT '科目ID',
    year INT NOT NULL COMMENT '年份',
    province VARCHAR(50) DEFAULT '全国' COMMENT '省份',
    paper_type VARCHAR(100) COMMENT '卷型',
    total_score INT DEFAULT 150 COMMENT '总分',
    duration INT DEFAULT 120 COMMENT '考试时长（分钟）',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_subject_id (subject_id),
    INDEX idx_year (year),
    INDEX idx_province (province)
) COMMENT '试卷表';

-- ============================================
-- 7. 试卷-题目关联表
-- ============================================
DROP TABLE IF EXISTS t_paper_question;
CREATE TABLE t_paper_question (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT 'ID',
    paper_id BIGINT NOT NULL COMMENT '试卷ID',
    question_id BIGINT NOT NULL COMMENT '题目ID',
    sort_order INT DEFAULT 0 COMMENT '排序',
    score INT DEFAULT 5 COMMENT '分值',
    INDEX idx_paper_id (paper_id),
    INDEX idx_question_id (question_id)
) COMMENT '试卷-题目关联表';

-- ============================================
-- 8. 用户表
-- ============================================
DROP TABLE IF EXISTS t_user;
CREATE TABLE t_user (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '用户ID',
    username VARCHAR(50) NOT NULL COMMENT '用户名',
    password VARCHAR(64) NOT NULL COMMENT '密码（MD5加密）',
    nickname VARCHAR(50) COMMENT '昵称',
    email VARCHAR(100) COMMENT '邮箱',
    avatar VARCHAR(255) COMMENT '头像URL',
    status TINYINT DEFAULT 1 COMMENT '状态：0-禁用 1-正常',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY uk_username (username)
) COMMENT '用户表';

-- ============================================
-- 9. 角色表
-- ============================================
DROP TABLE IF EXISTS t_role;
CREATE TABLE t_role (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '角色ID',
    role_name VARCHAR(50) NOT NULL COMMENT '角色名称',
    role_code VARCHAR(50) NOT NULL COMMENT '角色编码',
    description VARCHAR(200) COMMENT '角色描述',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uk_role_code (role_code)
) COMMENT '角色表';

-- ============================================
-- 10. 权限表
-- ============================================
DROP TABLE IF EXISTS t_permission;
CREATE TABLE t_permission (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '权限ID',
    perm_name VARCHAR(50) NOT NULL COMMENT '权限名称',
    perm_code VARCHAR(50) NOT NULL COMMENT '权限编码',
    parent_id BIGINT DEFAULT 0 COMMENT '父权限ID',
    type TINYINT DEFAULT 1 COMMENT '类型：1-菜单 2-按钮',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uk_perm_code (perm_code)
) COMMENT '权限表';

-- ============================================
-- 11. 用户-角色关联表
-- ============================================
DROP TABLE IF EXISTS t_user_role;
CREATE TABLE t_user_role (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    role_id BIGINT NOT NULL,
    UNIQUE KEY uk_user_role (user_id, role_id)
) COMMENT '用户-角色关联表';

-- ============================================
-- 12. 角色-权限关联表
-- ============================================
DROP TABLE IF EXISTS t_role_permission;
CREATE TABLE t_role_permission (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    role_id BIGINT NOT NULL,
    perm_id BIGINT NOT NULL,
    UNIQUE KEY uk_role_perm (role_id, perm_id)
) COMMENT '角色-权限关联表';

-- ============================================
-- 13. 做题记录表
-- ============================================
DROP TABLE IF EXISTS t_practice_record;
CREATE TABLE t_practice_record (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '记录ID',
    user_id BIGINT NOT NULL COMMENT '用户ID',
    question_id BIGINT NOT NULL COMMENT '题目ID',
    session_id BIGINT COMMENT '刷题会话ID',
    user_answer TEXT COMMENT '用户答案',
    is_correct TINYINT COMMENT '是否正确：0-错 1-对',
    practice_type VARCHAR(20) DEFAULT 'small' COMMENT '练习类型：small-刷小题',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_user_id (user_id),
    INDEX idx_session_id (session_id),
    INDEX idx_user_question (user_id, question_id)
) COMMENT '做题记录表';

-- ============================================
-- 14. 刷题会话表
-- ============================================
DROP TABLE IF EXISTS t_practice_session;
CREATE TABLE t_practice_session (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '会话ID',
    user_id BIGINT NOT NULL COMMENT '用户ID',
    subject_id BIGINT NOT NULL COMMENT '科目ID',
    question_count INT DEFAULT 0 COMMENT '总题数',
    correct_count INT DEFAULT 0 COMMENT '正确数',
    wrong_count INT DEFAULT 0 COMMENT '错误数',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_user_id (user_id)
) COMMENT '刷题会话表';

-- ============================================
-- 15. 错题本
-- ============================================
DROP TABLE IF EXISTS t_error_book;
CREATE TABLE t_error_book (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT 'ID',
    user_id BIGINT NOT NULL COMMENT '用户ID',
    question_id BIGINT NOT NULL COMMENT '题目ID',
    wrong_answer TEXT COMMENT '错误答案',
    wrong_count INT DEFAULT 1 COMMENT '错误次数',
    is_removed TINYINT DEFAULT 0 COMMENT '是否已移除：0-未移除 1-已移除',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY uk_user_question (user_id, question_id),
    INDEX idx_user_id (user_id)
) COMMENT '错题本';

-- ============================================
-- 16. 收藏夹
-- ============================================
DROP TABLE IF EXISTS t_bookmark;
CREATE TABLE t_bookmark (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT 'ID',
    user_id BIGINT NOT NULL COMMENT '用户ID',
    question_id BIGINT NOT NULL COMMENT '题目ID',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uk_user_question (user_id, question_id),
    INDEX idx_user_id (user_id)
) COMMENT '收藏夹';

-- ============================================
-- 17. 公告表
-- ============================================
DROP TABLE IF EXISTS t_notice;
CREATE TABLE t_notice (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '公告ID',
    title VARCHAR(200) NOT NULL COMMENT '标题',
    content TEXT COMMENT '内容',
    status TINYINT DEFAULT 1 COMMENT '状态：0-下线 1-上线',
    publisher_id BIGINT COMMENT '发布人ID',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) COMMENT '公告表';

-- ============================================
-- 18. 登录日志表
-- ============================================
DROP TABLE IF EXISTS t_login_log;
CREATE TABLE t_login_log (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT COMMENT '用户ID',
    username VARCHAR(50) COMMENT '用户名',
    ip VARCHAR(50) COMMENT '登录IP',
    user_agent VARCHAR(500) COMMENT '浏览器UA',
    status TINYINT DEFAULT 1 COMMENT '状态：0-失败 1-成功',
    message VARCHAR(200) COMMENT '备注',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_user_id (user_id),
    INDEX idx_create_time (create_time)
) COMMENT '登录日志表';

-- ============================================
-- 19. 操作日志表
-- ============================================
DROP TABLE IF EXISTS t_operation_log;
CREATE TABLE t_operation_log (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT COMMENT '用户ID',
    username VARCHAR(50) COMMENT '用户名',
    module VARCHAR(50) COMMENT '操作模块',
    operation VARCHAR(100) COMMENT '操作描述',
    method VARCHAR(200) COMMENT '请求方法',
    params TEXT COMMENT '请求参数',
    ip VARCHAR(50) COMMENT 'IP地址',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_user_id (user_id),
    INDEX idx_create_time (create_time)
) COMMENT '操作日志表';

-- ============================================
-- 20. AI对话记录表
-- ============================================
DROP TABLE IF EXISTS t_ai_chat_record;
CREATE TABLE t_ai_chat_record (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT 'ID',
    user_id BIGINT NOT NULL COMMENT '用户ID',
    question_id BIGINT COMMENT '关联题目ID',
    user_message TEXT NOT NULL COMMENT '用户消息',
    ai_reply TEXT NOT NULL COMMENT 'AI回复',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_user_id (user_id)
) COMMENT 'AI对话记录表';

-- ============================================
-- 21. AI推荐日志表
-- ============================================
DROP TABLE IF EXISTS t_ai_recommend_log;
CREATE TABLE t_ai_recommend_log (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT 'ID',
    user_id BIGINT NOT NULL COMMENT '用户ID',
    recommend_type VARCHAR(50) COMMENT '推荐类型',
    input_context TEXT COMMENT '输入上下文',
    recommend_result TEXT COMMENT '推荐结果',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_user_id (user_id)
) COMMENT 'AI推荐日志表';

-- ============================================
-- 初始数据：角色
-- ============================================
INSERT INTO t_role (role_name, role_code, description) VALUES
('管理员', 'ADMIN', '系统管理员，拥有所有权限'),
('普通用户', 'USER', '普通用户');

-- ============================================
-- 初始数据：管理员账号（密码123456的MD5）
-- ============================================
INSERT INTO t_user (username, password, nickname, status) VALUES
('admin', 'e10adc3949ba59abbe56e057f20f883e', '系统管理员', 1);

INSERT INTO t_user_role (user_id, role_id) VALUES (1, 1);
