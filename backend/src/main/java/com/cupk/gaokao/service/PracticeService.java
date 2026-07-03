package com.cupk.gaokao.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.cupk.gaokao.entity.PracticeSession;
import com.cupk.gaokao.entity.PracticeRecord;
import com.cupk.gaokao.dto.PracticeStartDTO;
import com.cupk.gaokao.dto.PracticeSubmitDTO;
import com.cupk.gaokao.vo.PracticeResultVO;
import java.util.List;

public interface PracticeService extends IService<PracticeSession> {
    /** 开始刷题：创建会话+随机抽题 */
    PracticeSession startPractice(Long userId, PracticeStartDTO dto);

    /** 提交单题答案 */
    PracticeRecord submitAnswer(Long userId, PracticeSubmitDTO dto);

    /** 获取刷题结果 */
    PracticeResultVO getResult(Long sessionId);
}
