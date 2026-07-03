package com.cupk.gaokao.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.cupk.gaokao.entity.Question;
import com.cupk.gaokao.dto.QuestionQueryDTO;
import com.cupk.gaokao.vo.QuestionVO;
import com.cupk.gaokao.common.PageResult;
import java.util.List;

public interface QuestionService extends IService<Question> {
    /** 分页查询题目（含选项） */
    PageResult<QuestionVO> pageQuery(QuestionQueryDTO dto);

    /** 按筛选条件随机抽题（刷小题用） */
    List<QuestionVO> randomPick(QuestionQueryDTO dto);

    /** 获取题目详情（含选项） */
    QuestionVO getDetail(Long id);
}
