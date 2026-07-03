package com.cupk.gaokao.vo;

import lombok.Data;

@Data
public class PracticeResultVO {
    private Long sessionId;
    private Integer totalCount;
    private Integer correctCount;
    private Integer wrongCount;
    private Double accuracy;  // 正确率 0-100
}
