package com.cupk.gaokao.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.cupk.gaokao.entity.Subject;
import com.cupk.gaokao.mapper.SubjectMapper;
import com.cupk.gaokao.service.SubjectService;
import org.springframework.stereotype.Service;

@Service
public class SubjectServiceImpl extends ServiceImpl<SubjectMapper, Subject> implements SubjectService {
}
