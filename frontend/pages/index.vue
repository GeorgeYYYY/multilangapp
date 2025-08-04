<template>
  <div class="min-h-screen bg-gray-50">
    <div class="container mx-auto px-4 py-8">
      <h1 class="text-4xl font-bold text-center text-gray-900 mb-8">
        Welcome to playaround
      </h1>
      
      <div class="max-w-2xl mx-auto">
        <div class="bg-white rounded-lg shadow-md p-6 mb-6">
          <h2 class="text-2xl font-semibold text-gray-800 mb-4">
            Your Full Stack Project is Ready!
          </h2>
          <p class="text-gray-600 mb-4">
            This is a full stack application with Nuxt.js frontend and FastAPI backend.
          </p>
          
          <div class="space-y-2">
            <p><strong>Frontend:</strong> Nuxt.js 3 with Tailwind CSS</p>
            <p><strong>Backends:</strong> FastAPI (Python) + ASP.NET Core (C#)</p>
            <p><strong>Database:</strong> PostgreSQL (shared)</p>
            <p><strong>Containerization:</strong> Docker & Docker Compose</p>
          </div>
        </div>
        
        <!-- New Multi-Backend Demo Section -->
        <div class="bg-white rounded-lg shadow-md p-6 mb-6">
          <h3 class="text-xl font-semibold text-gray-800 mb-4">Multi-Language Backend</h3>
          <p class="text-gray-600 mb-4">
            This project now supports multiple backend languages working together!
          </p>
          <div class="grid md:grid-cols-2 gap-4 mb-4">
            <div class="p-3 border rounded bg-blue-50">
              <h4 class="font-medium text-blue-800">Python FastAPI</h4>
              <p class="text-sm text-blue-600">Route: /api/python/*</p>
            </div>
            <div class="p-3 border rounded bg-purple-50">
              <h4 class="font-medium text-purple-800">C# ASP.NET Core</h4>
              <p class="text-sm text-purple-600">Route: /api/csharp/*</p>
            </div>
          </div>
          <NuxtLink 
            to="/api-demo" 
            class="inline-block bg-gradient-to-r from-blue-500 to-purple-500 hover:from-blue-600 hover:to-purple-600 text-white px-6 py-2 rounded-lg transition-all transform hover:scale-105"
          >
            🚀 Try Multi-Backend Demo
          </NuxtLink>
        </div>
        
        <div class="bg-white rounded-lg shadow-md p-6">
          <h3 class="text-xl font-semibold text-gray-800 mb-4">API Status</h3>
          <div v-if="apiStatus" class="text-green-600">
            [OK] Backend API is running
          </div>
          <div v-else class="text-red-600">
            [ERROR] Backend API is not accessible
          </div>
          
          <button 
            @click="testApi" 
            class="mt-4 bg-blue-500 hover:bg-blue-700 text-white font-bold py-2 px-4 rounded"
          >
            Test API Connection
          </button>
          
          <div v-if="items.length > 0" class="mt-4">
            <h4 class="font-semibold mb-2">Sample Items from API:</h4>
            <ul class="list-disc list-inside">
              <li v-for="item in items" :key="item.id">
                {{ item.name }} - {{ item.description }}
              </li>
            </ul>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
const config = useRuntimeConfig()
const apiStatus = ref(false)
const items = ref([])

const testApi = async () => {
  try {
    const response = await $fetch(`${config.public.apiBaseUrl}/health`)
    apiStatus.value = true
    
    // Fetch sample items
    const itemsResponse = await $fetch(`${config.public.apiBaseUrl}/items`)
    items.value = itemsResponse
  } catch (error) {
    console.error('API test failed:', error)
    apiStatus.value = false
  }
}

// Test API on page load
onMounted(() => {
  testApi()
})
</script>
