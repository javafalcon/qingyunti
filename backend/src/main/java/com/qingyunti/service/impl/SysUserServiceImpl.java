package com.qingyunti.service.impl;

import com.qingyunti.entity.SysUser;
import com.qingyunti.entity.SysUserRole;
import com.qingyunti.mapper.SysUserMapper;
import com.qingyunti.mapper.SysUserRoleMapper;
import com.qingyunti.service.SysUserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@Service
public class SysUserServiceImpl implements SysUserService {
    
    @Autowired
    private SysUserMapper userMapper;
    
    @Autowired
    private SysUserRoleMapper userRoleMapper;
    
    @Autowired
    private PasswordEncoder passwordEncoder;
    
    @Override
    public boolean register(SysUser user, Long roleId) {
        // 检查用户名是否已存在
        if (findByUsername(user.getUsername()) != null) {
            return false;
        }
        
        // 检查邮箱是否已存在
        if (findByEmail(user.getEmail()) != null) {
            return false;
        }
        
        // 加密密码
        user.setPassword(passwordEncoder.encode(user.getPassword()));
        user.setStatus(1); // 默认启用
        user.setCreatedAt(LocalDateTime.now());
        user.setUpdatedAt(LocalDateTime.now());
        
        // 保存用户
        int result = userMapper.insert(user);
        
        // 为新用户分配角色
        if (result > 0) {
            SysUserRole userRole = new SysUserRole();
            userRole.setUserId(user.getId());
            userRole.setRoleId(roleId != null ? roleId : 4L); // 默认为学生角色
            userRole.setCreatedAt(LocalDateTime.now());
            userRoleMapper.insert(userRole);
        }
        
        return result > 0;
    }
    
    @Override
    public SysUser login(String username, String password) {
        // 根据用户名查询用户
        SysUser user = findByUsername(username);
        
        // 检查用户是否存在且状态正常
        if (user == null || user.getStatus() != 1) {
            return null;
        }
        
        // 验证密码
        if (!passwordEncoder.matches(password, user.getPassword())) {
            return null;
        }
        
        // 更新最后登录时间
        user.setLastLoginAt(LocalDateTime.now());
        userMapper.updateById(user);
        
        return user;
    }
    
    @Override
    public SysUser findByUsername(String username) {
        return userMapper.selectByUsername(username);
    }
    
    @Override
    public SysUser findByEmail(String email) {
        return userMapper.selectByEmail(email);
    }
    
    @Override
    public SysUser findById(Long id) {
        return userMapper.selectById(id);
    }
    
    @Override
    public boolean updateUser(SysUser user) {
        user.setUpdatedAt(LocalDateTime.now());
        int result = userMapper.updateById(user);
        return result > 0;
    }
    
    @Override
    public boolean updatePassword(Long userId, String oldPassword, String newPassword) {
        SysUser user = userMapper.selectById(userId);
        
        // 验证旧密码
        if (!passwordEncoder.matches(oldPassword, user.getPassword())) {
            return false;
        }
        
        // 更新密码
        user.setPassword(passwordEncoder.encode(newPassword));
        user.setUpdatedAt(LocalDateTime.now());
        int result = userMapper.updateById(user);
        return result > 0;
    }
    
    @Override
    public boolean resetPassword(String email) {
        SysUser user = findByEmail(email);
        if (user == null) {
            return false;
        }
        
        // 生成默认密码（这里简单使用邮箱前缀）
        String defaultPassword = email.split("@")[0] + "123";
        user.setPassword(passwordEncoder.encode(defaultPassword));
        user.setUpdatedAt(LocalDateTime.now());
        
        int result = userMapper.updateById(user);
        // TODO: 发送邮件通知用户新密码
        return result > 0;
    }
    
    @Override
    public boolean updateStatus(Long userId, Integer status) {
        SysUser user = new SysUser();
        user.setId(userId);
        user.setStatus(status);
        user.setUpdatedAt(LocalDateTime.now());
        int result = userMapper.updateById(user);
        return result > 0;
    }
    
    @Override
    public List<String> getUserRoles(Long userId) {
        // TODO: 实现获取用户角色的逻辑
        // 这里暂时返回空列表，后续需要从数据库查询
        return new ArrayList<>();
    }
    
}
