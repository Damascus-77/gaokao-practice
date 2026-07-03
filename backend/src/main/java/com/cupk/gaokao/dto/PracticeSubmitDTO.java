package com.cupk.gaokao.dto;

import lombok.Data;
import java.util.List;

@Data
public class PracticeSubmitDTO {
    private Long sessionId;
    private Long questionId;
    private String userAnswer;          // 用户答案（选择题：A/B/C/D，填空题：文字）
}
