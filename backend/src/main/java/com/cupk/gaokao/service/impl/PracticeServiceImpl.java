package com.cupk.gaokao.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.cupk.gaokao.dto.PracticeStartDTO;
import com.cupk.gaokao.dto.PracticeSubmitDTO;
import com.cupk.gaokao.entity.*;
import com.cupk.gaokao.mapper.*;
import com.cupk.gaokao.service.PracticeService;
import com.cupk.gaokao.vo.PracticeResultVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class PracticeServiceImpl extends ServiceImpl<PracticeSessionMapper, PracticeSession> implements PracticeService {

    @Autowired
    private QuestionMapper questionMapper;
    @Autowired
    private QuestionOptionMapper optionMapper;
    @Autowired
    private PracticeRecordMapper recordMapper;
    @Autowired
    private ErrorBookMapper errorBookMapper;

    @Override
    @Transactional
    public PracticeSession startPractice(Long userId, PracticeStartDTO dto) {
        // 随机抽题
        LambdaQueryWrapper<Question> wrapper = new LambdaQueryWrapper<Question>()
                .eq(Question::getSubjectId, dto.getSubjectId())
                .in(Question::getQuestionType, "single_choice", "multi_choice", "fill_blank");

        if (dto.getKnowledgePointIds() != null && !dto.getKnowledgePointIds().isEmpty()) {
            wrapper.in(Question::getKnowledgePointId, dto.getKnowledgePointIds());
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

        int count = dto.getCount() != null ? Math.min(dto.getCount(), 50) : 10;
        wrapper.last("ORDER BY RAND() LIMIT " + count);

        List<Question> questions = questionMapper.selectList(wrapper);

        // 创建会话
        PracticeSession session = new PracticeSession();
        session.setUserId(userId);
        session.setSubjectId(dto.getSubjectId());
        session.setQuestionCount(questions.size());
        session.setCorrectCount(0);
        session.setWrongCount(0);
        save(session);

        // 会话创建后，将题目ID列表放入 session（前端使用）
        // 这里通过 session.getId() 关联即可
        return session;
    }

    @Override
    @Transactional
    public PracticeRecord submitAnswer(Long userId, PracticeSubmitDTO dto) {
        Question question = questionMapper.selectById(dto.getQuestionId());
        if (question == null) throw new RuntimeException("题目不存在");

        boolean isCorrect = checkAnswer(question, dto.getUserAnswer());

        PracticeRecord record = new PracticeRecord();
        record.setUserId(userId);
        record.setQuestionId(dto.getQuestionId());
        record.setSessionId(dto.getSessionId());
        record.setUserAnswer(dto.getUserAnswer());
        record.setIsCorrect(isCorrect ? 1 : 0);
        record.setPracticeType("small");
        recordMapper.insert(record);

        // 更新会话统计
        PracticeSession session = getById(dto.getSessionId());
        if (session != null) {
            if (isCorrect) {
                session.setCorrectCount(session.getCorrectCount() + 1);
            } else {
                session.setWrongCount(session.getWrongCount() + 1);
                // 加入错题本
                addToErrorBook(userId, dto.getQuestionId(), dto.getUserAnswer());
            }
            updateById(session);
        }

        return record;
    }

    @Override
    public PracticeResultVO getResult(Long sessionId) {
        PracticeSession session = getById(sessionId);
        if (session == null) throw new RuntimeException("会话不存在");

        PracticeResultVO vo = new PracticeResultVO();
        vo.setSessionId(sessionId);
        vo.setTotalCount(session.getQuestionCount());
        vo.setCorrectCount(session.getCorrectCount());
        vo.setWrongCount(session.getWrongCount());
        vo.setAccuracy(session.getQuestionCount() > 0
                ? Math.round(session.getCorrectCount() * 10000.0 / session.getQuestionCount()) / 100.0
                : 0);
        return vo;
    }

    private boolean checkAnswer(Question question, String userAnswer) {
        if (userAnswer == null) return false;
        String correct = question.getAnswer();
        if (correct == null) return false;

        switch (question.getQuestionType()) {
            case "single_choice":
            case "multi_choice":
                // 去除空格，统一大小写比较
                return userAnswer.trim().equalsIgnoreCase(correct.trim());
            case "fill_blank":
                // 填空题：去除空格后比较
                return userAnswer.trim().equals(correct.trim());
            default:
                return userAnswer.trim().equalsIgnoreCase(correct.trim());
        }
    }

    private void addToErrorBook(Long userId, Long questionId, String wrongAnswer) {
        ErrorBook existing = errorBookMapper.selectOne(new LambdaQueryWrapper<ErrorBook>()
                .eq(ErrorBook::getUserId, userId)
                .eq(ErrorBook::getQuestionId, questionId));

        if (existing != null) {
            existing.setWrongAnswer(wrongAnswer);
            existing.setWrongCount(existing.getWrongCount() + 1);
            existing.setIsRemoved(0);
            errorBookMapper.updateById(existing);
        } else {
            ErrorBook eb = new ErrorBook();
            eb.setUserId(userId);
            eb.setQuestionId(questionId);
            eb.setWrongAnswer(wrongAnswer);
            eb.setWrongCount(1);
            eb.setIsRemoved(0);
            errorBookMapper.insert(eb);
        }
    }
}
