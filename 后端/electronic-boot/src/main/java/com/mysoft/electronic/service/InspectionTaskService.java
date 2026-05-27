package com.mysoft.electronic.service;

import com.github.pagehelper.PageInfo;
import com.mysoft.electronic.condition.InspectionTaskCondition;
import com.mysoft.electronic.pojo.InspectionTask;

import java.util.Map;

public interface InspectionTaskService {

    Integer addInspectionTask(Map<String,Object> params);

    PageInfo<InspectionTask> searchInspectionTask(InspectionTaskCondition condition);

    Integer updateInspectionTask(Map<String, Object> params);

    Integer deleteInspectionTask(Long id);
}
