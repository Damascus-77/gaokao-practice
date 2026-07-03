package com.cupk.gaokao.dto;

import lombok.Data;
import java.util.List;

@Data
public class QuestionQueryDTO {
    private Long subjectId;
    private Long knowledgePointId;       // 单个知识点（后端兼容）
    private List<Long> knowledgePointIds; // 多个知识点（前端传入）
    private String questionType;         // single_choice / multi_choice / fill_blank
    private Integer yearStart;          // 起始年份
    private Integer yearEnd;            // 结束年份
    private List<String> provinces;     // 省份列表（多选）
    private String mathCategory;        // 文科/理科/通用
    private Integer count;              // 抽题数量（刷题用）
    private Integer page = 1;
    private Integer pageSize = 10;
}
