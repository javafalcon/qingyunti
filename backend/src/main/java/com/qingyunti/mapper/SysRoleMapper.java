package com.qingyunti.mapper;

import com.qingyunti.entity.SysRole;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface SysRoleMapper {
    
    // 根据角色编码查询角色
    SysRole selectByCode(String code);
    
    // 根据ID查询角色
    SysRole selectById(Long id);
    
}
