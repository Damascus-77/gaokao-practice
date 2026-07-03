-- 初始数据
USE gaokao_practice;

-- 角色
INSERT INTO t_role (role_name, role_code, description) VALUES
(N'管理员', 'ADMIN', N'系统管理员'),
(N'普通用户', 'USER', N'普通用户');

-- 管理员账号（密码 123456 的 MD5）
INSERT INTO t_user (username, password, nickname, status) VALUES
('admin', 'e10adc3949ba59abbe56e057f20f883e', 'Admin', 1);

INSERT INTO t_user_role (user_id, role_id) VALUES (1, 1);

-- 科目数据
INSERT INTO t_subject (name, code, sort_order) VALUES
(N'语文', 'chinese', 1),
(N'数学', 'math', 2),
(N'英语', 'english', 3),
(N'物理', 'physics', 4),
(N'化学', 'chemistry', 5),
(N'生物', 'biology', 6),
(N'政治', 'politics', 7),
(N'历史', 'history', 8),
(N'地理', 'geography', 9);
