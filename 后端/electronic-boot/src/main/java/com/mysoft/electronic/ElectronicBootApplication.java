package com.mysoft.electronic;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
public class ElectronicBootApplication {

    public static void main(String[] args) {
        SpringApplication.run(ElectronicBootApplication.class, args);
        System.out.println("系统已启动");
    }

}
