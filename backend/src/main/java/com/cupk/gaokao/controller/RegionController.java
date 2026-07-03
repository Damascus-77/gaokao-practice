package com.cupk.gaokao.controller;

import com.cupk.gaokao.common.Result;
import org.springframework.web.bind.annotation.*;

import java.util.*;

@RestController
@RequestMapping("/api/regions")
public class RegionController {

    /** 获取可选的省份列表 */
    @GetMapping
    public Result<List<String>> listProvinces() {
        List<String> provinces = Arrays.asList(
            "北京","上海","天津","重庆",
            "河北","山西","辽宁","吉林","黑龙江",
            "江苏","浙江","安徽","福建","江西","山东",
            "河南","湖北","湖南","广东","海南",
            "四川","贵州","云南","陕西","甘肃","青海",
            "内蒙古","广西","西藏","宁夏","新疆"
        );
        return Result.success(provinces);
    }

    /** 获取可选年份列表 */
    @GetMapping("/years")
    public Result<List<Integer>> listYears() {
        List<Integer> years = new ArrayList<>();
        for (int y = 2025; y >= 2005; y--) years.add(y);
        return Result.success(years);
    }
}
