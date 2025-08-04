<template>
  <div class="min-h-screen bg-gray-50 flex items-center justify-center">
    <div class="text-center">
      <h1 class="text-6xl font-bold text-gray-900 mb-4">404</h1>
      <p class="text-xl text-gray-600 mb-8">Page not found</p>
      <NuxtLink to="/" class="bg-blue-500 hover:bg-blue-700 text-white font-bold py-2 px-4 rounded">
        Go Home
      </NuxtLink>
    </div>
  </div>
</template>

<script setup>
// Handle API routes and browser-specific paths
const route = useRoute()
const router = useRouter()

// If this is an API route or browser-specific path, don't render
const excludedPaths = [
  '/api/',
  '/openapi.json',
  '/docs',
  '/redoc',
  '/.well-known/',
  '/favicon.ico'
]

if (excludedPaths.some(path => route.path.startsWith(path))) {
  // Don't show error page for API routes
  throw createError({ statusCode: 404, statusMessage: 'API route not handled by frontend' })
}
</script>
