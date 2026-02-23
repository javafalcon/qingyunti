package com.qingyunti;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.mybatis.spring.annotation.MapperScan;

@SpringBootApplication
@MapperScan(basePackages = "com.qingyunti.mapper")
public class HomeworkMSApplication {
    public static void main(String[] args) {
        SpringApplication.run(HomeworkMSApplication.class, args);
    }
}
