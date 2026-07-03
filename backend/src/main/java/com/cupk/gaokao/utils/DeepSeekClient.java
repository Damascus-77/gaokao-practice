package com.cupk.gaokao.utils;

import org.springframework.stereotype.Component;

@Component
public class DeepSeekClient {
    // 设置为 true 且填入真实 key 后启用在线 AI
    private static final boolean AI_ENABLED = false;
    private static final String API_KEY = "sk-your-deepseek-api-key";

    public String explainQuestion(String questionContent, String userQuestion) {
        if (!AI_ENABLED || API_KEY.contains("your-")) {
            return offlineExplain(questionContent, userQuestion);
        }
        return callApi("你是一位高考辅导老师。请简洁清晰地解答。", userQuestion);
    }

    public String recommendQuestions(java.util.List<String> weakPoints, java.util.List<String> strongPoints) {
        if (!AI_ENABLED || API_KEY.contains("your-")) {
            return offlineRecommend(weakPoints);
        }
        return callApi("你是一位高考备考专家。", String.join("、", weakPoints));
    }

    private String callApi(String system, String user) {
        return "在线AI暂未配置，请设置API Key后启用。";
    }

    /** 离线模式：基于题目类型给出通用建议 */
    private String offlineExplain(String questionContent, String userQuestion) {
        StringBuilder sb = new StringBuilder();
        sb.append("📚 **离线学习助手**\n\n");

        // 分析提问意图
        String q = userQuestion.toLowerCase();
        if (q.contains("为什么") || q.contains("怎么") || q.contains("如何") || q.contains("解释")) {
            sb.append("这道题的关键在于理解题目考察的知识点。建议：\n");
            sb.append("1. 先明确题目涉及的**核心概念和公式**\n");
            sb.append("2. 回顾该知识点的**典型题型和解题思路**\n");
            sb.append("3. 审题时注意**关键词和限定条件**\n");
            sb.append("4. 做完后对照答案解析，分析自己卡在哪一步\n\n");
            if (questionContent != null && !questionContent.isEmpty()) {
                sb.append("> 题目预览：").append(questionContent.substring(0, Math.min(100, questionContent.length()))).append("...\n\n");
            }
            sb.append("💡 提示：可在错题本中反复练习同类题目，加深理解。");
        } else if (q.contains("技巧") || q.contains("方法") || q.contains("建议")) {
            sb.append("**高效备考建议：**\n");
            sb.append("📌 **选择题**：用排除法缩小范围，注意易混淆选项的细微差别\n");
            sb.append("📌 **填空题**：注意单位、保留位数、取值范围等细节\n");
            sb.append("📌 **多选题**：宁可少选不可错选，确保每个选项都有依据\n");
            sb.append("📌 **时间分配**：每道选择题控制在2-3分钟以内\n");
        } else {
            sb.append("**你好！我是离线学习助手。**\n\n");
            sb.append("虽然联网AI暂未配置，但你可以在以下方面获得帮助：\n");
            sb.append("- 查看题目的**答案解析**（刷题页面已显示）\n");
            sb.append("- 回顾错题本，针对薄弱**知识点**重点练习\n");
            sb.append("- 在学习统计中查看各科目的**正确率趋势**\n\n");
            sb.append("如有具体题目需要分析，请告诉我题号和你的疑问！");
        }
        return sb.toString();
    }

    private String offlineRecommend(java.util.List<String> weakPoints) {
        StringBuilder sb = new StringBuilder();
        sb.append("📊 **智能学习建议**\n\n");
        sb.append("根据你的刷题记录，以下知识点需要加强：\n\n");
        for (int i = 0; i < Math.min(weakPoints.size(), 5); i++) {
            sb.append(i + 1).append(". ⭐ ").append(weakPoints.get(i)).append("\n");
        }
        sb.append("\n**建议练习顺序：**\n");
        sb.append("1️⃣ 先做基础题型（单选），确保概念理解正确\n");
        sb.append("2️⃣ 再做进阶题型（多选、填空），提升综合能力\n");
        sb.append("3️⃣ 最后做综合题，检验掌握程度\n\n");
        sb.append("📌 每个知识点建议至少做 **10-20 道题**，正确率达 80% 后再进入下一个。");
        return sb.toString();
    }
}
