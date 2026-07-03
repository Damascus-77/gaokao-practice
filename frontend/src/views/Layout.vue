<template>
  <el-container class="layout">
    <el-aside width="240px" class="sidebar">
      <div class="sidebar-brand">
        <div class="brand-icon"><el-icon :size="24"><School /></el-icon></div>
        <div class="brand-text">
          <div class="brand-name">Amazing Teaching</div>
          <div class="brand-sub">高考真题平台</div>
        </div>
      </div>
      <el-menu :default-active="activeMenu" router class="sidebar-menu">
        <el-menu-item index="/dashboard"><el-icon><HomeFilled /></el-icon><span>首页</span></el-menu-item>
        <el-menu-item index="/practice/config"><el-icon><EditPen /></el-icon><span>刷小题</span></el-menu-item>
        <el-menu-item index="/papers"><el-icon><Document /></el-icon><span>套卷浏览</span></el-menu-item>
        <el-menu-item index="/errors"><el-icon><WarningFilled /></el-icon><span>错题本</span></el-menu-item>
        <el-menu-item index="/bookmarks"><el-icon><StarFilled /></el-icon><span>收藏夹</span></el-menu-item>
        <el-menu-item index="/statistics"><el-icon><DataAnalysis /></el-icon><span>学习统计</span></el-menu-item>
        <el-menu-item index="/ai-chat"><el-icon><ChatDotRound /></el-icon><span>AI答疑</span></el-menu-item>
        <el-menu-item index="/ai-recommend"><el-icon><MagicStick /></el-icon><span>AI推荐</span></el-menu-item>

        <template v-if="userStore.isAdmin()">
          <div class="menu-divider"><span>系统管理</span></div>
          <el-menu-item index="/admin/subjects"><el-icon><Folder /></el-icon><span>科目管理</span></el-menu-item>
          <el-menu-item index="/admin/knowledge"><el-icon><Collection /></el-icon><span>知识点管理</span></el-menu-item>
          <el-menu-item index="/admin/questions"><el-icon><Tickets /></el-icon><span>题目管理</span></el-menu-item>
          <el-menu-item index="/admin/papers"><el-icon><Notebook /></el-icon><span>试卷管理</span></el-menu-item>
          <el-menu-item index="/admin/users"><el-icon><User /></el-icon><span>用户管理</span></el-menu-item>
          <el-menu-item index="/admin/notices"><el-icon><Bell /></el-icon><span>公告管理</span></el-menu-item>
          <el-menu-item index="/admin/logs"><el-icon><Monitor /></el-icon><span>日志查看</span></el-menu-item>
        </template>
      </el-menu>
    </el-aside>

    <el-container>
      <el-header class="header">
        <div class="header-breadcrumb">
          <el-icon><Location /></el-icon>
          <span>{{ $route.meta.title || '首页' }}</span>
        </div>
        <div class="header-actions">
          <el-badge :value="errorCount" :hidden="!errorCount" class="header-badge">
            <el-button circle :icon="WarningFilled" @click="$router.push('/errors')" />
          </el-badge>
          <el-dropdown trigger="click">
            <div class="user-avatar">
              <el-avatar :size="34" :icon="UserFilled" />
              <span class="user-name">{{ userStore.user?.nickname || userStore.user?.username || '用户' }}</span>
              <el-icon><ArrowDown /></el-icon>
            </div>
            <template #dropdown>
              <el-dropdown-menu>
                <el-dropdown-item @click="$router.push('/profile')"><el-icon><User /></el-icon>个人中心</el-dropdown-item>
                <el-dropdown-item divided @click="handleLogout"><el-icon><SwitchButton /></el-icon>退出登录</el-dropdown-item>
              </el-dropdown-menu>
            </template>
          </el-dropdown>
        </div>
      </el-header>

      <el-main class="main-content">
        <router-view v-slot="{ Component }">
          <transition name="fade" mode="out-in">
            <component :is="Component" />
          </transition>
        </router-view>
      </el-main>
    </el-container>
  </el-container>
</template>

<script setup>
import { computed } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { useUserStore } from '../store/user'

const router = useRouter()
const route = useRoute()
const userStore = useUserStore()
const activeMenu = computed(() => route.path)
const errorCount = ref(0)

function handleLogout() {
  userStore.logout()
  router.push('/login')
}
</script>

<script>import { ref } from 'vue'</script>

<style scoped>
.layout { height: 100vh; }

.sidebar {
  background: linear-gradient(180deg, #1E293B 0%, #0F172A 100%);
  overflow-y: auto; display: flex; flex-direction: column;
}
.sidebar-brand {
  padding: 20px 18px; display: flex; align-items: center; gap: 12px;
  border-bottom: 1px solid rgba(255,255,255,0.08);
}
.brand-icon { color: #8B9CF7; }
.brand-name { font-size: 15px; font-weight: 700; color: #F1F5F9; }
.brand-sub { font-size: 11px; color: #64748B; }

.sidebar-menu {
  flex: 1; background: transparent; border: none;
  padding: 8px 10px;
}
.sidebar-menu .el-menu-item {
  border-radius: 10px; margin-bottom: 2px; height: 42px;
  color: #94A3B8; font-size: 14px; transition: all 0.2s;
}
.sidebar-menu .el-menu-item:hover { background: rgba(255,255,255,0.06); color: #E2E8F0; }
.sidebar-menu .el-menu-item.is-active {
  background: linear-gradient(135deg, rgba(91,106,240,0.25), rgba(139,92,246,0.2));
  color: #A5B4FC; font-weight: 600;
}
.menu-divider {
  padding: 16px 12px 8px; font-size: 11px; color: #475569;
  text-transform: uppercase; letter-spacing: 1px; font-weight: 600;
}

.header {
  display: flex; align-items: center; justify-content: space-between;
  background: #fff; border-bottom: 1px solid #E2E8F0;
  padding: 0 24px; height: 60px;
}
.header-breadcrumb { display: flex; align-items: center; gap: 8px; font-size: 15px; font-weight: 500; color: #334155; }
.header-actions { display: flex; align-items: center; gap: 16px; }
.user-avatar {
  display: flex; align-items: center; gap: 8px; cursor: pointer;
  padding: 4px 12px 4px 4px; border-radius: 20px; transition: background 0.2s;
}
.user-avatar:hover { background: #F1F5F9; }
.user-name { font-size: 14px; color: #334155; }

.main-content { background: #F0F2F8; padding: 24px; min-height: calc(100vh - 60px); }
</style>
