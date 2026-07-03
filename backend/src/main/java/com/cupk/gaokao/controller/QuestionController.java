package com.cupk.gaokao.controller;

import com.cupk.gaokao.common.PageResult;
import com.cupk.gaokao.common.Result;
import com.cupk.gaokao.dto.QuestionQueryDTO;
import com.cupk.gaokao.entity.Question;
import com.cupk.gaokao.service.QuestionService;
import com.cupk.gaokao.vo.QuestionVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/questions")
public class QuestionController {
    @Autowired
    private QuestionService questionService;

    /** 分页查询题目 */
    @GetMapping
    public Result<PageResult<QuestionVO>> list(QuestionQueryDTO dto) {
        return Result.success(questionService.pageQuery(dto));
    }

    /** 题目详情（含选项） */
    @GetMapping("/{id}")
    public Result<QuestionVO> detail(@PathVariable Long id) {
        return Result.success(questionService.getDetail(id));
    }

    /** 新增题目 */
    @PostMapping
    public Result<Question> add(@RequestBody Question question) {
        questionService.save(question);
        return Result.success(question);
    }

    /** 修改题目 */
    @PutMapping("/{id}")
    public Result<Question> update(@PathVariable Long id, @RequestBody Question question) {
        question.setId(id);
        questionService.updateById(question);
        return Result.success(question);
    }

    /** 删除题目 */
    @DeleteMapping("/{id}")
    public Result<?> delete(@PathVariable Long id) {
        questionService.removeById(id);
        return Result.success();
    }

    /** 随机抽题（刷小题用） */
    @PostMapping("/random-pick")
    public Result<List<QuestionVO>> randomPick(@RequestBody QuestionQueryDTO dto) {
        return Result.success(questionService.randomPick(dto));
    }
}
