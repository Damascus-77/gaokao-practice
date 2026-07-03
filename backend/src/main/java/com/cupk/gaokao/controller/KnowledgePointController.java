package com.cupk.gaokao.controller;

import com.cupk.gaokao.common.Result;
import com.cupk.gaokao.entity.KnowledgePoint;
import com.cupk.gaokao.service.KnowledgePointService;
import com.cupk.gaokao.vo.KnowledgePointVO;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/knowledge-points")
public class KnowledgePointController {
    @Autowired
    private KnowledgePointService knowledgePointService;

    /** 获取某科目下的知识点树 */
    @GetMapping("/tree/{subjectId}")
    public Result<List<KnowledgePointVO>> tree(@PathVariable Long subjectId) {
        List<KnowledgePoint> all = knowledgePointService.getTreeBySubjectId(subjectId);
        // 构建树形VO
        List<KnowledgePointVO> vos = all.stream().map(k -> {
            KnowledgePointVO vo = new KnowledgePointVO();
            BeanUtils.copyProperties(k, vo);
            return vo;
        }).collect(Collectors.toList());

        // 按parentId分组，构建树
        Map<Long, List<KnowledgePointVO>> childrenMap = vos.stream()
                .filter(v -> v.getParentId() != 0)
                .collect(Collectors.groupingBy(KnowledgePointVO::getParentId));

        vos.forEach(vo -> vo.setChildren(childrenMap.get(vo.getId())));

        // 返回根节点
        List<KnowledgePointVO> roots = vos.stream()
                .filter(v -> v.getParentId() == 0)
                .collect(Collectors.toList());

        return Result.success(roots);
    }

    @PostMapping
    public Result<KnowledgePoint> add(@RequestBody KnowledgePoint knowledgePoint) {
        knowledgePointService.save(knowledgePoint);
        return Result.success(knowledgePoint);
    }

    @PutMapping("/{id}")
    public Result<KnowledgePoint> update(@PathVariable Long id, @RequestBody KnowledgePoint knowledgePoint) {
        knowledgePoint.setId(id);
        knowledgePointService.updateById(knowledgePoint);
        return Result.success(knowledgePoint);
    }

    @DeleteMapping("/{id}")
    public Result<?> delete(@PathVariable Long id) {
        knowledgePointService.removeById(id);
        return Result.success();
    }
}
