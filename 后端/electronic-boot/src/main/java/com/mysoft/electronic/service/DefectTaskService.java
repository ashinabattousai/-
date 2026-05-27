package com.mysoft.electronic.service;

import com.github.pagehelper.PageInfo;
import com.mysoft.electronic.condition.DefectTaskCondition;
import com.mysoft.electronic.pojo.DefectTask;

import java.util.Map;

public interface DefectTaskService {

    int addDefectTask(Map<String,Object> params);

    PageInfo<DefectTask> searchDefectTask(DefectTaskCondition condition);

    Integer updateDefectTask(Map<String, Object> params);
}
