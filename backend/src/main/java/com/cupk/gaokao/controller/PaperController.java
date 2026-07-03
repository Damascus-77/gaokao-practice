package com.cupk.gaokao.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.cupk.gaokao.common.PageResult;
import com.cupk.gaokao.common.Result;
import com.cupk.gaokao.entity.ExamPaper;
import com.cupk.gaokao.mapper.ExamPaperMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/papers")
public class PaperController {
    @Autowired
    private ExamPaperMapper paperMapper;

    @GetMapping
    public Result<PageResult<ExamPaper>> list(
            @RequestParam(required = false) Long subjectId,
            @RequestParam(required = false) Integer year,
            @RequestParam(required = false) String province,
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int pageSize) {
        LambdaQueryWrapper<ExamPaper> wrapper = new LambdaQueryWrapper<>();
        if (subjectId != null) wrapper.eq(ExamPaper::getSubjectId, subjectId);
        if (year != null) wrapper.eq(ExamPaper::getYear, year);
        if (province != null) wrapper.eq(ExamPaper::getProvince, province);
        wrapper.orderByDesc(ExamPaper::getYear);
        Page<ExamPaper> result = paperMapper.selectPage(new Page<>(page, pageSize), wrapper);
        return Result.success(PageResult.of(result.getTotal(), page, pageSize, result.getRecords()));
    }

    @GetMapping("/{id}")
    public Result<ExamPaper> detail(@PathVariable Long id) {
        return Result.success(paperMapper.selectById(id));
    }

    @PostMapping
    public Result<ExamPaper> add(@RequestBody ExamPaper paper) {
        paperMapper.insert(paper);
        return Result.success(paper);
    }

    @PutMapping("/{id}")
    public Result<ExamPaper> update(@PathVariable Long id, @RequestBody ExamPaper paper) {
        paper.setId(id);
        paperMapper.updateById(paper);
        return Result.success(paper);
    }

    @DeleteMapping("/{id}")
    public Result<?> delete(@PathVariable Long id) {
        paperMapper.deleteById(id);
        return Result.success();
    }
}
