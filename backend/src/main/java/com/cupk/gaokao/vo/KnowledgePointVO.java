package com.cupk.gaokao.vo;

import lombok.Data;
import java.util.List;

@Data
public class KnowledgePointVO {
    private Long id;
    private String name;
    private Long subjectId;
    private Long parentId;
    private Integer level;
    private Integer sortOrder;
    private List<KnowledgePointVO> children;  // 子节点
}
