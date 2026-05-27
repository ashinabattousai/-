package com.mysoft.electronic.service.impl;

import com.mysoft.electronic.condition.RoleCondition;
import com.mysoft.electronic.mapper.RoleMapper;
import com.mysoft.electronic.pojo.Role;
import com.mysoft.electronic.service.RoleService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Map;

@Service
public class RoleServiceImpl implements RoleService {

    @Autowired
    private RoleMapper roleMapper;

    @Transactional(readOnly = true)
    @Override
    public List<Role> getRoles(RoleCondition condition) {
        return roleMapper.getRoles(condition);
    }

    @Transactional(rollbackFor = Exception.class)
    @Override
    public Integer updateRole(Map<String, Object> params) {
        return roleMapper.updateRole(params);
    }
}
