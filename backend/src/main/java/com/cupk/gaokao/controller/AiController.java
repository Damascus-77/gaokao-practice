package com.cupk.gaokao.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.cupk.gaokao.common.Result;
import com.cupk.gaokao.entity.*;
import com.cupk.gaokao.mapper.*;
import com.cupk.gaokao.utils.DeepSeekClient;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.*;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/ai")
public class AiController {
    @Autowired private DeepSeekClient deepSeekClient;
    @Autowired private QuestionMapper questionMapper;
    @Autowired private ErrorBookMapper errorBookMapper;
    @Autowired private PracticeRecordMapper recordMapper;
    @Autowired private AiChatRecordMapper chatRecordMapper;

    /**
     * AI 答疑 - 针对具体题目
     */
    @PostMapping("/chat")
    public Result<Map<String, String>> chat(@RequestBody Map<String, String> body) {
        Long userId = 1L; // TODO: from token
        String userMessage = body.getOrDefault("message", "");
        Long questionId = body.containsKey("questionId") ? Long.valueOf(body.get("questionId")) : null;

        String questionContent = "";
        if (questionId != null) {
            Question q = questionMapper.selectById(questionId);
            questionContent = q != null ? q.getContent() : "";
        }

        String reply = deepSeekClient.explainQuestion(questionContent, userMessage);

        // 保存对话记录
        AiChatRecord record = new AiChatRecord();
        record.setUserId(userId);
        record.setQuestionId(questionId);
        record.setUserMessage(userMessage);
        record.setAiReply(reply);
        chatRecordMapper.insert(record);

        Map<String, String> result = new HashMap<>();
        result.put("reply", reply);
        return Result.success(result);
    }

    /**
     * AI 推荐 - 基于错题分析
     */
    @PostMapping("/recommend")
    public Result<Map<String, Object>> recommend() {
        Long userId = 1L;

        // 获取错题涉及的知识点
        List<ErrorBook> errors = errorBookMapper.selectList(
                new LambdaQueryWrapper<ErrorBook>()
                        .eq(ErrorBook::getUserId, userId)
                        .eq(ErrorBook::getIsRemoved, 0));

        Set<Long> weakKpIds = new HashSet<>();
        for (ErrorBook eb : errors) {
            Question q = questionMapper.selectById(eb.getQuestionId());
            if (q != null && q.getKnowledgePointId() != null) {
                weakKpIds.add(q.getKnowledgePointId());
            }
        }

        // 获取正确题目涉及的知识点
        List<PracticeRecord> correctRecords = recordMapper.selectList(
                new LambdaQueryWrapper<PracticeRecord>()
                        .eq(PracticeRecord::getUserId, userId)
                        .eq(PracticeRecord::getIsCorrect, 1));
        Set<Long> strongKpIds = new HashSet<>();
        for (PracticeRecord pr : correctRecords) {
            Question q = questionMapper.selectById(pr.getQuestionId());
            if (q != null && q.getKnowledgePointId() != null) {
                strongKpIds.add(q.getKnowledgePointId());
            }
        }
        strongKpIds.removeAll(weakKpIds);

        List<String> weakNames = new ArrayList<>();
        for (Long kpId : weakKpIds) {
            List<Question> qs = questionMapper.selectList(
                    new LambdaQueryWrapper<Question>()
                            .eq(Question::getKnowledgePointId, kpId).last("LIMIT 1"));
            if (!qs.isEmpty()) weakNames.add("知识点" + kpId);
        }
        if (weakNames.size() > 5) weakNames = weakNames.subList(0, 5);

        String aiAdvice = deepSeekClient.recommendQuestions(weakNames, Collections.emptyList());

        // 从错题知识点中抽取对应题目推荐
        List<Map<String, Object>> recommended = new ArrayList<>();
        for (Long kpId : weakKpIds) {
            List<Question> qs = questionMapper.selectList(
                    new LambdaQueryWrapper<Question>()
                            .eq(Question::getKnowledgePointId, kpId)
                            .in(Question::getQuestionType, "single_choice", "multi_choice", "fill_blank")
                            .last("LIMIT 3"));
            for (Question q : qs) {
                Map<String, Object> item = new LinkedHashMap<>();
                item.put("id", q.getId());
                item.put("content", q.getContent());
                item.put("questionType", q.getQuestionType());
                item.put("year", q.getYear());
                item.put("province", q.getProvince());
                recommended.add(item);
            }
        }
        if (recommended.size() > 10) recommended = recommended.subList(0, 10);

        Map<String, Object> result = new HashMap<>();
        result.put("aiAdvice", aiAdvice);
        result.put("questions", recommended);
        return Result.success(result);
    }
}
