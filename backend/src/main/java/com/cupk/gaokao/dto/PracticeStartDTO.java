package com.cupk.gaokao.dto;

import lombok.Data;
import java.util.List;

@Data
public class PracticeStartDTO {
    private Long subjectId;
    private List<Long> knowledgePointIds;  // 知识点（多选）
    private String questionType;           // single_choice / multi_choice / fill_blank
    private Integer yearStart;
    private Integer yearEnd;
    private List<String> provinces;        // 省份（多选）
    private Integer count;                 // 题量
}
