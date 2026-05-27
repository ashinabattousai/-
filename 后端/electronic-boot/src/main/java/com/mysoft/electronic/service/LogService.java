package com.mysoft.electronic.service;

import com.github.pagehelper.PageInfo;
import com.mysoft.electronic.condition.LogCondition;
import com.mysoft.electronic.pojo.Log;


public interface LogService {

    int addLog(Log log);

    PageInfo<Log> searchLog(LogCondition condition);
}
