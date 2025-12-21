package com.ruoyi.framework.interceptor.impl;

import com.ruoyi.common.annotation.CreateTime;
import com.ruoyi.common.annotation.UpdateTime;

import org.apache.ibatis.mapping.MappedStatement;
import org.apache.ibatis.mapping.SqlCommandType;
import org.apache.ibatis.plugin.Interceptor;
import org.apache.ibatis.plugin.Intercepts;
import org.apache.ibatis.plugin.Invocation;
import org.apache.ibatis.plugin.Signature;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Component;
import org.apache.ibatis.executor.Executor;

import java.lang.reflect.Field;
import java.time.LocalDateTime;
import java.util.Date;
import java.util.Objects;
import java.util.concurrent.atomic.AtomicReference;

// 你自定义的注解类（需要创建这些注解）
import com.ruoyi.common.annotation.CreateTime;
import com.ruoyi.common.annotation.CreateBy;
import com.ruoyi.common.annotation.UpdateTime;
import com.ruoyi.common.annotation.UpdateBy;

import java.util.Objects;
import java.util.Properties;
import java.util.concurrent.atomic.AtomicReference;

/**
 * 自动添加创建更新时间和用户
 */
@Component
@Intercepts({@Signature(type = Executor.class, method = "update",
        args = {MappedStatement.class, Object.class})})
public class AutoInsertTimeAndUser implements Interceptor {
    @Override
    public Object intercept(Invocation invocation) throws Throwable {
        // 线程安全
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();

//        System.out.println("👤 认证信息: " + (authentication != null ? authentication.getName() : "未认证"));

        // 获取一个MappedStatement
        MappedStatement mappedStatement = (MappedStatement) invocation.getArgs()[0];
        // 获取 SQL 命令 UNKNOWN, INSERT, UPDATE, DELETE, SELECT, FLUSH
        SqlCommandType sqlCommandType = mappedStatement.getSqlCommandType();
        // 获取参数
        Object parameter = invocation.getArgs()[1];

//        System.out.println("📊 SQL命令类型: " + sqlCommandType);
//        System.out.println("📦 参数类型: " + (parameter != null ? parameter.getClass().getName() : "null"));


        if (parameter == null || parameter.getClass().getName().startsWith("java.")) {
            System.out.println("❌ 参数不符合条件，跳过处理");
            return invocation.proceed();
        }

        // 获取私有成员变量
        Field[] declaredFields = parameter.getClass().getDeclaredFields();

//        System.out.println("🔍 实体类字段数量: " + declaredFields.length);
        boolean hasCreateTimeAnnotation = false;

        for (Field field : declaredFields) {

//            System.out.println("📋 检查字段: " + field.getName() +
//                    " 类型: " + field.getType().getSimpleName());


            // 详细检查每个注解
            if (field.isAnnotationPresent(CreateTime.class)) {
                hasCreateTimeAnnotation = true;
                System.out.println("✅ 找到 @CreateTime 注解在字段: " + field.getName());
            }
            if (field.isAnnotationPresent(CreateBy.class)) {
                System.out.println("✅ 找到 @CreateBy 注解在字段: " + field.getName());
            }
            if (field.isAnnotationPresent(UpdateTime.class)) {
                System.out.println("✅ 找到 @UpdateTime 注解在字段: " + field.getName());
            }
            if (field.isAnnotationPresent(UpdateBy.class)) {
                System.out.println("✅ 找到 @UpdateBy 注解在字段: " + field.getName());
            }


            if (Objects.nonNull(field.getAnnotation(CreateTime.class))) {
                // 插入
                if (SqlCommandType.INSERT.equals(sqlCommandType)) {
                    System.out.println("🕒 设置CreateTime字段值");
                    field.setAccessible(true);
                    // 根据字段类型设置相应的时间值
                    if (field.getType().equals(LocalDateTime.class)) {
                        field.set(parameter, LocalDateTime.now());
                    } else if (field.getType().equals(Date.class)) {
                        field.set(parameter, new Date());
                    }
                }
            }
            if (Objects.nonNull(field.getAnnotation(CreateBy.class))) {
                // 插入
                if (SqlCommandType.INSERT.equals(sqlCommandType)) {
                    field.setAccessible(true);
                    field.set(parameter, authentication.getName());
                }
            }
            if (Objects.nonNull(field.getAnnotation(UpdateTime.class))) {
                // 修改
                if (SqlCommandType.UPDATE.equals(sqlCommandType) || SqlCommandType.INSERT.equals(sqlCommandType)) {
                    field.setAccessible(true);
                    // 根据字段类型设置相应的时间值
                    if (field.getType().equals(LocalDateTime.class)) {
                        field.set(parameter, LocalDateTime.now());
                    } else if (field.getType().equals(Date.class)) {
                        field.set(parameter, new Date());
                    }
                }
            }
            if (Objects.nonNull(field.getAnnotation(UpdateBy.class))) {
                // 修改
                if (SqlCommandType.UPDATE.equals(sqlCommandType) || SqlCommandType.INSERT.equals(sqlCommandType)) {
                    field.setAccessible(true);
                    field.set(parameter, authentication.getName());
                }
            }
        }

        //获取方法参数
        Object[] args = invocation.getArgs();
        //获取方法名
        invocation.getMethod();
        //获取代理对象
        invocation.getTarget();

        if (!hasCreateTimeAnnotation) {
            System.out.println("⚠️  警告：未找到任何带有@CreateTime注解的字段");
        }

        return invocation.proceed();
    }

    /**
     * 生成MyBatis拦截器代理对象
     */
    @Override
    public Object plugin(Object target) {
        return Interceptor.super.plugin(target);
    }

    /**
     * 设置插件属性
     * 项目启动的时候数据就会被加载
     */
    @Override
    public void setProperties(Properties properties) {
        Interceptor.super.setProperties(properties);
    }
}