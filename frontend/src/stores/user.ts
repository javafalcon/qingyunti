import { defineStore } from 'pinia'
import axios from 'axios'

interface User {
  id: number
  username: string
  name: string
  email: string
  phone: string
  avatar: string
  status: number
  roles: string[]
}

export const useUserStore = defineStore('user', {
  state: () => ({
    user: null as User | null,
    token: localStorage.getItem('token') || null,
    loading: false,
    error: null as string | null
  }),
  
  getters: {
    isLoggedIn: (state) => !!state.token,
    currentUser: (state) => state.user
  },
  
  actions: {
    async login(username: string, password: string) {
      this.loading = true
      this.error = null
      
      try {
        const response = await axios.post('http://localhost:8081/api/auth/login', {
          username,
          password
        })
        
        if (response.data.code === 200) {
          // 存储用户信息
          this.user = response.data.data
          this.token = 'mock-token' // 实际项目中应该从响应中获取token
          localStorage.setItem('token', this.token)
          localStorage.setItem('user', JSON.stringify(this.user))
          return true
        } else {
          this.error = response.data.message
          return false
        }
      } catch (err: any) {
        this.error = err.response?.data?.message || '登录失败，请稍后重试'
        return false
      } finally {
        this.loading = false
      }
    },
    
    async register(userData: {
      username: string
      password: string
      name: string
      email: string
      phone?: string
      roleId: string
    }) {
      this.loading = true
      this.error = null
      
      try {
        const response = await axios.post('http://localhost:8081/api/auth/register', {
          ...userData,
          roleId: parseInt(userData.roleId)
        })
        
        if (response.data.code === 200) {
          return true
        } else {
          this.error = response.data.message
          return false
        }
      } catch (err: any) {
        this.error = err.response?.data?.message || '注册失败，请稍后重试'
        return false
      } finally {
        this.loading = false
      }
    },
    
    logout() {
      this.user = null
      this.token = null
      localStorage.removeItem('token')
      localStorage.removeItem('user')
    },
    
    loadUserFromStorage() {
      const storedUser = localStorage.getItem('user')
      if (storedUser) {
        this.user = JSON.parse(storedUser)
      }
    }
  }
})
