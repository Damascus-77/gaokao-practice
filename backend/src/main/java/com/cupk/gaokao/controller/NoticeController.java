package com.cupk.gaokao.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.cupk.gaokao.common.PageResult;
import com.cupk.gaokao.common.Result;
import com.cupk.gaokao.entity.*;
import com.cupk.gaokao.mapper.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@RestController
@RequestMapping("/api/notices")
public class NoticeController {
    @Autowired private NoticeMapper noticeMapper;

    @GetMapping("/list")
    public Result<PageResult<Notice>> list(
            @RequestParam(defaultValue="1") int page,
            @RequestParam(defaultValue="10") int pageSize) {
        LambdaQueryWrapper<Notice> w = new LambdaQueryWrapper<Notice>()
                .orderByDesc(Notice::getCreateTime);
        Page<Notice> p = noticeMapper.selectPage(new Page<>(page, pageSize), w);
        return Result.success(PageResult.of(p.getTotal(), page, pageSize, p.getRecords()));
    }

    @GetMapping("/active")
    public Result<List<Notice>> active() {
        List<Notice> list = noticeMapper.selectList(
                new LambdaQueryWrapper<Notice>().eq(Notice::getStatus, 1)
                        .orderByDesc(Notice::getCreateTime).last("LIMIT 5"));
        return Result.success(list);
    }

    @PostMapping
    public Result<Notice> add(@RequestBody Notice n) { n.setPublisherId(1L); noticeMapper.insert(n); return Result.success(n); }

    @PutMapping("/{id}")
    public Result<Notice> update(@PathVariable Long id, @RequestBody Notice n) { n.setId(id); noticeMapper.updateById(n); return Result.success(n); }

    @DeleteMapping("/{id}")
    public Result<?> delete(@PathVariable Long id) { noticeMapper.deleteById(id); return Result.success(); }
}
