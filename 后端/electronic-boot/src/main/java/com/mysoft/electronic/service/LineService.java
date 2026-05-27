package com.mysoft.electronic.service;

import com.github.pagehelper.PageInfo;
import com.mysoft.electronic.condition.LineCondition;
import com.mysoft.electronic.pojo.Line;

import java.util.Map;

public interface LineService {

    PageInfo<Line> searchLines(LineCondition condition);

    Integer addLine(Map<String, Object> params);

    Integer deleteLine(String lineId);

    Integer updateLines(Map<String, Object> params);

}
