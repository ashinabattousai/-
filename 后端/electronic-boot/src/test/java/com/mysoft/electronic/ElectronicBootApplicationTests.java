package com.mysoft.electronic;

import com.mysoft.electronic.mapper.UserMapper;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;

@SpringBootTest
class ElectronicBootApplicationTests {
    @Autowired
  private UserMapper userMapper;
    @Test
    void go() {
        System.out.println(userMapper.getUserMenus("admin"));
    }

}
