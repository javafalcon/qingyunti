package com.qingyunti.mapper;

import com.qingyunti.entity.SysUser;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface SysUserMapper {
    
    // 插入用户
    int insert(SysUser user);
    
    // 根据ID查询用户
    SysUser selectById(Long id);
    
    // 根据用户名查询用户
    SysUser selectByUsername(String username);
    
    // 根据邮箱查询用户
    SysUser selectByEmail(String email);
    
    // 更新用户
    int updateById(SysUser user);
    
}
