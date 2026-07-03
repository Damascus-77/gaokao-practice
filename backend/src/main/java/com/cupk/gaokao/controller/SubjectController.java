package com.cupk.gaokao.controller;

import com.cupk.gaokao.common.Result;
import com.cupk.gaokao.entity.Subject;
import com.cupk.gaokao.service.SubjectService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/subjects")
public class SubjectController {
    @Autowired
    private SubjectService subjectService;

    @GetMapping
    public Result<List<Subject>> list() {
        return Result.success(subjectService.list());
    }

    @PostMapping
    public Result<Subject> add(@RequestBody Subject subject) {
        subjectService.save(subject);
        return Result.success(subject);
    }

    @PutMapping("/{id}")
    public Result<Subject> update(@PathVariable Long id, @RequestBody Subject subject) {
        subject.setId(id);
        subjectService.updateById(subject);
        return Result.success(subject);
    }

    @DeleteMapping("/{id}")
    public Result<?> delete(@PathVariable Long id) {
        subjectService.removeById(id);
        return Result.success();
    }
}
