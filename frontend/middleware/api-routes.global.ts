// middleware/api-routes.global.ts
export default defineNuxtRouteMiddleware((to) => {
  // 如果路径是 API 相关的，跳过 Vue Router 处理
  const apiPaths = [
    '/api/',
    '/openapi.json',
    '/docs',
    '/redoc',
    '/swagger'
  ]
  
  if (apiPaths.some(path => to.path.startsWith(path))) {
    // 不处理这些路径，让服务器端处理
    return navigateTo(to.fullPath, { external: true })
  }
})
