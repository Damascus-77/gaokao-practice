package com.cupk.gaokao.controller;

import com.cupk.gaokao.common.Result;
import com.cupk.gaokao.dto.PracticeStartDTO;
import com.cupk.gaokao.dto.PracticeSubmitDTO;
import com.cupk.gaokao.entity.PracticeRecord;
import com.cupk.gaokao.entity.PracticeSession;
import com.cupk.gaokao.service.PracticeService;
import com.cupk.gaokao.vo.PracticeResultVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/practice")
public class PracticeController {
    @Autowired
    private PracticeService practiceService;

    /** 开始刷题：创建会话 */
    @PostMapping("/start")
    public Result<PracticeSession> start(@RequestBody PracticeStartDTO dto) {
        // TODO: 从token获取userId，暂时写死为1
        Long userId = 1L;
        return Result.success(practiceService.startPractice(userId, dto));
    }

    /** 提交单题答案 */
    @PostMapping("/submit")
    public Result<PracticeRecord> submit(@RequestBody PracticeSubmitDTO dto) {
        Long userId = 1L;
        return Result.success(practiceService.submitAnswer(userId, dto));
    }

    /** 获取刷题结果 */
    @GetMapping("/result/{sessionId}")
    public Result<PracticeResultVO> result(@PathVariable Long sessionId) {
        return Result.success(practiceService.getResult(sessionId));
    }
}
