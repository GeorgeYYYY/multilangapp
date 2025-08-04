export default defineNuxtConfig({
  devtools: { enabled: true },
  modules: ['@nuxtjs/tailwindcss'],
  runtimeConfig: {
    public: {
      apiBaseUrl: process.env.API_BASE_URL || 'https://localhost/api'
    }
  },
  nitro: {
    devProxy: {
      '/api': {
        target: 'https://localhost/api',
        changeOrigin: true,
        secure: false
      }
    }
  },
  // 排除 API 路径，避免 Vue Router 处理后端路径
  router: {
    options: {
      strict: false
    }
  },
  // Optimize for memory usage
  experimental: {
    payloadExtraction: false
  },
  // Disable file watching if causing memory issues
  devServer: {
    host: '0.0.0.0',
    port: 3000
  }
})
