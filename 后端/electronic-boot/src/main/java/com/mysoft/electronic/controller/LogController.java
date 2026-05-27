package com.mysoft.electronic.controller;

import com.github.pagehelper.PageInfo;
import com.mysoft.electronic.condition.LogCondition;
import com.mysoft.electronic.pojo.Log;
import com.mysoft.electronic.result.Result;
import com.mysoft.electronic.service.LogService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/log")
public class LogController {

    @Autowired
    private LogService logService;

    /**
     * http://localhost:8084/log
      * @param logCondition
     * @return
     */
    @GetMapping
    @PreAuthorize("hasRole('ROLE_ADMIN')")
    public Result<PageInfo<Log>> search(LogCondition logCondition){
        return Result.ok(logService.searchLog(logCondition));
    }
}
