package com.mysoft.electronic.service;

import com.github.pagehelper.PageInfo;
import com.mysoft.electronic.condition.TowerCondition;
import com.mysoft.electronic.pojo.Tower;

import java.util.List;
import java.util.Map;

public interface TowerService {

    PageInfo<Tower> searchTowers(TowerCondition condition);

    Integer updateTowers(Map<String, Object> params);

    String getTowerId(String orders);

    String getTowerId(String startNumber, int towNum);

    Integer addTower(Tower tower);

    Integer deleteTowers(List<String> towerIds);
}
