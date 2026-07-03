package com.cupk.gaokao.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.cupk.gaokao.dto.LoginDTO;
import com.cupk.gaokao.dto.RegisterDTO;
import com.cupk.gaokao.entity.User;

public interface UserService extends IService<User> {
    User login(LoginDTO dto);
    User register(RegisterDTO dto);
    User getByUsername(String username);
}
