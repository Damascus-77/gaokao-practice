# Amazing Teaching - 高考真题在线练习平台

## 环境要求

| 工具 | 版本 | 下载 |
|------|------|------|
| JDK | 21+ | https://www.oracle.com/java/technologies/downloads/ |
| Maven | 3.9+ | https://maven.apache.org/download.cgi |
| Node.js | 18+ | https://nodejs.org/ |
| MySQL | 8.0+ | https://dev.mysql.com/downloads/ |

## 快速启动

### 1. 导入数据库

打开 MySQL，执行以下 SQL 文件（按顺序）：

```
backend\src\main\resources\db\schema.sql          ← 建表
backend\src\main\resources\db\init_data.sql        ← 初始数据（科目、角色、管理员）
backend\src\main\resources\db\data_knowledge.sql   ← 知识点体系
backend\src\main\resources\db\data_question_math2024.sql  ← 数学真题
backend\src\main\resources\db\data_question_physics2024.sql ← 物理真题
backend\src\main\resources\db\data_question_chemistry2024.sql ← 化学真题
backend\src\main\resources\db\data_question_bio2024.sql  ← 生物真题
backend\src\main\resources\db\data_region.sql      ← 省份-卷型映射
```

或一条命令全部导入：
```bash
cd backend\src\main\resources\db
mysql -u root -p < schema.sql
mysql -u root -p --default-character-set=utf8mb4 < init_data.sql
mysql -u root -p --default-character-set=utf8mb4 < data_knowledge.sql
mysql -u root -p --default-character-set=utf8mb4 < data_question_math2024.sql
mysql -u root -p --default-character-set=utf8mb4 < data_question_physics2024.sql
mysql -u root -p --default-character-set=utf8mb4 < data_question_chemistry2024.sql
mysql -u root -p --default-character-set=utf8mb4 < data_question_bio2024.sql
mysql -u root -p --default-character-set=utf8mb4 < data_region.sql
```

### 2. 修改数据库密码

编辑 `backend\src\main\resources\application.yml`，把 `password: 524680` 改成你的 MySQL 密码。

### 3. 启动后端

```bash
cd backend
mvn spring-boot:run
```

看到 `Started GaokaoApplication` 说明启动成功，端口 8080。

### 4. 启动前端

```bash
cd frontend
npm install
npm run dev
```

浏览器打开 **http://localhost:5173**

## 账号

| 账号 | 密码 | 角色 |
|------|------|------|
| admin | 123456 | 管理员 |
| test | 123456 | 普通用户 |

## 项目结构

```
gaokao-practice/
├── backend/          ← Spring Boot 3.5 + MyBatis-Plus
│   └── src/main/java/com/cupk/gaokao/
│       ├── controller/   ← 接口层
│       ├── service/      ← 业务层
│       ├── mapper/       ← 数据层
│       ├── entity/       ← 实体类
│       └── dto/vo/       ← 数据传输对象
├── frontend/         ← Vue 3 + Element Plus
│   └── src/views/        ← 页面组件
└── README.md
```
