package com.qingyunti.service;

import com.qingyunti.entity.SysUser;

import java.util.List;

public interface SysUserService {
    
    // 用户注册
    boolean register(SysUser user, Long roleId);
    
    // 用户登录
    SysUser login(String username, String password);
    
    // 根据用户名查询用户
    SysUser findByUsername(String username);
    
    // 根据邮箱查询用户
    SysUser findByEmail(String email);
    
    // 根据ID查询用户
    SysUser findById(Long id);
    
    // 更新用户信息
    boolean updateUser(SysUser user);
    
    // 更新用户密码
    boolean updatePassword(Long userId, String oldPassword, String newPassword);
    
    // 重置用户密码
    boolean resetPassword(String email);
    
    // 启用/禁用用户
    boolean updateStatus(Long userId, Integer status);
    
    // 获取用户角色列表
    List<String> getUserRoles(Long userId);
    
}
