package com.mysoft.electronic.service;

import com.github.pagehelper.PageInfo;
import com.mysoft.electronic.condition.InspectionTaskCondition;
import com.mysoft.electronic.pojo.InspectionReception;

import java.util.Map;

public interface InspectionReceptionService {

    Integer addInspectionReception(Map<String,Object> params);

    PageInfo<InspectionReception> searchInspectionReception(InspectionTaskCondition condition);

    Integer updateInspectionReception(Map<String, Object> params);

    Integer deleteInspectionReception(Long id);
}
