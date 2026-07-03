package com.cupk.gaokao.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.cupk.gaokao.common.PageResult;
import com.cupk.gaokao.common.Result;
import com.cupk.gaokao.entity.*;
import com.cupk.gaokao.mapper.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import java.util.*;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/error-book")
public class ErrorBookController {
    @Autowired private ErrorBookMapper errorBookMapper;
    @Autowired private QuestionMapper questionMapper;
    @Autowired private SubjectMapper subjectMapper;

    @GetMapping
    public Result<PageResult<Map<String, Object>>> list(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int pageSize) {
        Long userId = 1L;
        Page<ErrorBook> result = errorBookMapper.selectPage(
                new Page<>(page, pageSize),
                new LambdaQueryWrapper<ErrorBook>()
                        .eq(ErrorBook::getUserId, userId)
                        .eq(ErrorBook::getIsRemoved, 0)
                        .orderByDesc(ErrorBook::getCreateTime));

        // 批量查题目和科目
        Set<Long> qIds = result.getRecords().stream().map(ErrorBook::getQuestionId).collect(Collectors.toSet());
        Map<Long, Question> qMap = new HashMap<>();
        Map<Long, Subject> sMap = new HashMap<>();
        if (!qIds.isEmpty()) {
            qMap = questionMapper.selectBatchIds(qIds).stream().collect(Collectors.toMap(Question::getId, q -> q));
            Set<Long> sIds = qMap.values().stream().map(Question::getSubjectId).filter(Objects::nonNull).collect(Collectors.toSet());
            if (!sIds.isEmpty()) sMap = subjectMapper.selectBatchIds(sIds).stream().collect(Collectors.toMap(Subject::getId, s -> s));
        }

        List<Map<String, Object>> records = new ArrayList<>();
        for (ErrorBook eb : result.getRecords()) {
            Question q = qMap.get(eb.getQuestionId());
            Subject s = q != null ? sMap.get(q.getSubjectId()) : null;
            Map<String, Object> item = new LinkedHashMap<>();
            item.put("id", eb.getId());
            item.put("questionId", eb.getQuestionId());
            item.put("wrongAnswer", eb.getWrongAnswer());
            item.put("wrongCount", eb.getWrongCount());
            item.put("createTime", eb.getCreateTime());
            if (q != null) {
                item.put("content", q.getContent());
                item.put("questionType", q.getQuestionType());
                item.put("year", q.getYear());
                item.put("province", q.getProvince());
                item.put("paperType", q.getPaperType());
                item.put("subjectName", s != null ? s.getName() : "");
                item.put("answer", q.getAnswer());
                item.put("analysis", q.getAnalysis());
            }
            records.add(item);
        }
        return Result.success(PageResult.of(result.getTotal(), page, pageSize, records));
    }

    @DeleteMapping("/{id}")
    public Result<?> remove(@PathVariable Long id) {
        ErrorBook eb = errorBookMapper.selectById(id);
        if (eb != null) { eb.setIsRemoved(1); errorBookMapper.updateById(eb); }
        return Result.success();
    }
}
