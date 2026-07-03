package com.cupk.gaokao.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.time.LocalDateTime;

@Data
@TableName("t_question")
public class Question {
    @TableId(type = IdType.AUTO)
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
    private LocalDateTime createTime;
    private LocalDateTime updateTime;
}
