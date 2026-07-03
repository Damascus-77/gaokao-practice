package com.cupk.gaokao.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import java.time.LocalDateTime;

@Data
@TableName("t_ai_chat_record")
public class AiChatRecord {
    @TableId(type = IdType.AUTO)
    private Long id;
    private Long userId;
    private Long questionId;
    private String userMessage;
    private String aiReply;
    private LocalDateTime createTime;
}
