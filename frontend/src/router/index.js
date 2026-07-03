import { createRouter, createWebHistory } from 'vue-router'

const routes = [
  {
    path: '/login',
    name: 'Login',
    component: () => import('../views/Login.vue'),
    meta: { title: '登录' }
  },
  {
    path: '/register',
    name: 'Register',
    component: () => import('../views/Register.vue'),
    meta: { title: '注册' }
  },
  {
    path: '/',
    component: () => import('../views/Layout.vue'),
    redirect: '/dashboard',
    children: [
      {
        path: 'dashboard',
        name: 'Dashboard',
        component: () => import('../views/Dashboard.vue'),
        meta: { title: '首页' }
      },
      {
        path: 'practice/config',
        name: 'PracticeConfig',
        component: () => import('../views/PracticeConfig.vue'),
        meta: { title: '刷小题' }
      },
      {
        path: 'practice/do',
        name: 'PracticeDo',
        component: () => import('../views/PracticeDo.vue'),
        meta: { title: '答题中' }
      },
      {
        path: 'practice/result',
        name: 'PracticeResult',
        component: () => import('../views/PracticeResult.vue'),
        meta: { title: '答题结果' }
      },
      {
        path: 'papers',
        name: 'PaperList',
        component: () => import('../views/PaperList.vue'),
        meta: { title: '套卷浏览' }
      },
      {
        path: 'papers/:id',
        name: 'PaperDetail',
        component: () => import('../views/PaperDetail.vue'),
        meta: { title: '套卷详情' }
      },
      {
        path: 'errors',
        name: 'ErrorBook',
        component: () => import('../views/ErrorBook.vue'),
        meta: { title: '错题本' }
      },
      {
        path: 'bookmarks',
        name: 'Bookmarks',
        component: () => import('../views/Bookmarks.vue'),
        meta: { title: '收藏夹' }
      },
      {
        path: 'statistics',
        name: 'Statistics',
        component: () => import('../views/Statistics.vue'),
        meta: { title: '学习统计' }
      },
      {
        path: 'profile',
        name: 'Profile',
        component: () => import('../views/Profile.vue'),
        meta: { title: '个人中心' }
      },
      {
        path: 'ai-chat',
        name: 'AiChat',
        component: () => import('../views/AiChat.vue'),
        meta: { title: 'AI答疑' }
      },
      {
        path: 'ai-recommend',
        name: 'AiRecommend',
        component: () => import('../views/AiRecommend.vue'),
        meta: { title: 'AI推荐' }
      },
      // 管理端
      {
        path: 'admin/subjects',
        name: 'SubjectManage',
        component: () => import('../views/admin/SubjectManage.vue'),
        meta: { title: '科目管理', requireAdmin: true }
      },
      {
        path: 'admin/knowledge',
        name: 'KnowledgeManage',
        component: () => import('../views/admin/KnowledgeManage.vue'),
        meta: { title: '知识点管理', requireAdmin: true }
      },
      {
        path: 'admin/questions',
        name: 'QuestionManage',
        component: () => import('../views/admin/QuestionManage.vue'),
        meta: { title: '题目管理', requireAdmin: true }
      },
      {
        path: 'admin/papers',
        name: 'PaperManage',
        component: () => import('../views/admin/PaperManage.vue'),
        meta: { title: '试卷管理', requireAdmin: true }
      },
      {
        path: 'admin/users',
        name: 'UserManage',
        component: () => import('../views/admin/UserManage.vue'),
        meta: { title: '用户管理', requireAdmin: true }
      },
      {
        path: 'admin/notices',
        name: 'NoticeManage',
        component: () => import('../views/admin/NoticeManage.vue'),
        meta: { title: '公告管理', requireAdmin: true }
      },
      {
        path: 'admin/logs',
        name: 'LogView',
        component: () => import('../views/admin/LogView.vue'),
        meta: { title: '日志查看', requireAdmin: true }
      }
    ]
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

// 路由守卫：未登录跳转登录页
router.beforeEach((to, from, next) => {
  const user = localStorage.getItem('user')
  if (to.path !== '/login' && to.path !== '/register' && !user) {
    next('/login')
  } else {
    next()
  }
})

export default router
