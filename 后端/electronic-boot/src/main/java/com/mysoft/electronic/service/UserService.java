package com.mysoft.electronic.service;

import com.github.pagehelper.PageInfo;
import com.mysoft.electronic.condition.LoginInfo;
import com.mysoft.electronic.condition.UserCondition;
import com.mysoft.electronic.condition.UserItemCondition;
import com.mysoft.electronic.excel.ExcelProcessor;
import com.mysoft.electronic.pojo.User;
import org.springframework.security.core.userdetails.UserDetailsService;

import java.util.List;
import java.util.Map;

public interface UserService extends ExcelProcessor<User>, UserDetailsService {

    Map<String,Object> getInitInfo(User user);

    PageInfo<User> searchUsers(UserCondition userCondition);

    int addUser(Map<String,Object> params);

    int deleteUser(List<String> usernames);

    int changeUserState(Map<String, Object> params);

    int updateUser(Map<String, Object> params);

    List<User> getExportUsers(UserCondition userCondition);

    int updateUserRole(String username, Integer roleId);

    PageInfo<User> getUserItems(UserItemCondition userItemCondition);
}
