package com.cupk.gaokao.vo;

import com.cupk.gaokao.entity.QuestionOption;
import lombok.Data;
import java.time.LocalDateTime;
import java.util.List;

@Data
public class QuestionVO {
    private Long id;
    private Long subjectId;
    private Long knowledgePointId;
    private String questionType;
    private Integer year;
    private String province;
    private String paperType;
    private String mathCategory;
    private String content;
    private String answer;
    private String analysis;
    private Integer difficulty;
    private String source;
    private List<QuestionOption> options;  // 选项列表（仅选择题）
    private LocalDateTime createTime;
}
