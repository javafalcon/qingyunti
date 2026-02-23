package com.qingyunti.controller;

import com.qingyunti.entity.SysUser;
import com.qingyunti.service.SysUserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/auth")
public class AuthController {
    
    @Autowired
    private SysUserService userService;
    
    // 用户注册
    @PostMapping("/register")
    public ResponseEntity<Map<String, Object>> register(@RequestBody Map<String, Object> registerData) {
        Map<String, Object> response = new HashMap<>();
        
        try {
            // 构建用户对象
            SysUser user = new SysUser();
            user.setUsername((String) registerData.get("username"));
            user.setPassword((String) registerData.get("password"));
            user.setName((String) registerData.get("name"));
            user.setEmail((String) registerData.get("email"));
            user.setPhone((String) registerData.get("phone"));
            
            // 获取角色ID
            Long roleId = null;
            if (registerData.get("roleId") != null) {
                if (registerData.get("roleId") instanceof Integer) {
                    roleId = ((Integer) registerData.get("roleId")).longValue();
                } else if (registerData.get("roleId") instanceof Long) {
                    roleId = (Long) registerData.get("roleId");
                }
            }
            
            boolean success = userService.register(user, roleId);
            
            if (success) {
                response.put("code", 200);
                response.put("message", "注册成功");
                return ResponseEntity.ok(response);
            } else {
                response.put("code", 400);
                response.put("message", "注册失败，用户名或邮箱已存在");
                return ResponseEntity.badRequest().body(response);
            }
        } catch (Exception e) {
            response.put("code", 500);
            response.put("message", "注册失败，服务器内部错误");
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }
    
    // 用户登录
    @PostMapping("/login")
    public ResponseEntity<Map<String, Object>> login(@RequestBody Map<String, String> loginData) {
        Map<String, Object> response = new HashMap<>();
        
        try {
            String username = loginData.get("username");
            String password = loginData.get("password");
            
            if (username == null || password == null) {
                response.put("code", 400);
                response.put("message", "用户名和密码不能为空");
                return ResponseEntity.badRequest().body(response);
            }
            
            SysUser user = userService.login(username, password);
            
            if (user != null) {
                response.put("code", 200);
                response.put("message", "登录成功");
                
                Map<String, Object> userInfo = new HashMap<>();
                userInfo.put("id", user.getId());
                userInfo.put("username", user.getUsername());
                userInfo.put("name", user.getName());
                userInfo.put("email", user.getEmail());
                userInfo.put("phone", user.getPhone());
                userInfo.put("avatar", user.getAvatar());
                userInfo.put("roles", userService.getUserRoles(user.getId()));
                
                response.put("data", userInfo);
                return ResponseEntity.ok(response);
            } else {
                response.put("code", 401);
                response.put("message", "登录失败，用户名或密码错误");
                return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(response);
            }
        } catch (Exception e) {
            response.put("code", 500);
            response.put("message", "登录失败，服务器内部错误");
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }
    
    // 密码重置
    @PostMapping("/reset-password")
    public ResponseEntity<Map<String, Object>> resetPassword(@RequestBody Map<String, String> resetData) {
        Map<String, Object> response = new HashMap<>();
        
        try {
            String email = resetData.get("email");
            
            if (email == null) {
                response.put("code", 400);
                response.put("message", "邮箱不能为空");
                return ResponseEntity.badRequest().body(response);
            }
            
            boolean success = userService.resetPassword(email);
            
            if (success) {
                response.put("code", 200);
                response.put("message", "密码重置成功，新密码已发送到您的邮箱");
                return ResponseEntity.ok(response);
            } else {
                response.put("code", 400);
                response.put("message", "密码重置失败，邮箱不存在");
                return ResponseEntity.badRequest().body(response);
            }
        } catch (Exception e) {
            response.put("code", 500);
            response.put("message", "密码重置失败，服务器内部错误");
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }
    
    // 获取当前用户信息
    @GetMapping("/user-info")
    public ResponseEntity<Map<String, Object>> getUserInfo(@RequestParam Long userId) {
        Map<String, Object> response = new HashMap<>();
        
        try {
            SysUser user = userService.findById(userId);
            
            if (user != null) {
                response.put("code", 200);
                response.put("message", "获取成功");
                
                Map<String, Object> userInfo = new HashMap<>();
                userInfo.put("id", user.getId());
                userInfo.put("username", user.getUsername());
                userInfo.put("name", user.getName());
                userInfo.put("email", user.getEmail());
                userInfo.put("phone", user.getPhone());
                userInfo.put("avatar", user.getAvatar());
                userInfo.put("roles", userService.getUserRoles(user.getId()));
                
                response.put("data", userInfo);
                return ResponseEntity.ok(response);
            } else {
                response.put("code", 404);
                response.put("message", "用户不存在");
                return ResponseEntity.status(HttpStatus.NOT_FOUND).body(response);
            }
        } catch (Exception e) {
            response.put("code", 500);
            response.put("message", "获取失败，服务器内部错误");
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }
    
    // 更新用户信息
    @PutMapping("/update-user")
    public ResponseEntity<Map<String, Object>> updateUser(@RequestBody SysUser user) {
        Map<String, Object> response = new HashMap<>();
        
        try {
            boolean success = userService.updateUser(user);
            
            if (success) {
                response.put("code", 200);
                response.put("message", "更新成功");
                return ResponseEntity.ok(response);
            } else {
                response.put("code", 400);
                response.put("message", "更新失败");
                return ResponseEntity.badRequest().body(response);
            }
        } catch (Exception e) {
            response.put("code", 500);
            response.put("message", "更新失败，服务器内部错误");
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }
    
    // 更新密码
    @PutMapping("/update-password")
    public ResponseEntity<Map<String, Object>> updatePassword(@RequestBody Map<String, Object> passwordData) {
        Map<String, Object> response = new HashMap<>();
        
        try {
            Long userId = (Long) passwordData.get("userId");
            String oldPassword = (String) passwordData.get("oldPassword");
            String newPassword = (String) passwordData.get("newPassword");
            
            if (userId == null || oldPassword == null || newPassword == null) {
                response.put("code", 400);
                response.put("message", "参数不能为空");
                return ResponseEntity.badRequest().body(response);
            }
            
            boolean success = userService.updatePassword(userId, oldPassword, newPassword);
            
            if (success) {
                response.put("code", 200);
                response.put("message", "密码更新成功");
                return ResponseEntity.ok(response);
            } else {
                response.put("code", 400);
                response.put("message", "密码更新失败，旧密码错误");
                return ResponseEntity.badRequest().body(response);
            }
        } catch (Exception e) {
            response.put("code", 500);
            response.put("message", "密码更新失败，服务器内部错误");
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(response);
        }
    }
    
}
