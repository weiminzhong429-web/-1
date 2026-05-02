/**
 * @description: 路由页面列表
 */

const ListPage = () => import("@/views/list/list.vue");

const routes = [
  {
    path: '/',
    component: () => import('@/views/layout/layout.vue'),
    redirect: '/login',
    children: [
      {
        path: '/home',
        component: () => import('@/views/home/home.vue'),
      },
      {
        path: '/center',
        component: () => import('@/views/center.vue'),
        meta: {
          title: '个人信息'
        },
      },
      {
        path: '/updatePassword',
        component: () => import('@/views/updatePassword.vue'),
        meta: {
          title: '修改密码',
        },
      },
      {
        path: '/config/:type',
        component: ListPage,
      },
      {
        path: '/yonghu',
        component: ListPage
      },  
      {
        path: '/shangjia',
        component: ListPage
      },  
      {
        path: '/shangpinleixing',
        component: ListPage
      },  
      {
        path: '/shangpinxinxi',
        component: ListPage
      },  
      {
        path: '/zulinshenqing',
        component: ListPage
      },  
      {
        path: '/qujixinxi',
        component: ListPage
      },  
      {
        path: '/haijixinxi',
        component: ListPage
      },  
      {
        path: '/yajintuihai',
        component: ListPage
      },  
      {
        path: '/weixiushenqing',
        component: ListPage
      },  
      {
        path: '/weixiuxinxi',
        component: ListPage
      },  
      {
        path: '/wurenjikepu',
        component: ListPage
      },  
      {      
        path: '/orders/:status',
        component: ListPage
      },     
      {
        path: '/zhangdanxinxi',
        component: ListPage
      },  
      {
        path: '/forum',
        component: ListPage
      },  
      {
        path: '/forumtype',
        component: ListPage
      },  
      {
        path: '/forumreport',
        component: ListPage
      },  
      {
        path: '/chatmessage',
        component: ListPage
      },  
      {
        path: '/friend',
        component: ListPage
      },  
      {
        path: '/chat',
        component: ListPage
      },  
      {
        path: '/syslog',
        component: ListPage
      },  
      {
        path: '/cart',
        component: ListPage
      },  
      {
        path: '/address',
        component: ListPage
      },  
      {
        path: '/chargerecord',
        component: ListPage
      },  
      {
        path: '/storeup',
        component: ListPage
      },  
      {
        path: '/systemnotice',
        component: ListPage
      },  
      {
        path: '/smsregistercode',
        component: ListPage
      },  
      {
        path: '/users',
        component: ListPage
      },  
    ],
  },
  {
    path: '/login',
    component: () => import('@/views/login/login.vue'),
    meta: {
      title: "登录",
    },
  },
  {
    path: '/register',
    component: () => import('@/views/register/register.vue'),
    meta: {
      title: "注册",
    },
  },
  {
    path: '/forgetPassword',
    component: () => import('@/views/forgetPassword.vue'),
    meta: {
      title: '忘记密码',
    },
  },
]


export default routes