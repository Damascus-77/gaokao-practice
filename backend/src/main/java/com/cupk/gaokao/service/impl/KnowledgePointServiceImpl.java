package com.cupk.gaokao.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.cupk.gaokao.entity.KnowledgePoint;
import com.cupk.gaokao.mapper.KnowledgePointMapper;
import com.cupk.gaokao.service.KnowledgePointService;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

@Service
public class KnowledgePointServiceImpl extends ServiceImpl<KnowledgePointMapper, KnowledgePoint> implements KnowledgePointService {

    @Override
    public List<KnowledgePoint> getTreeBySubjectId(Long subjectId) {
        // 获取该科目下所有知识点
        List<KnowledgePoint> all = list(new LambdaQueryWrapper<KnowledgePoint>()
                .eq(KnowledgePoint::getSubjectId, subjectId)
                .orderByAsc(KnowledgePoint::getSortOrder));

        // 构建树形结构：找出根节点（parentId=0），Controller层负责组装VO树
        return all.stream()
                .filter(k -> k.getParentId() == 0)
                .collect(Collectors.toList());
    }
}
