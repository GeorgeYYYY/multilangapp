// 代理处理器，将 API 请求转发到后端
export default defineEventHandler(async (event) => {
  // 不处理，让请求继续到实际的后端
  return null
})
