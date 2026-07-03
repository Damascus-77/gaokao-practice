package com.cupk.gaokao.controller;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.cupk.gaokao.common.PageResult;
import com.cupk.gaokao.common.Result;
import com.cupk.gaokao.entity.User;
import com.cupk.gaokao.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import java.util.Map;

@RestController
@RequestMapping("/api/users")
public class UserController {
    @Autowired private UserService userService;

    @GetMapping("/list")
    public Result<PageResult<User>> list(
            @RequestParam(defaultValue="1") int page,
            @RequestParam(defaultValue="10") int pageSize) {
        Page<User> result = userService.page(new Page<>(page, pageSize));
        result.getRecords().forEach(u -> u.setPassword(null));
        return Result.success(PageResult.of(result.getTotal(), page, pageSize, result.getRecords()));
    }

    @PutMapping("/status/{id}")
    public Result<?> toggleStatus(@PathVariable Long id, @RequestBody Map<String,Integer> body) {
        User user = userService.getById(id);
        if (user != null) { user.setStatus(body.get("status")); userService.updateById(user); }
        return Result.success();
    }

    @DeleteMapping("/{id}")
    public Result<?> delete(@PathVariable Long id) { userService.removeById(id); return Result.success(); }
}
