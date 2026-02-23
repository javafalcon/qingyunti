-- 在线作业管理系统数据库创建脚本
-- 版本: 1.0
-- 日期: 2026-02-23

-- 创建数据库
CREATE DATABASE IF NOT EXISTS `homeworkms` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- 使用数据库
USE `homeworkms`;

-- ----------------------------
-- 用户相关表
-- ----------------------------

-- 创建角色表
CREATE TABLE IF NOT EXISTS `sys_role` (
  `id` BIGINT(20) NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `code` VARCHAR(20) NOT NULL COMMENT '角色编码',
  `name` VARCHAR(50) NOT NULL COMMENT '角色名称',
  `description` VARCHAR(255) DEFAULT NULL COMMENT '角色描述',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_code` (`code`),
  UNIQUE KEY `uk_name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='角色表';

-- 创建用户表
CREATE TABLE IF NOT EXISTS `sys_user` (
  `id` BIGINT(20) NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username` VARCHAR(50) NOT NULL COMMENT '用户名',
  `password` VARCHAR(100) NOT NULL COMMENT '密码（BCrypt加密）',
  `name` VARCHAR(50) NOT NULL COMMENT '真实姓名',
  `email` VARCHAR(100) NOT NULL COMMENT '邮箱',
  `phone` VARCHAR(20) DEFAULT NULL COMMENT '手机号码',
  `avatar` VARCHAR(255) DEFAULT NULL COMMENT '头像路径',
  `status` TINYINT(1) DEFAULT '1' COMMENT '状态（0:禁用, 1:启用）',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `last_login_at` DATETIME DEFAULT NULL COMMENT '最后登录时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_username` (`username`),
  UNIQUE KEY `uk_email` (`email`),
  INDEX `idx_name` (`name`),
  INDEX `idx_phone` (`phone`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- 创建用户角色关联表
CREATE TABLE IF NOT EXISTS `sys_user_role` (
  `id` BIGINT(20) NOT NULL AUTO_INCREMENT COMMENT '关联ID',
  `user_id` BIGINT(20) NOT NULL COMMENT '用户ID',
  `role_id` BIGINT(20) NOT NULL COMMENT '角色ID',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  INDEX `idx_user_role` (`user_id`, `role_id`),
  INDEX `idx_user` (`user_id`),
  INDEX `idx_role` (`role_id`),
  CONSTRAINT `fk_user_role_user` FOREIGN KEY (`user_id`) REFERENCES `sys_user` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_user_role_role` FOREIGN KEY (`role_id`) REFERENCES `sys_role` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户角色关联表';

-- ----------------------------
-- 教育相关表
-- ----------------------------

-- 创建班级表
CREATE TABLE IF NOT EXISTS `edu_class` (
  `id` BIGINT(20) NOT NULL AUTO_INCREMENT COMMENT '班级ID',
  `name` VARCHAR(50) NOT NULL COMMENT '班级名称',
  `grade` VARCHAR(20) DEFAULT NULL COMMENT '年级',
  `description` VARCHAR(255) DEFAULT NULL COMMENT '班级描述',
  `created_by` BIGINT(20) NOT NULL COMMENT '创建人ID',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  INDEX `idx_name` (`name`),
  INDEX `idx_created_by` (`created_by`),
  CONSTRAINT `fk_class_created_by` FOREIGN KEY (`created_by`) REFERENCES `sys_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='班级表';

-- 创建课程表
CREATE TABLE IF NOT EXISTS `edu_course` (
  `id` BIGINT(20) NOT NULL AUTO_INCREMENT COMMENT '课程ID',
  `name` VARCHAR(100) NOT NULL COMMENT '课程名称',
  `code` VARCHAR(50) NOT NULL COMMENT '课程编码',
  `description` TEXT DEFAULT NULL COMMENT '课程描述',
  `teacher_id` BIGINT(20) NOT NULL COMMENT '教师ID',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_code` (`code`),
  INDEX `idx_name` (`name`),
  INDEX `idx_teacher` (`teacher_id`),
  CONSTRAINT `fk_course_teacher` FOREIGN KEY (`teacher_id`) REFERENCES `sys_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='课程表';

-- 创建班级学生关联表
CREATE TABLE IF NOT EXISTS `edu_class_student` (
  `id` BIGINT(20) NOT NULL AUTO_INCREMENT COMMENT '关联ID',
  `class_id` BIGINT(20) NOT NULL COMMENT '班级ID',
  `student_id` BIGINT(20) NOT NULL COMMENT '学生ID',
  `join_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '加入时间',
  PRIMARY KEY (`id`),
  INDEX `idx_class_student` (`class_id`, `student_id`),
  INDEX `idx_class` (`class_id`),
  INDEX `idx_student` (`student_id`),
  CONSTRAINT `fk_class_student_class` FOREIGN KEY (`class_id`) REFERENCES `edu_class` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_class_student_student` FOREIGN KEY (`student_id`) REFERENCES `sys_user` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='班级学生关联表';

-- 创建课程班级关联表
CREATE TABLE IF NOT EXISTS `edu_course_class` (
  `id` BIGINT(20) NOT NULL AUTO_INCREMENT COMMENT '关联ID',
  `course_id` BIGINT(20) NOT NULL COMMENT '课程ID',
  `class_id` BIGINT(20) NOT NULL COMMENT '班级ID',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  INDEX `idx_course_class` (`course_id`, `class_id`),
  INDEX `idx_course` (`course_id`),
  INDEX `idx_class_course` (`class_id`),
  CONSTRAINT `fk_course_class_course` FOREIGN KEY (`course_id`) REFERENCES `edu_course` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_course_class_class` FOREIGN KEY (`class_id`) REFERENCES `edu_class` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='课程班级关联表';

-- ----------------------------
-- 作业相关表
-- ----------------------------

-- 创建作业表
CREATE TABLE IF NOT EXISTS `hw_assignment` (
  `id` BIGINT(20) NOT NULL AUTO_INCREMENT COMMENT '作业ID',
  `title` VARCHAR(100) NOT NULL COMMENT '作业标题',
  `description` TEXT DEFAULT NULL COMMENT '作业描述（富文本）',
  `type` TINYINT(1) NOT NULL COMMENT '作业类型（1:文档类, 2:编程类, 3:测试类）',
  `course_id` BIGINT(20) NOT NULL COMMENT '课程ID',
  `class_id` BIGINT(20) NOT NULL COMMENT '班级ID',
  `teacher_id` BIGINT(20) NOT NULL COMMENT '教师ID',
  `weight` DECIMAL(5,2) DEFAULT '1.0' COMMENT '作业权重',
  `max_score` DECIMAL(5,2) DEFAULT '100.0' COMMENT '满分分值',
  `start_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '开始时间',
  `due_time` DATETIME NOT NULL COMMENT '截止时间',
  `allow_late_submission` TINYINT(1) DEFAULT '0' COMMENT '是否允许迟交（0:否, 1:是）',
  `enable_peer_review` TINYINT(1) DEFAULT '0' COMMENT '是否启用互评（0:否, 1:是）',
  `peer_review_weight` DECIMAL(5,2) DEFAULT '0.0' COMMENT '互评分值占比',
  `status` TINYINT(1) DEFAULT '1' COMMENT '状态（1:发布中, 2:已截止, 3:已归档）',
  `version` INT(10) DEFAULT '1' COMMENT '版本号',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  INDEX `idx_course` (`course_id`),
  INDEX `idx_class` (`class_id`),
  INDEX `idx_teacher` (`teacher_id`),
  INDEX `idx_due_time` (`due_time`),
  INDEX `idx_course_class` (`course_id`, `class_id`),
  CONSTRAINT `fk_assignment_course` FOREIGN KEY (`course_id`) REFERENCES `edu_course` (`id`),
  CONSTRAINT `fk_assignment_class` FOREIGN KEY (`class_id`) REFERENCES `edu_class` (`id`),
  CONSTRAINT `fk_assignment_teacher` FOREIGN KEY (`teacher_id`) REFERENCES `sys_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='作业表';

-- 创建作业提交表
CREATE TABLE IF NOT EXISTS `hw_submission` (
  `id` BIGINT(20) NOT NULL AUTO_INCREMENT COMMENT '提交ID',
  `assignment_id` BIGINT(20) NOT NULL COMMENT '作业ID',
  `student_id` BIGINT(20) NOT NULL COMMENT '学生ID',
  `content` TEXT DEFAULT NULL COMMENT '提交内容（在线编辑内容）',
  `submission_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '提交时间',
  `is_late` TINYINT(1) DEFAULT '0' COMMENT '是否迟交（0:否, 1:是）',
  `status` TINYINT(1) DEFAULT '1' COMMENT '状态（1:已提交, 2:已批改, 3:已互评）',
  `version` INT(10) DEFAULT '1' COMMENT '版本号',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  INDEX `idx_assignment` (`assignment_id`),
  INDEX `idx_student` (`student_id`),
  INDEX `idx_submission_time` (`submission_time`),
  INDEX `idx_assignment_student` (`assignment_id`, `student_id`),
  CONSTRAINT `fk_submission_assignment` FOREIGN KEY (`assignment_id`) REFERENCES `hw_assignment` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_submission_student` FOREIGN KEY (`student_id`) REFERENCES `sys_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='作业提交表';

-- 创建作业附件表
CREATE TABLE IF NOT EXISTS `hw_attachment` (
  `id` BIGINT(20) NOT NULL AUTO_INCREMENT COMMENT '附件ID',
  `assignment_id` BIGINT(20) DEFAULT NULL COMMENT '作业ID（关联作业发布的附件）',
  `submission_id` BIGINT(20) DEFAULT NULL COMMENT '提交ID（关联学生提交的附件）',
  `file_name` VARCHAR(255) NOT NULL COMMENT '文件名',
  `file_path` VARCHAR(255) NOT NULL COMMENT '文件存储路径',
  `file_size` BIGINT(20) NOT NULL COMMENT '文件大小（字节）',
  `file_type` VARCHAR(50) DEFAULT NULL COMMENT '文件类型',
  `uploader_id` BIGINT(20) NOT NULL COMMENT '上传人ID',
  `upload_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '上传时间',
  PRIMARY KEY (`id`),
  INDEX `idx_assignment` (`assignment_id`),
  INDEX `idx_submission` (`submission_id`),
  INDEX `idx_uploader` (`uploader_id`),
  CONSTRAINT `fk_attachment_assignment` FOREIGN KEY (`assignment_id`) REFERENCES `hw_assignment` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_attachment_submission` FOREIGN KEY (`submission_id`) REFERENCES `hw_submission` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_attachment_uploader` FOREIGN KEY (`uploader_id`) REFERENCES `sys_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='作业附件表';

-- 创建成绩表
CREATE TABLE IF NOT EXISTS `hw_grade` (
  `id` BIGINT(20) NOT NULL AUTO_INCREMENT COMMENT '成绩ID',
  `submission_id` BIGINT(20) NOT NULL COMMENT '提交ID',
  `assignment_id` BIGINT(20) NOT NULL COMMENT '作业ID',
  `student_id` BIGINT(20) NOT NULL COMMENT '学生ID',
  `teacher_id` BIGINT(20) NOT NULL COMMENT '批改教师ID',
  `score` DECIMAL(5,2) DEFAULT NULL COMMENT '教师评分',
  `peer_score` DECIMAL(5,2) DEFAULT NULL COMMENT '互评评分',
  `final_score` DECIMAL(5,2) DEFAULT NULL COMMENT '最终评分',
  `comment` TEXT DEFAULT NULL COMMENT '教师评语',
  `reviewed_by` BIGINT(20) DEFAULT NULL COMMENT '互评人ID',
  `review_comment` TEXT DEFAULT NULL COMMENT '互评评语',
  `graded_at` DATETIME DEFAULT NULL COMMENT '批改时间',
  `reviewed_at` DATETIME DEFAULT NULL COMMENT '互评时间',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_submission` (`submission_id`),
  INDEX `idx_assignment` (`assignment_id`),
  INDEX `idx_student` (`student_id`),
  INDEX `idx_score` (`score`),
  INDEX `idx_assignment_student` (`assignment_id`, `student_id`),
  CONSTRAINT `fk_grade_submission` FOREIGN KEY (`submission_id`) REFERENCES `hw_submission` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_grade_assignment` FOREIGN KEY (`assignment_id`) REFERENCES `hw_assignment` (`id`),
  CONSTRAINT `fk_grade_student` FOREIGN KEY (`student_id`) REFERENCES `sys_user` (`id`),
  CONSTRAINT `fk_grade_teacher` FOREIGN KEY (`teacher_id`) REFERENCES `sys_user` (`id`),
  CONSTRAINT `fk_grade_reviewer` FOREIGN KEY (`reviewed_by`) REFERENCES `sys_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='成绩表';

-- ----------------------------
-- 系统相关表
-- ----------------------------

-- 创建通知表
CREATE TABLE IF NOT EXISTS `sys_notification` (
  `id` BIGINT(20) NOT NULL AUTO_INCREMENT COMMENT '通知ID',
  `title` VARCHAR(100) NOT NULL COMMENT '通知标题',
  `content` TEXT NOT NULL COMMENT '通知内容',
  `type` TINYINT(1) NOT NULL COMMENT '通知类型（1:作业发布, 2:截止提醒, 3:成绩发布, 4:系统公告）',
  `sender_id` BIGINT(20) DEFAULT NULL COMMENT '发送人ID',
  `receiver_id` BIGINT(20) NOT NULL COMMENT '接收人ID',
  `is_read` TINYINT(1) DEFAULT '0' COMMENT '是否已读（0:未读, 1:已读）',
  `send_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '发送时间',
  `read_time` DATETIME DEFAULT NULL COMMENT '阅读时间',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  INDEX `idx_receiver` (`receiver_id`),
  INDEX `idx_is_read` (`is_read`),
  INDEX `idx_send_time` (`send_time`),
  CONSTRAINT `fk_notification_sender` FOREIGN KEY (`sender_id`) REFERENCES `sys_user` (`id`),
  CONSTRAINT `fk_notification_receiver` FOREIGN KEY (`receiver_id`) REFERENCES `sys_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='通知表';

-- 创建操作日志表
CREATE TABLE IF NOT EXISTS `sys_log` (
  `id` BIGINT(20) NOT NULL AUTO_INCREMENT COMMENT '日志ID',
  `user_id` BIGINT(20) DEFAULT NULL COMMENT '操作用户ID',
  `username` VARCHAR(50) DEFAULT NULL COMMENT '操作用户名',
  `action` VARCHAR(100) NOT NULL COMMENT '操作类型',
  `module` VARCHAR(50) NOT NULL COMMENT '操作模块',
  `content` TEXT DEFAULT NULL COMMENT '操作内容',
  `ip_address` VARCHAR(50) DEFAULT NULL COMMENT 'IP地址',
  `user_agent` VARCHAR(255) DEFAULT NULL COMMENT '用户代理',
  `status` TINYINT(1) DEFAULT '1' COMMENT '操作状态（1:成功, 0:失败）',
  `error_message` TEXT DEFAULT NULL COMMENT '错误信息',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '操作时间',
  PRIMARY KEY (`id`),
  INDEX `idx_user` (`user_id`),
  INDEX `idx_module` (`module`),
  INDEX `idx_created_at` (`created_at`),
  CONSTRAINT `fk_log_user` FOREIGN KEY (`user_id`) REFERENCES `sys_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='操作日志表';

-- ----------------------------
-- 初始化数据
-- ----------------------------

-- 插入默认角色
INSERT INTO `sys_role` (`code`, `name`, `description`) VALUES
('ADMIN', '管理员', '系统管理员，拥有所有权限'),
('TEACHER', '教师', '任课教师，负责课程和作业管理'),
('ASSISTANT', '助教', '协助教师批改作业和管理'),
('STUDENT', '学生', '学生用户，提交作业和查看成绩')
ON DUPLICATE KEY UPDATE `name` = VALUES(`name`), `description` = VALUES(`description`);

-- 插入默认管理员用户（密码：admin123）
INSERT INTO `sys_user` (`username`, `password`, `name`, `email`, `status`) VALUES
('admin', '$2a$10$eWjH1V6e5y0GJ3x5y0GJ3e5y0GJ3x5y0GJ3x5y0GJ3e5y0GJ3x5', '系统管理员', 'admin@example.com', 1)
ON DUPLICATE KEY UPDATE `name` = VALUES(`name`), `email` = VALUES(`email`), `status` = VALUES(`status`);

-- 为管理员分配角色
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES
((SELECT `id` FROM `sys_user` WHERE `username` = 'admin'), (SELECT `id` FROM `sys_role` WHERE `code` = 'ADMIN'))
ON DUPLICATE KEY UPDATE `user_id` = VALUES(`user_id`), `role_id` = VALUES(`role_id`);

-- 提交事务
COMMIT;