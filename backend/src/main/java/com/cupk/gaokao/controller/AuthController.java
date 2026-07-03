package com.cupk.gaokao.controller;

import com.cupk.gaokao.common.Result;
import com.cupk.gaokao.dto.LoginDTO;
import com.cupk.gaokao.dto.RegisterDTO;
import com.cupk.gaokao.entity.User;
import com.cupk.gaokao.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api")
public class AuthController {
    @Autowired
    private UserService userService;

    @PostMapping("/login")
    public Result<User> login(@RequestBody LoginDTO dto) {
        User user = userService.login(dto);
        // 清除密码后返回
        user.setPassword(null);
        return Result.success(user);
    }

    @PostMapping("/register")
    public Result<User> register(@RequestBody RegisterDTO dto) {
        User user = userService.register(dto);
        user.setPassword(null);
        return Result.success(user);
    }
}
