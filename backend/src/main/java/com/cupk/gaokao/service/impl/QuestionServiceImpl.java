package com.cupk.gaokao.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.cupk.gaokao.common.PageResult;
import com.cupk.gaokao.dto.QuestionQueryDTO;
import com.cupk.gaokao.entity.Question;
import com.cupk.gaokao.entity.QuestionOption;
import com.cupk.gaokao.mapper.QuestionMapper;
import com.cupk.gaokao.mapper.QuestionOptionMapper;
import com.cupk.gaokao.service.QuestionService;
import com.cupk.gaokao.vo.QuestionVO;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class QuestionServiceImpl extends ServiceImpl<QuestionMapper, Question> implements QuestionService {

    @Autowired
    private QuestionOptionMapper optionMapper;

    @Override
    public PageResult<QuestionVO> pageQuery(QuestionQueryDTO dto) {
        LambdaQueryWrapper<Question> wrapper = buildQueryWrapper(dto);
        Page<Question> page = new Page<>(dto.getPage(), dto.getPageSize());
        Page<Question> result = page(page, wrapper);

        List<QuestionVO> voList = result.getRecords().stream()
                .map(this::toVO)
                .collect(Collectors.toList());

        return PageResult.of(result.getTotal(), dto.getPage(), dto.getPageSize(), voList);
    }

    @Override
    public List<QuestionVO> randomPick(QuestionQueryDTO dto) {
        LambdaQueryWrapper<Question> wrapper = buildQueryWrapper(dto);
        // 安全抽题：count 已在 Controller 层限定范围
        int limit = Math.min(dto.getCount() != null ? dto.getCount() : 10, 50);
        wrapper.last("ORDER BY RAND() LIMIT " + limit);

        List<Question> list = list(wrapper);
        return list.stream().map(this::toVO).collect(Collectors.toList());
    }

    @Override
    public QuestionVO getDetail(Long id) {
        Question question = getById(id);
        if (question == null) return null;
        return toVO(question);
    }

    private QuestionVO toVO(Question question) {
        QuestionVO vo = new QuestionVO();
        BeanUtils.copyProperties(question, vo);
        // 查选项
        List<QuestionOption> options = optionMapper.selectList(
                new LambdaQueryWrapper<QuestionOption>()
                        .eq(QuestionOption::getQuestionId, question.getId())
                        .orderByAsc(QuestionOption::getOptionKey));
        vo.setOptions(options);
        return vo;
    }

    private LambdaQueryWrapper<Question> buildQueryWrapper(QuestionQueryDTO dto) {
        LambdaQueryWrapper<Question> wrapper = new LambdaQueryWrapper<>();
        if (dto.getSubjectId() != null) {
            wrapper.eq(Question::getSubjectId, dto.getSubjectId());
        }
        if (dto.getKnowledgePointIds() != null && !dto.getKnowledgePointIds().isEmpty()) {
            wrapper.in(Question::getKnowledgePointId, dto.getKnowledgePointIds());
        } else if (dto.getKnowledgePointId() != null) {
            wrapper.eq(Question::getKnowledgePointId, dto.getKnowledgePointId());
        }
        if (dto.getQuestionType() != null && !dto.getQuestionType().isEmpty()) {
            String[] types = dto.getQuestionType().split(",");
            wrapper.in(Question::getQuestionType, (Object[]) types);
        }
        if (dto.getYearStart() != null) {
            wrapper.ge(Question::getYear, dto.getYearStart());
        }
        if (dto.getYearEnd() != null) {
            wrapper.le(Question::getYear, dto.getYearEnd());
        }
        if (dto.getProvinces() != null && !dto.getProvinces().isEmpty()) {
            wrapper.in(Question::getProvince, dto.getProvinces());
        }
        if (dto.getMathCategory() != null && !dto.getMathCategory().isEmpty()) {
            wrapper.eq(Question::getMathCategory, dto.getMathCategory());
        }
        return wrapper;
    }
}
