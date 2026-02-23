<template>
  <div class="home-container">
    <el-container>
      <el-header>
        <div class="header-content">
          <h1>在线作业管理系统</h1>
          <div class="user-info">
            <el-dropdown>
              <span class="user-dropdown">
                {{ userStore.user?.name }} <el-icon class="el-icon--right"><arrow-down /></el-icon>
              </span>
              <template #dropdown>
                <el-dropdown-menu>
                  <el-dropdown-item>个人中心</el-dropdown-item>
                  <el-dropdown-item @click="handleLogout">退出登录</el-dropdown-item>
                </el-dropdown-menu>
              </template>
            </el-dropdown>
          </div>
        </div>
      </el-header>
      <el-main>
        <el-card>
          <template #header>
            <div class="card-header">
              <span>用户信息</span>
            </div>
          </template>
          <div class="user-profile">
            <el-avatar :size="80" :src="userStore.user?.avatar || ''" :alt="userStore.user?.name">
              {{ userStore.user?.name?.charAt(0) || '用' }}
            </el-avatar>
            <el-descriptions :column="1" class="user-details">
              <el-descriptions-item label="用户名">{{ userStore.user?.username }}</el-descriptions-item>
              <el-descriptions-item label="姓名">{{ userStore.user?.name }}</el-descriptions-item>
              <el-descriptions-item label="邮箱">{{ userStore.user?.email }}</el-descriptions-item>
              <el-descriptions-item label="手机号">{{ userStore.user?.phone }}</el-descriptions-item>
              <el-descriptions-item label="状态">
                <el-tag :type="userStore.user?.status === 1 ? 'success' : 'danger'">
                  {{ userStore.user?.status === 1 ? '启用' : '禁用' }}
                </el-tag>
              </el-descriptions-item>
              <el-descriptions-item label="角色">
                <el-tag v-for="(role, index) in userStore.user?.roles" :key="index" type="info" style="margin-right: 8px;">
                  {{ role }}
                </el-tag>
                <el-tag v-if="!userStore.user?.roles || userStore.user.roles.length === 0" type="warning">
                  无角色
                </el-tag>
              </el-descriptions-item>
            </el-descriptions>
          </div>
        </el-card>
        
        <el-card class="mt-4">
          <template #header>
            <div class="card-header">
              <span>系统功能</span>
            </div>
          </template>
          <div class="system-features">
            <el-grid :column="3">
              <el-grid-item>
                <el-card class="feature-card">
                  <el-icon class="feature-icon"><document /></el-icon>
                  <h3>作业管理</h3>
                  <p>查看和提交作业</p>
                </el-card>
              </el-grid-item>
              <el-grid-item>
                <el-card class="feature-card">
                  <el-icon class="feature-icon"><data-analysis /></el-icon>
                  <h3>成绩查询</h3>
                  <p>查看个人成绩</p>
                </el-card>
              </el-grid-item>
              <el-grid-item>
                <el-card class="feature-card">
                  <el-icon class="feature-icon"><user /></el-icon>
                  <h3>个人设置</h3>
                  <p>修改个人信息</p>
                </el-card>
              </el-grid-item>
            </el-grid>
          </div>
        </el-card>
      </el-main>
    </el-container>
  </div>
</template>

<script setup lang="ts">
import { useRouter } from 'vue-router'
import { useUserStore } from '../stores/user'
import { ArrowDown, Document, DataAnalysis, User } from '@element-plus/icons-vue'

const router = useRouter()
const userStore = useUserStore()

// 退出登录
const handleLogout = () => {
  userStore.logout()
  router.push('/login')
}
</script>

<style scoped>
.home-container {
  height: 100vh;
  display: flex;
  flex-direction: column;
}

.header-content {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 0 20px;
}

.header-content h1 {
  margin: 0;
  font-size: 20px;
  color: #303133;
}

.user-info {
  display: flex;
  align-items: center;
}

.user-dropdown {
  cursor: pointer;
  display: flex;
  align-items: center;
}

.user-profile {
  display: flex;
  align-items: flex-start;
  gap: 20px;
}

.user-details {
  flex: 1;
}

.card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.system-features {
  margin-top: 20px;
}

.feature-card {
  text-align: center;
  padding: 20px;
  transition: transform 0.3s ease;
}

.feature-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
}

.feature-icon {
  font-size: 48px;
  margin-bottom: 16px;
  color: #409eff;
}

.feature-card h3 {
  margin: 0 0 8px 0;
  font-size: 16px;
}

.feature-card p {
  margin: 0;
  color: #909399;
  font-size: 14px;
}

.mt-4 {
  margin-top: 20px;
}

.el-header {
  background-color: #ffffff;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.el-main {
  flex: 1;
  overflow-y: auto;
  padding: 20px;
  background-color: #f5f7fa;
}
</style>
