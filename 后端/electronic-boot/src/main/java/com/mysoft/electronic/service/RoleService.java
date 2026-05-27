package com.mysoft.electronic.service;

import com.mysoft.electronic.condition.RoleCondition;
import com.mysoft.electronic.pojo.Role;

import java.util.List;
import java.util.Map;

public interface RoleService {

    List<Role> getRoles(RoleCondition condition);

    Integer updateRole(Map<String, Object> params);
}
