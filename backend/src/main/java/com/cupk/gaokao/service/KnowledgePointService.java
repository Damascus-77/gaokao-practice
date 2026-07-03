package com.cupk.gaokao.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.cupk.gaokao.entity.KnowledgePoint;
import java.util.List;

public interface KnowledgePointService extends IService<KnowledgePoint> {
    /** 获取某科目下的知识点树 */
    List<KnowledgePoint> getTreeBySubjectId(Long subjectId);
}
