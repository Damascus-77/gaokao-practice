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

@RestController
@RequestMapping("/api/bookmarks")
public class BookmarkController {
    @Autowired private BookmarkMapper bookmarkMapper;
    @Autowired private QuestionMapper questionMapper;
    @Autowired private SubjectMapper subjectMapper;

    @GetMapping
    public Result<PageResult<Map<String, Object>>> list(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int pageSize) {
        Long userId = 1L;
        Page<Bookmark> result = bookmarkMapper.selectPage(
                new Page<>(page, pageSize),
                new LambdaQueryWrapper<Bookmark>().eq(Bookmark::getUserId, userId).orderByDesc(Bookmark::getCreateTime));

        Set<Long> qIds = new HashSet<>();
        result.getRecords().forEach(b -> qIds.add(b.getQuestionId()));
        Map<Long, Question> qMap = qIds.isEmpty() ? Map.of()
                : questionMapper.selectBatchIds(qIds).stream().collect(java.util.stream.Collectors.toMap(Question::getId, q -> q));
        Set<Long> sIds = new HashSet<>();
        qMap.values().forEach(q -> { if (q.getSubjectId() != null) sIds.add(q.getSubjectId()); });
        Map<Long, Subject> sMap = sIds.isEmpty() ? Map.of()
                : subjectMapper.selectBatchIds(sIds).stream().collect(java.util.stream.Collectors.toMap(Subject::getId, s -> s));

        List<Map<String, Object>> records = new ArrayList<>();
        for (Bookmark b : result.getRecords()) {
            Question q = qMap.get(b.getQuestionId());
            Subject s = q != null ? sMap.get(q.getSubjectId()) : null;
            Map<String, Object> item = new LinkedHashMap<>();
            item.put("id", b.getId());
            item.put("questionId", b.getQuestionId());
            item.put("createTime", b.getCreateTime());
            if (q != null) {
                item.put("content", q.getContent());
                item.put("questionType", q.getQuestionType());
                item.put("year", q.getYear());
                item.put("province", q.getProvince());
                item.put("paperType", q.getPaperType());
                item.put("subjectName", s != null ? s.getName() : "");
                item.put("answer", q.getAnswer());
            }
            records.add(item);
        }
        return Result.success(PageResult.of(result.getTotal(), page, pageSize, records));
    }

    @PostMapping
    public Result<?> toggle(@RequestParam Long questionId) {
        Long userId = 1L;
        Bookmark existing = bookmarkMapper.selectOne(new LambdaQueryWrapper<Bookmark>()
                .eq(Bookmark::getUserId, userId).eq(Bookmark::getQuestionId, questionId));
        if (existing != null) {
            bookmarkMapper.deleteById(existing.getId());
            return Result.success(Map.of("action", "removed", "message", "已取消收藏"));
        }
        Bookmark bm = new Bookmark();
        bm.setUserId(userId);
        bm.setQuestionId(questionId);
        bookmarkMapper.insert(bm);
        return Result.success(Map.of("action", "added", "message", "收藏成功"));
    }
}
