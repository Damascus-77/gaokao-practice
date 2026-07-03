package com.cupk.gaokao.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import java.time.LocalDateTime;

@Data
@TableName("t_error_book")
public class ErrorBook {
    @TableId(type = IdType.AUTO)
    private Long id;
    private Long userId;
    private Long questionId;
    private String wrongAnswer;
    private Integer wrongCount;
    private Integer isRemoved;
    private LocalDateTime createTime;
    private LocalDateTime updateTime;
}
