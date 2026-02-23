package com.qingyunti.mapper;

import com.qingyunti.entity.SysUserRole;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

@Mapper
public interface SysUserRoleMapper {
    
    // 插入用户角色关联
    int insert(SysUserRole userRole);
    
    // 根据用户ID查询角色ID列表
    List<Long> selectRoleIdsByUserId(Long userId);
    
    // 根据用户ID删除用户角色关联
    void deleteByUserId(Long userId);
    
}
