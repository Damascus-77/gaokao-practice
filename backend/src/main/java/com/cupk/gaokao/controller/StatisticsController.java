package com.cupk.gaokao.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.cupk.gaokao.common.Result;
import com.cupk.gaokao.entity.*;
import com.cupk.gaokao.mapper.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.*;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/statistics")
public class StatisticsController {

    @Autowired private PracticeRecordMapper recordMapper;
    @Autowired private PracticeSessionMapper sessionMapper;
    @Autowired private ErrorBookMapper errorBookMapper;
    @Autowired private BookmarkMapper bookmarkMapper;
    @Autowired private SubjectMapper subjectMapper;
    @Autowired private QuestionMapper questionMapper;

    private Long getUserId() { return 1L; } // TODO: from token

    @GetMapping("/overview")
    public Result<Map<String, Object>> overview() {
        Long userId = getUserId();
        Map<String, Object> data = new HashMap<>();

        // 总刷题数
        Long totalPractices = recordMapper.selectCount(
                new LambdaQueryWrapper<PracticeRecord>().eq(PracticeRecord::getUserId, userId));
        data.put("totalPractices", totalPractices);

        // 正确率
        Long correctCount = recordMapper.selectCount(
                new LambdaQueryWrapper<PracticeRecord>()
                        .eq(PracticeRecord::getUserId, userId)
                        .eq(PracticeRecord::getIsCorrect, 1));
        data.put("accuracy", totalPractices > 0 ? Math.round(correctCount * 10000.0 / totalPractices) / 100.0 : 0);

        // 错题数
        Long errorCount = errorBookMapper.selectCount(
                new LambdaQueryWrapper<ErrorBook>()
                        .eq(ErrorBook::getUserId, userId)
                        .eq(ErrorBook::getIsRemoved, 0));
        data.put("errorCount", errorCount);

        // 收藏数
        Long bookmarkCount = bookmarkMapper.selectCount(
                new LambdaQueryWrapper<Bookmark>().eq(Bookmark::getUserId, userId));
        data.put("bookmarkCount", bookmarkCount);

        // 刷题会话数
        Long sessionCount = sessionMapper.selectCount(
                new LambdaQueryWrapper<PracticeSession>().eq(PracticeSession::getUserId, userId));
        data.put("sessionCount", sessionCount);

        return Result.success(data);
    }

    @GetMapping("/by-subject")
    public Result<List<Map<String, Object>>> bySubject() {
        Long userId = getUserId();
        List<Subject> subjects = subjectMapper.selectList(null);
        List<Map<String, Object>> result = new ArrayList<>();

        for (Subject s : subjects) {
            // 获取该科目的题目ID列表
            List<Long> questionIds = questionMapper.selectList(
                    new LambdaQueryWrapper<Question>().eq(Question::getSubjectId, s.getId())
                            .select(Question::getId))
                    .stream().map(Question::getId).collect(Collectors.toList());

            if (questionIds.isEmpty()) continue;

            Long total = recordMapper.selectCount(
                    new LambdaQueryWrapper<PracticeRecord>()
                            .eq(PracticeRecord::getUserId, userId)
                            .in(PracticeRecord::getQuestionId, questionIds));

            Long correct = recordMapper.selectCount(
                    new LambdaQueryWrapper<PracticeRecord>()
                            .eq(PracticeRecord::getUserId, userId)
                            .in(PracticeRecord::getQuestionId, questionIds)
                            .eq(PracticeRecord::getIsCorrect, 1));

            Map<String, Object> item = new HashMap<>();
            item.put("subjectName", s.getName());
            item.put("total", total);
            item.put("correct", correct);
            item.put("accuracy", total > 0 ? Math.round(correct * 10000.0 / total) / 100.0 : 0);
            result.add(item);
        }
        return Result.success(result);
    }

    @GetMapping("/recent-sessions")
    public Result<List<Map<String, Object>>> recentSessions() {
        Long userId = getUserId();
        List<PracticeSession> sessions = sessionMapper.selectList(
                new LambdaQueryWrapper<PracticeSession>()
                        .eq(PracticeSession::getUserId, userId)
                        .orderByDesc(PracticeSession::getCreateTime)
                        .last("LIMIT 5"));

        List<Map<String, Object>> result = new ArrayList<>();
        for (PracticeSession s : sessions) {
            Subject subject = subjectMapper.selectById(s.getSubjectId());
            Map<String, Object> item = new HashMap<>();
            item.put("id", s.getId());
            item.put("subjectName", subject != null ? subject.getName() : "未知");
            item.put("questionCount", s.getQuestionCount());
            item.put("correctCount", s.getCorrectCount());
            item.put("wrongCount", s.getWrongCount());
            item.put("accuracy", s.getQuestionCount() > 0
                    ? Math.round(s.getCorrectCount() * 10000.0 / s.getQuestionCount()) / 100.0 : 0);
            item.put("createTime", s.getCreateTime());
            result.add(item);
        }
        return Result.success(result);
    }
}
