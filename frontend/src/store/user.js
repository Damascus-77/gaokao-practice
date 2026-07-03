import { defineStore } from 'pinia'
import { ref } from 'vue'

export const useUserStore = defineStore('user', () => {
  const user = ref(JSON.parse(localStorage.getItem('user') || 'null'))

  function setUser(u) {
    user.value = u
    localStorage.setItem('user', JSON.stringify(u))
  }

  function logout() {
    user.value = null
    localStorage.removeItem('user')
  }

  function isAdmin() {
    return user.value?.id === 1 || user.value?.username === 'admin'
  }

  return { user, setUser, logout, isAdmin }
})
